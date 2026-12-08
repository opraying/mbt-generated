///|
/// A view that shows items in a vertically scrolling two-level list.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView>
/// java: android.widget.ExpandableListView
pub struct ExpandableListView(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ExpandableListView with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ExpandableListView with fn from_jobject(obj) {
  ExpandableListView(obj)
}

///|
pub impl @JniRuntime.JavaObject for ExpandableListView with fn static_class_name() {
  Some(b"android/widget/ExpandableListView")
}

///|
pub impl Eq for ExpandableListView with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ExpandableListView with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ExpandableListView with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ExpandableListView with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ExpandableListView with Eq::{equal, not_equal}

///|
pub extend ExpandableListView with Hash::{hash_combine, hash}

///|
pub extend ExpandableListView with Show::{output, to_string}

///|
pub impl @debug.Debug for ExpandableListView with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ExpandableListView",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ExpandableListView with @debug.Debug::{to_repr}

///|
pub(open) trait IsExpandableListView {
  fn as_expandable_list_view(Self) -> ExpandableListView
}

///|
pub impl IsExpandableListView for ExpandableListView with fn as_expandable_list_view(
  self,
) {
  self
}

///|
pub extend ExpandableListView with IsExpandableListView::{
  as_expandable_list_view,
}

///|
pub impl @AndroidGraphicsDrawable.IsDrawable_Callback for ExpandableListView with fn as_drawable_callback(
  self,
) {
  @AndroidGraphicsDrawable.Drawable_Callback::from_jobject(self.0)
}

///|
pub extend ExpandableListView with @AndroidGraphicsDrawable.IsDrawable_Callback::{
  as_drawable_callback,
}

///|
pub impl @AndroidText.IsNoCopySpan for ExpandableListView with fn as_no_copy_span(
  self,
) {
  @AndroidText.NoCopySpan::from_jobject(self.0)
}

///|
pub extend ExpandableListView with @AndroidText.IsNoCopySpan::{as_no_copy_span}

///|
pub impl @AndroidText.IsTextWatcher for ExpandableListView with fn as_text_watcher(
  self,
) {
  @AndroidText.TextWatcher::from_jobject(self.0)
}

///|
pub extend ExpandableListView with @AndroidText.IsTextWatcher::{as_text_watcher}

///|
pub impl @AndroidView.IsKeyEvent_Callback for ExpandableListView with fn as_key_event_callback(
  self,
) {
  @AndroidView.KeyEvent_Callback::from_jobject(self.0)
}

///|
pub extend ExpandableListView with @AndroidView.IsKeyEvent_Callback::{
  as_key_event_callback,
}

///|
pub impl @AndroidView.IsView for ExpandableListView with fn as_view(self) {
  @AndroidView.View::from_jobject(self.0)
}

///|
pub extend ExpandableListView with @AndroidView.IsView::{as_view}

///|
pub impl @AndroidView.IsViewGroup for ExpandableListView with fn as_view_group(
  self,
) {
  @AndroidView.ViewGroup::from_jobject(self.0)
}

///|
pub extend ExpandableListView with @AndroidView.IsViewGroup::{as_view_group}

///|
pub impl @AndroidView.IsViewManager for ExpandableListView with fn as_view_manager(
  self,
) {
  @AndroidView.ViewManager::from_jobject(self.0)
}

///|
pub extend ExpandableListView with @AndroidView.IsViewManager::{as_view_manager}

///|
pub impl @AndroidView.IsViewParent for ExpandableListView with fn as_view_parent(
  self,
) {
  @AndroidView.ViewParent::from_jobject(self.0)
}

///|
pub extend ExpandableListView with @AndroidView.IsViewParent::{as_view_parent}

///|
pub impl @AndroidView.IsViewTreeObserver_OnGlobalLayoutListener for ExpandableListView with fn as_view_tree_observer_on_global_layout_listener(
  self,
) {
  @AndroidView.ViewTreeObserver_OnGlobalLayoutListener::from_jobject(self.0)
}

///|
pub extend ExpandableListView with @AndroidView.IsViewTreeObserver_OnGlobalLayoutListener::{
  as_view_tree_observer_on_global_layout_listener,
}

///|
pub impl @AndroidView.IsViewTreeObserver_OnTouchModeChangeListener for ExpandableListView with fn as_view_tree_observer_on_touch_mode_change_listener(
  self,
) {
  @AndroidView.ViewTreeObserver_OnTouchModeChangeListener::from_jobject(self.0)
}

///|
pub extend ExpandableListView with @AndroidView.IsViewTreeObserver_OnTouchModeChangeListener::{
  as_view_tree_observer_on_touch_mode_change_listener,
}

///|
pub impl @AndroidViewAccessibility.IsAccessibilityEventSource for ExpandableListView with fn as_accessibility_event_source(
  self,
) {
  @AndroidViewAccessibility.AccessibilityEventSource::from_jobject(self.0)
}

///|
pub extend ExpandableListView with @AndroidViewAccessibility.IsAccessibilityEventSource::{
  as_accessibility_event_source,
}

///|
pub impl IsAbsListView for ExpandableListView with fn as_abs_list_view(self) {
  AbsListView::from_jobject(self.0)
}

///|
pub extend ExpandableListView with IsAbsListView::{as_abs_list_view}

///|
pub impl IsAdapterView for ExpandableListView with fn as_adapter_view(self) {
  AdapterView::from_jobject(self.0)
}

///|
pub extend ExpandableListView with IsAdapterView::{as_adapter_view}

///|
pub impl IsFilter_FilterListener for ExpandableListView with fn as_filter_filter_listener(
  self,
) {
  Filter_FilterListener::from_jobject(self.0)
}

///|
pub extend ExpandableListView with IsFilter_FilterListener::{
  as_filter_filter_listener,
}

///|
pub impl IsListView for ExpandableListView with fn as_list_view(self) {
  ListView::from_jobject(self.0)
}

///|
pub extend ExpandableListView with IsListView::{as_list_view}

///|
pub impl @JavaLang.IsObject for ExpandableListView with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ExpandableListView with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#CHILD_INDICATOR_INHERIT>
pub const ExpandableListView_CHILD_INDICATOR_INHERIT : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#PACKED_POSITION_TYPE_CHILD>
pub const ExpandableListView_PACKED_POSITION_TYPE_CHILD : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#PACKED_POSITION_TYPE_GROUP>
pub const ExpandableListView_PACKED_POSITION_TYPE_GROUP : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#PACKED_POSITION_TYPE_NULL>
pub const ExpandableListView_PACKED_POSITION_TYPE_NULL : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#PACKED_POSITION_VALUE_NULL>
pub const ExpandableListView_PACKED_POSITION_VALUE_NULL : Int64 = 4294967295L

///|
let m_expandable_list_view__accessibility_class_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView", b"getAccessibilityClassName", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#getAccessibilityClassName()>
pub fn ExpandableListView::accessibility_class_name(
  self : ExpandableListView,
) -> @JavaLang.CharSequence? {
  let value = m_expandable_list_view__accessibility_class_name.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_expandable_list_view__adapter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView", b"getAdapter", b"()Landroid/widget/ListAdapter;",
  false,
)

///|
/// This method should not be used, use `#getExpandableListAdapter()`.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#getAdapter()>
pub fn ExpandableListView::adapter(self : ExpandableListView) -> ListAdapter? {
  let value = m_expandable_list_view__adapter.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ListAdapter::from_jobject(obj))
  }
}

///|
let m_expandable_list_view__collapse_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView", b"collapseGroup", b"(I)Z", false,
)

///|
/// Collapse a group in the grouped list view
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#collapseGroup(int)>
pub fn ExpandableListView::collapse_group(
  self : ExpandableListView,
  group_pos : Int32,
) -> Bool {
  let value = m_expandable_list_view__collapse_group.invoke_bool_i32(
    self.0,
    group_pos,
  )
  value
}

///|
let m_expandable_list_view__dispatch_draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView", b"dispatchDraw", b"(Landroid/graphics/Canvas;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#dispatchDraw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] ExpandableListView::dispatch_draw(
  self : ExpandableListView,
  canvas : T,
) -> Unit {
  m_expandable_list_view__dispatch_draw.invoke_void_obj(
    self.0,
    canvas.as_canvas().as_jobject(),
  )
}

///|
let m_expandable_list_view__expand_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView", b"expandGroup", b"(I)Z", false,
)

///|
/// Expand a group in the grouped list view
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#expandGroup(int)>
pub fn ExpandableListView::expand_group(
  self : ExpandableListView,
  group_pos : Int32,
) -> Bool {
  let value = m_expandable_list_view__expand_group.invoke_bool_i32(
    self.0,
    group_pos,
  )
  value
}

///|
let m_expandable_list_view__expand_group_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView", b"expandGroup", b"(IZ)Z", false,
)

///|
/// Expand a group in the grouped list view
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#expandGroup(int,%20boolean)>
pub fn ExpandableListView::expand_group_bool(
  self : ExpandableListView,
  group_pos : Int32,
  animate : Bool,
) -> Bool {
  let args = m_expandable_list_view__expand_group_bool.borrow_args(2)
  args.set_i32(0, group_pos)
  args.set_bool(1, animate)
  let value = m_expandable_list_view__expand_group_bool.invoke_bool(
    self.0,
    args,
  )
  m_expandable_list_view__expand_group_bool.release_args()
  value
}

///|
let m_expandable_list_view__expandable_list_adapter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView", b"getExpandableListAdapter", b"()Landroid/widget/ExpandableListAdapter;",
  false,
)

///|
/// Gets the adapter that provides data to this view.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#getExpandableListAdapter()>
pub fn ExpandableListView::expandable_list_adapter(
  self : ExpandableListView,
) -> ExpandableListAdapter? {
  let value = m_expandable_list_view__expandable_list_adapter.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(ExpandableListAdapter::from_jobject(obj))
  }
}

///|
let m_expandable_list_view__get_expandable_list_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView", b"getExpandableListPosition", b"(I)J", false,
)

///|
/// Converts a flat list position (the raw position of an item (child or group) in the list) to a group and/or child position (represented in a packed position).
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#getExpandableListPosition(int)>
pub fn ExpandableListView::get_expandable_list_position(
  self : ExpandableListView,
  flat_list_position : Int32,
) -> Int64 {
  let value = m_expandable_list_view__get_expandable_list_position.invoke_i64_i32(
    self.0,
    flat_list_position,
  )
  value
}

///|
let m_expandable_list_view__get_flat_list_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView", b"getFlatListPosition", b"(J)I", false,
)

///|
/// Converts a group and/or child position to a flat list position.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#getFlatListPosition(long)>
pub fn ExpandableListView::get_flat_list_position(
  self : ExpandableListView,
  packed_position : Int64,
) -> Int32 {
  let args = m_expandable_list_view__get_flat_list_position.borrow_args(1)
  args.set_i64(0, packed_position)
  let value = m_expandable_list_view__get_flat_list_position.invoke_i32(
    self.0,
    args,
  )
  m_expandable_list_view__get_flat_list_position.release_args()
  value
}

///|
let m_expandable_list_view__get_packed_position_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView", b"getPackedPositionChild", b"(J)I", true,
)

///|
/// Gets the child position from a packed position that is of `#PACKED_POSITION_TYPE_CHILD` type (use `#getPackedPositionType(long)`).
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#getPackedPositionChild(long)>
pub fn ExpandableListView::get_packed_position_child(
  packed_position : Int64,
) -> Int32 {
  let args = m_expandable_list_view__get_packed_position_child.borrow_args(1)
  args.set_i64(0, packed_position)
  let value = m_expandable_list_view__get_packed_position_child.invoke_static_i32(
    args,
  )
  m_expandable_list_view__get_packed_position_child.release_args()
  value
}

///|
let m_expandable_list_view__get_packed_position_for_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView", b"getPackedPositionForChild", b"(II)J", true,
)

///|
/// Returns the packed position representation of a child's position.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#getPackedPositionForChild(int,%20int)>
pub fn ExpandableListView::get_packed_position_for_child(
  group_position : Int32,
  child_position : Int32,
) -> Int64 {
  let args = m_expandable_list_view__get_packed_position_for_child.borrow_args(
    2,
  )
  args.set_i32(0, group_position)
  args.set_i32(1, child_position)
  let value = m_expandable_list_view__get_packed_position_for_child.invoke_static_i64(
    args,
  )
  m_expandable_list_view__get_packed_position_for_child.release_args()
  value
}

///|
let m_expandable_list_view__get_packed_position_for_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView", b"getPackedPositionForGroup", b"(I)J", true,
)

///|
/// Returns the packed position representation of a group's position.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#getPackedPositionForGroup(int)>
pub fn ExpandableListView::get_packed_position_for_group(
  group_position : Int32,
) -> Int64 {
  let args = m_expandable_list_view__get_packed_position_for_group.borrow_args(
    1,
  )
  args.set_i32(0, group_position)
  let value = m_expandable_list_view__get_packed_position_for_group.invoke_static_i64(
    args,
  )
  m_expandable_list_view__get_packed_position_for_group.release_args()
  value
}

///|
let m_expandable_list_view__get_packed_position_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView", b"getPackedPositionGroup", b"(J)I", true,
)

///|
/// Gets the group position from a packed position.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#getPackedPositionGroup(long)>
pub fn ExpandableListView::get_packed_position_group(
  packed_position : Int64,
) -> Int32 {
  let args = m_expandable_list_view__get_packed_position_group.borrow_args(1)
  args.set_i64(0, packed_position)
  let value = m_expandable_list_view__get_packed_position_group.invoke_static_i32(
    args,
  )
  m_expandable_list_view__get_packed_position_group.release_args()
  value
}

///|
let m_expandable_list_view__get_packed_position_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView", b"getPackedPositionType", b"(J)I", true,
)

///|
/// Gets the type of a packed position.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#getPackedPositionType(long)>
pub fn ExpandableListView::get_packed_position_type(
  packed_position : Int64,
) -> Int32 {
  let args = m_expandable_list_view__get_packed_position_type.borrow_args(1)
  args.set_i64(0, packed_position)
  let value = m_expandable_list_view__get_packed_position_type.invoke_static_i32(
    args,
  )
  m_expandable_list_view__get_packed_position_type.release_args()
  value
}

///|
let m_expandable_list_view__is_group_expanded : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView", b"isGroupExpanded", b"(I)Z", false,
)

///|
/// Whether the given group is currently expanded.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#isGroupExpanded(int)>
pub fn ExpandableListView::is_group_expanded(
  self : ExpandableListView,
  group_position : Int32,
) -> Bool {
  let value = m_expandable_list_view__is_group_expanded.invoke_bool_i32(
    self.0,
    group_position,
  )
  value
}

///|
let m_expandable_list_view__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#ExpandableListView(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] ExpandableListView::new(
  context : T,
) -> ExpandableListView {
  let made = m_expandable_list_view__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => ExpandableListView::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ExpandableListView::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_expandable_list_view__new_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#ExpandableListView(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] ExpandableListView::new_attribute_set(
  context : T0,
  attrs : T1,
) -> ExpandableListView {
  let args = m_expandable_list_view__new_attribute_set.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_expandable_list_view__new_attribute_set.invoke_new(args)
  m_expandable_list_view__new_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ExpandableListView::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ExpandableListView::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_expandable_list_view__new_attribute_set_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#ExpandableListView(android.content.Context,%20android.util.AttributeSet,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] ExpandableListView::new_attribute_set_int(
  context : T0,
  attrs : T1,
  def_style_attr : Int32,
) -> ExpandableListView {
  let args = m_expandable_list_view__new_attribute_set_int.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  let made = m_expandable_list_view__new_attribute_set_int.invoke_new(args)
  m_expandable_list_view__new_attribute_set_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ExpandableListView::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ExpandableListView::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_expandable_list_view__new_attribute_set_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#ExpandableListView(android.content.Context,%20android.util.AttributeSet,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] ExpandableListView::new_attribute_set_int_int(
  context : T0,
  attrs : T1,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> ExpandableListView {
  let args = m_expandable_list_view__new_attribute_set_int_int.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  args.set_i32(3, def_style_res)
  let made = m_expandable_list_view__new_attribute_set_int_int.invoke_new(args)
  m_expandable_list_view__new_attribute_set_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ExpandableListView::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ExpandableListView::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_expandable_list_view__on_initialize_accessibility_node_info_for_item : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView", b"onInitializeAccessibilityNodeInfoForItem",
  b"(Landroid/view/View;ILandroid/view/accessibility/AccessibilityNodeInfo;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#onInitializeAccessibilityNodeInfoForItem(android.view.View,%20int,%20android.view.accessibility.AccessibilityNodeInfo)>
pub fn[
  T0 : @AndroidView.IsView,
  T2 : @AndroidViewAccessibility.IsAccessibilityNodeInfo,
] ExpandableListView::on_initialize_accessibility_node_info_for_item(
  self : ExpandableListView,
  view : T0,
  position : Int32,
  info : T2,
) -> Unit {
  let args = m_expandable_list_view__on_initialize_accessibility_node_info_for_item.borrow_args(
    3,
  )
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, position)
  let held2 = info.as_accessibility_node_info().as_jobject()
  args.set_obj(2, held2)
  m_expandable_list_view__on_initialize_accessibility_node_info_for_item.invoke_void(
    self.0,
    args,
  )
  m_expandable_list_view__on_initialize_accessibility_node_info_for_item.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_expandable_list_view__on_restore_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView", b"onRestoreInstanceState", b"(Landroid/os/Parcelable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#onRestoreInstanceState(android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] ExpandableListView::on_restore_instance_state(
  self : ExpandableListView,
  state : T,
) -> Unit {
  m_expandable_list_view__on_restore_instance_state.invoke_void_obj(
    self.0,
    state.as_parcelable().as_jobject(),
  )
}

///|
let m_expandable_list_view__on_rtl_properties_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView", b"onRtlPropertiesChanged", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#onRtlPropertiesChanged(int)>
pub fn ExpandableListView::on_rtl_properties_changed(
  self : ExpandableListView,
  layout_direction : Int32,
) -> Unit {
  m_expandable_list_view__on_rtl_properties_changed.invoke_void_i32(
    self.0,
    layout_direction,
  )
}

///|
let m_expandable_list_view__on_save_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView", b"onSaveInstanceState", b"()Landroid/os/Parcelable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#onSaveInstanceState()>
pub fn ExpandableListView::on_save_instance_state(
  self : ExpandableListView,
) -> @AndroidOs.Parcelable? {
  let value = m_expandable_list_view__on_save_instance_state.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Parcelable::from_jobject(obj))
  }
}

///|
let m_expandable_list_view__perform_item_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView", b"performItemClick", b"(Landroid/view/View;IJ)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#performItemClick(android.view.View,%20int,%20long)>
pub fn[T : @AndroidView.IsView] ExpandableListView::perform_item_click(
  self : ExpandableListView,
  v : T,
  position : Int32,
  id : Int64,
) -> Bool {
  let args = m_expandable_list_view__perform_item_click.borrow_args(3)
  let held0 = v.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, position)
  args.set_i64(2, id)
  let value = m_expandable_list_view__perform_item_click.invoke_bool(
    self.0,
    args,
  )
  m_expandable_list_view__perform_item_click.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_expandable_list_view__selected_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView", b"getSelectedId", b"()J", false,
)

///|
/// Gets the ID of the currently selected group or child.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#getSelectedId()>
pub fn ExpandableListView::selected_id(self : ExpandableListView) -> Int64 {
  let value = m_expandable_list_view__selected_id.invoke_i64_0(self.0)
  value
}

///|
let m_expandable_list_view__selected_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView", b"getSelectedPosition", b"()J", false,
)

///|
/// Gets the position of the currently selected group or child (along with its type).
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#getSelectedPosition()>
pub fn ExpandableListView::selected_position(
  self : ExpandableListView,
) -> Int64 {
  let value = m_expandable_list_view__selected_position.invoke_i64_0(self.0)
  value
}

///|
let m_expandable_list_view__set_adapter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView", b"setAdapter", b"(Landroid/widget/ExpandableListAdapter;)V",
  false,
)

///|
/// Sets the adapter that provides data to this view.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#setAdapter(android.widget.ExpandableListAdapter)>
pub fn[T : IsExpandableListAdapter] ExpandableListView::set_adapter(
  self : ExpandableListView,
  adapter : T,
) -> Unit {
  m_expandable_list_view__set_adapter.invoke_void_obj(
    self.0,
    adapter.as_expandable_list_adapter().as_jobject(),
  )
}

///|
let m_expandable_list_view__set_adapter_list_adapter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView", b"setAdapter", b"(Landroid/widget/ListAdapter;)V",
  false,
)

///|
/// This overloaded method should not be used, instead use `#setAdapter(ExpandableListAdapter)`.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#setAdapter(android.widget.ListAdapter)>
pub fn[T : IsListAdapter] ExpandableListView::set_adapter_list_adapter(
  self : ExpandableListView,
  adapter : T,
) -> Unit {
  m_expandable_list_view__set_adapter_list_adapter.invoke_void_obj(
    self.0,
    adapter.as_list_adapter().as_jobject(),
  )
}

///|
let m_expandable_list_view__set_child_divider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView", b"setChildDivider", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Sets the drawable that will be drawn adjacent to every child in the list.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#setChildDivider(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ExpandableListView::set_child_divider(
  self : ExpandableListView,
  child_divider : T,
) -> Unit {
  m_expandable_list_view__set_child_divider.invoke_void_obj(
    self.0,
    child_divider.as_drawable().as_jobject(),
  )
}

///|
let m_expandable_list_view__set_child_indicator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView", b"setChildIndicator", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Sets the indicator to be drawn next to a child.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#setChildIndicator(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ExpandableListView::set_child_indicator(
  self : ExpandableListView,
  child_indicator : T,
) -> Unit {
  m_expandable_list_view__set_child_indicator.invoke_void_obj(
    self.0,
    child_indicator.as_drawable().as_jobject(),
  )
}

///|
let m_expandable_list_view__set_child_indicator_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView", b"setChildIndicatorBounds", b"(II)V", false,
)

///|
/// Sets the drawing bounds for the child indicator.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#setChildIndicatorBounds(int,%20int)>
pub fn ExpandableListView::set_child_indicator_bounds(
  self : ExpandableListView,
  left : Int32,
  right : Int32,
) -> Unit {
  m_expandable_list_view__set_child_indicator_bounds.invoke_void_i32_i32(
    self.0,
    left,
    right,
  )
}

///|
let m_expandable_list_view__set_child_indicator_bounds_relative : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView", b"setChildIndicatorBoundsRelative", b"(II)V",
  false,
)

///|
/// Sets the relative drawing bounds for the child indicator.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#setChildIndicatorBoundsRelative(int,%20int)>
pub fn ExpandableListView::set_child_indicator_bounds_relative(
  self : ExpandableListView,
  start : Int32,
  end : Int32,
) -> Unit {
  m_expandable_list_view__set_child_indicator_bounds_relative.invoke_void_i32_i32(
    self.0,
    start,
    end,
  )
}

///|
let m_expandable_list_view__set_group_indicator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView", b"setGroupIndicator", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Sets the indicator to be drawn next to a group.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#setGroupIndicator(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ExpandableListView::set_group_indicator(
  self : ExpandableListView,
  group_indicator : T,
) -> Unit {
  m_expandable_list_view__set_group_indicator.invoke_void_obj(
    self.0,
    group_indicator.as_drawable().as_jobject(),
  )
}

///|
let m_expandable_list_view__set_indicator_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView", b"setIndicatorBounds", b"(II)V", false,
)

///|
/// Sets the drawing bounds for the indicators (at minimum, the group indicator is affected by this; the child indicator is affected by this if the child indicator bounds are set to inherit).
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#setIndicatorBounds(int,%20int)>
pub fn ExpandableListView::set_indicator_bounds(
  self : ExpandableListView,
  left : Int32,
  right : Int32,
) -> Unit {
  m_expandable_list_view__set_indicator_bounds.invoke_void_i32_i32(
    self.0,
    left,
    right,
  )
}

///|
let m_expandable_list_view__set_indicator_bounds_relative : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView", b"setIndicatorBoundsRelative", b"(II)V",
  false,
)

///|
/// Sets the relative drawing bounds for the indicators (at minimum, the group indicator is affected by this; the child indicator is affected by this if the child indicator bounds are set
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#setIndicatorBoundsRelative(int,%20int)>
pub fn ExpandableListView::set_indicator_bounds_relative(
  self : ExpandableListView,
  start : Int32,
  end : Int32,
) -> Unit {
  m_expandable_list_view__set_indicator_bounds_relative.invoke_void_i32_i32(
    self.0,
    start,
    end,
  )
}

///|
let m_expandable_list_view__set_on_child_click_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView", b"setOnChildClickListener", b"(Landroid/widget/ExpandableListView$OnChildClickListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#setOnChildClickListener(android.widget.ExpandableListView.OnChildClickListener)>
pub fn[T : IsExpandableListView_OnChildClickListener] ExpandableListView::set_on_child_click_listener(
  self : ExpandableListView,
  on_child_click_listener : T,
) -> Unit {
  m_expandable_list_view__set_on_child_click_listener.invoke_void_obj(
    self.0,
    on_child_click_listener
    .as_expandable_list_view_on_child_click_listener()
    .as_jobject(),
  )
}

///|
let m_expandable_list_view__set_on_group_click_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView", b"setOnGroupClickListener", b"(Landroid/widget/ExpandableListView$OnGroupClickListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#setOnGroupClickListener(android.widget.ExpandableListView.OnGroupClickListener)>
pub fn[T : IsExpandableListView_OnGroupClickListener] ExpandableListView::set_on_group_click_listener(
  self : ExpandableListView,
  on_group_click_listener : T,
) -> Unit {
  m_expandable_list_view__set_on_group_click_listener.invoke_void_obj(
    self.0,
    on_group_click_listener
    .as_expandable_list_view_on_group_click_listener()
    .as_jobject(),
  )
}

///|
let m_expandable_list_view__set_on_group_collapse_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView", b"setOnGroupCollapseListener", b"(Landroid/widget/ExpandableListView$OnGroupCollapseListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#setOnGroupCollapseListener(android.widget.ExpandableListView.OnGroupCollapseListener)>
pub fn[T : IsExpandableListView_OnGroupCollapseListener] ExpandableListView::set_on_group_collapse_listener(
  self : ExpandableListView,
  on_group_collapse_listener : T,
) -> Unit {
  m_expandable_list_view__set_on_group_collapse_listener.invoke_void_obj(
    self.0,
    on_group_collapse_listener
    .as_expandable_list_view_on_group_collapse_listener()
    .as_jobject(),
  )
}

///|
let m_expandable_list_view__set_on_group_expand_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView", b"setOnGroupExpandListener", b"(Landroid/widget/ExpandableListView$OnGroupExpandListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#setOnGroupExpandListener(android.widget.ExpandableListView.OnGroupExpandListener)>
pub fn[T : IsExpandableListView_OnGroupExpandListener] ExpandableListView::set_on_group_expand_listener(
  self : ExpandableListView,
  on_group_expand_listener : T,
) -> Unit {
  m_expandable_list_view__set_on_group_expand_listener.invoke_void_obj(
    self.0,
    on_group_expand_listener
    .as_expandable_list_view_on_group_expand_listener()
    .as_jobject(),
  )
}

///|
let m_expandable_list_view__set_on_item_click_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView", b"setOnItemClickListener", b"(Landroid/widget/AdapterView$OnItemClickListener;)V",
  false,
)

///|
/// Register a callback to be invoked when an item has been clicked and the caller prefers to receive a ListView-style position instead of a group and/or child position.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#setOnItemClickListener(android.widget.AdapterView.OnItemClickListener)>
pub fn[T : IsAdapterView_OnItemClickListener] ExpandableListView::set_on_item_click_listener(
  self : ExpandableListView,
  l : T,
) -> Unit {
  m_expandable_list_view__set_on_item_click_listener.invoke_void_obj(
    self.0,
    l.as_adapter_view_on_item_click_listener().as_jobject(),
  )
}

///|
let m_expandable_list_view__set_selected_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView", b"setSelectedChild", b"(IIZ)Z", false,
)

///|
/// Sets the selection to the specified child.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#setSelectedChild(int,%20int,%20boolean)>
pub fn ExpandableListView::set_selected_child(
  self : ExpandableListView,
  group_position : Int32,
  child_position : Int32,
  should_expand_group : Bool,
) -> Bool {
  let args = m_expandable_list_view__set_selected_child.borrow_args(3)
  args.set_i32(0, group_position)
  args.set_i32(1, child_position)
  args.set_bool(2, should_expand_group)
  let value = m_expandable_list_view__set_selected_child.invoke_bool(
    self.0,
    args,
  )
  m_expandable_list_view__set_selected_child.release_args()
  value
}

///|
let m_expandable_list_view__set_selected_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListView", b"setSelectedGroup", b"(I)V", false,
)

///|
/// Sets the selection to the specified group.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListView#setSelectedGroup(int)>
pub fn ExpandableListView::set_selected_group(
  self : ExpandableListView,
  group_position : Int32,
) -> Unit {
  m_expandable_list_view__set_selected_group.invoke_void_i32(
    self.0,
    group_position,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ExpandableListView::cast(
  obj : T,
) -> ExpandableListView? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#getMaxScrollAmount()>
pub fn ExpandableListView::max_scroll_amount(
  self : ExpandableListView,
) -> Int32 {
  self.as_list_view().max_scroll_amount()
}

///|
/// Add a fixed view to appear at the top of the list.
/// Docs: <https://developer.android.com/reference/android/widget/ListView#addHeaderView(android.view.View,%20java.lang.Object,%20boolean)>
pub fn[T0 : @AndroidView.IsView, T1 : @JavaLang.IsObject] ExpandableListView::add_header_view_object_bool(
  self : ExpandableListView,
  v : T0,
  data : T1,
  is_selectable : Bool,
) -> Unit {
  self.as_list_view().add_header_view_object_bool(v, data, is_selectable)
}

///|
/// Add a fixed view to appear at the top of the list.
/// Docs: <https://developer.android.com/reference/android/widget/ListView#addHeaderView(android.view.View)>
pub fn[T : @AndroidView.IsView] ExpandableListView::add_header_view(
  self : ExpandableListView,
  v : T,
) -> Unit {
  self.as_list_view().add_header_view(v)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#getHeaderViewsCount()>
pub fn ExpandableListView::header_views_count(
  self : ExpandableListView,
) -> Int32 {
  self.as_list_view().header_views_count()
}

///|
/// Removes a previously-added header view.
/// Docs: <https://developer.android.com/reference/android/widget/ListView#removeHeaderView(android.view.View)>
pub fn[T : @AndroidView.IsView] ExpandableListView::remove_header_view(
  self : ExpandableListView,
  v : T,
) -> Bool {
  self.as_list_view().remove_header_view(v)
}

///|
/// Add a fixed view to appear at the bottom of the list.
/// Docs: <https://developer.android.com/reference/android/widget/ListView#addFooterView(android.view.View,%20java.lang.Object,%20boolean)>
pub fn[T0 : @AndroidView.IsView, T1 : @JavaLang.IsObject] ExpandableListView::add_footer_view_object_bool(
  self : ExpandableListView,
  v : T0,
  data : T1,
  is_selectable : Bool,
) -> Unit {
  self.as_list_view().add_footer_view_object_bool(v, data, is_selectable)
}

///|
/// Add a fixed view to appear at the bottom of the list.
/// Docs: <https://developer.android.com/reference/android/widget/ListView#addFooterView(android.view.View)>
pub fn[T : @AndroidView.IsView] ExpandableListView::add_footer_view(
  self : ExpandableListView,
  v : T,
) -> Unit {
  self.as_list_view().add_footer_view(v)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#getFooterViewsCount()>
pub fn ExpandableListView::footer_views_count(
  self : ExpandableListView,
) -> Int32 {
  self.as_list_view().footer_views_count()
}

///|
/// Removes a previously-added footer view.
/// Docs: <https://developer.android.com/reference/android/widget/ListView#removeFooterView(android.view.View)>
pub fn[T : @AndroidView.IsView] ExpandableListView::remove_footer_view(
  self : ExpandableListView,
  v : T,
) -> Bool {
  self.as_list_view().remove_footer_view(v)
}

///|
/// Sets up this AbsListView to use a remote views adapter which connects to a RemoteViewsService through the specified intent.
/// Docs: <https://developer.android.com/reference/android/widget/ListView#setRemoteViewsAdapter(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ExpandableListView::set_remote_views_adapter(
  self : ExpandableListView,
  intent : T,
) -> Unit {
  self.as_list_view().set_remote_views_adapter(intent)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#requestChildRectangleOnScreen(android.view.View,%20android.graphics.Rect,%20boolean)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] ExpandableListView::request_child_rectangle_on_screen(
  self : ExpandableListView,
  child : T0,
  rect : T1,
  immediate : Bool,
) -> Bool {
  self.as_list_view().request_child_rectangle_on_screen(child, rect, immediate)
}

///|
/// Smoothly scroll to the specified adapter position.
/// Docs: <https://developer.android.com/reference/android/widget/ListView#smoothScrollToPosition(int)>
pub fn ExpandableListView::smooth_scroll_to_position(
  self : ExpandableListView,
  position : Int32,
) -> Unit {
  self.as_list_view().smooth_scroll_to_position(position)
}

///|
/// Smoothly scroll to the specified adapter position offset.
/// Docs: <https://developer.android.com/reference/android/widget/ListView#smoothScrollByOffset(int)>
pub fn ExpandableListView::smooth_scroll_by_offset(
  self : ExpandableListView,
  offset : Int32,
) -> Unit {
  self.as_list_view().smooth_scroll_by_offset(offset)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#onDetachedFromWindow()>
pub fn ExpandableListView::on_detached_from_window(
  self : ExpandableListView,
) -> Unit {
  self.as_list_view().on_detached_from_window()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#onSizeChanged(int,%20int,%20int,%20int)>
pub fn ExpandableListView::on_size_changed(
  self : ExpandableListView,
  w : Int32,
  h : Int32,
  oldw : Int32,
  oldh : Int32,
) -> Unit {
  self.as_list_view().on_size_changed(w, h, oldw, oldh)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#onMeasure(int,%20int)>
pub fn ExpandableListView::on_measure(
  self : ExpandableListView,
  width_measure_spec : Int32,
  height_measure_spec : Int32,
) -> Unit {
  self.as_list_view().on_measure(width_measure_spec, height_measure_spec)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#layoutChildren()>
pub fn ExpandableListView::layout_children(self : ExpandableListView) -> Unit {
  self.as_list_view().layout_children()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#canAnimate()>
pub fn ExpandableListView::can_animate(self : ExpandableListView) -> Bool {
  self.as_list_view().can_animate()
}

///|
/// Sets the currently selected item.
/// Docs: <https://developer.android.com/reference/android/widget/ListView#setSelection(int)>
pub fn ExpandableListView::set_selection(
  self : ExpandableListView,
  position : Int32,
) -> Unit {
  self.as_list_view().set_selection(position)
}

///|
/// setSelectionAfterHeaderView set the selection to be the first list item after the header views.
/// Docs: <https://developer.android.com/reference/android/widget/ListView#setSelectionAfterHeaderView()>
pub fn ExpandableListView::set_selection_after_header_view(
  self : ExpandableListView,
) -> Unit {
  self.as_list_view().set_selection_after_header_view()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#dispatchKeyEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] ExpandableListView::dispatch_key_event(
  self : ExpandableListView,
  event : T,
) -> Bool {
  self.as_list_view().dispatch_key_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#onKeyDown(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] ExpandableListView::on_key_down(
  self : ExpandableListView,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_list_view().on_key_down(key_code, event)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#onKeyMultiple(int,%20int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] ExpandableListView::on_key_multiple(
  self : ExpandableListView,
  key_code : Int32,
  repeat_count : Int32,
  event : T,
) -> Bool {
  self.as_list_view().on_key_multiple(key_code, repeat_count, event)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#onKeyUp(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] ExpandableListView::on_key_up(
  self : ExpandableListView,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_list_view().on_key_up(key_code, event)
}

///|
/// Indicates that the views created by the ListAdapter can contain focusable items.
/// Docs: <https://developer.android.com/reference/android/widget/ListView#setItemsCanFocus(boolean)>
pub fn ExpandableListView::set_items_can_focus(
  self : ExpandableListView,
  items_can_focus : Bool,
) -> Unit {
  self.as_list_view().set_items_can_focus(items_can_focus)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#getItemsCanFocus()>
pub fn ExpandableListView::items_can_focus(self : ExpandableListView) -> Bool {
  self.as_list_view().items_can_focus()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#isOpaque()>
pub fn ExpandableListView::is_opaque(self : ExpandableListView) -> Bool {
  self.as_list_view().is_opaque()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#setCacheColorHint(int)>
pub fn ExpandableListView::set_cache_color_hint(
  self : ExpandableListView,
  color : Int32,
) -> Unit {
  self.as_list_view().set_cache_color_hint(color)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#drawChild(android.graphics.Canvas,%20android.view.View,%20long)>
pub fn[T0 : @AndroidGraphics.IsCanvas, T1 : @AndroidView.IsView] ExpandableListView::draw_child(
  self : ExpandableListView,
  canvas : T0,
  child : T1,
  drawing_time : Int64,
) -> Bool {
  self.as_list_view().draw_child(canvas, child, drawing_time)
}

///|
/// Returns the drawable that will be drawn between each item in the list.
/// Docs: <https://developer.android.com/reference/android/widget/ListView#getDivider()>
pub fn ExpandableListView::divider(
  self : ExpandableListView,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_list_view().divider()
}

///|
/// Sets the drawable that will be drawn between each item in the list.
/// Docs: <https://developer.android.com/reference/android/widget/ListView#setDivider(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ExpandableListView::set_divider(
  self : ExpandableListView,
  divider : T?,
) -> Unit {
  self.as_list_view().set_divider(divider)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#getDividerHeight()>
pub fn ExpandableListView::divider_height(self : ExpandableListView) -> Int32 {
  self.as_list_view().divider_height()
}

///|
/// Sets the height of the divider that will be drawn between each item in the list.
/// Docs: <https://developer.android.com/reference/android/widget/ListView#setDividerHeight(int)>
pub fn ExpandableListView::set_divider_height(
  self : ExpandableListView,
  height : Int32,
) -> Unit {
  self.as_list_view().set_divider_height(height)
}

///|
/// Enables or disables the drawing of the divider for header views.
/// Docs: <https://developer.android.com/reference/android/widget/ListView#setHeaderDividersEnabled(boolean)>
pub fn ExpandableListView::set_header_dividers_enabled(
  self : ExpandableListView,
  header_dividers_enabled : Bool,
) -> Unit {
  self.as_list_view().set_header_dividers_enabled(header_dividers_enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#areHeaderDividersEnabled()>
pub fn ExpandableListView::are_header_dividers_enabled(
  self : ExpandableListView,
) -> Bool {
  self.as_list_view().are_header_dividers_enabled()
}

///|
/// Enables or disables the drawing of the divider for footer views.
/// Docs: <https://developer.android.com/reference/android/widget/ListView#setFooterDividersEnabled(boolean)>
pub fn ExpandableListView::set_footer_dividers_enabled(
  self : ExpandableListView,
  footer_dividers_enabled : Bool,
) -> Unit {
  self.as_list_view().set_footer_dividers_enabled(footer_dividers_enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#areFooterDividersEnabled()>
pub fn ExpandableListView::are_footer_dividers_enabled(
  self : ExpandableListView,
) -> Bool {
  self.as_list_view().are_footer_dividers_enabled()
}

///|
/// Sets the drawable that will be drawn above all other list content.
/// Docs: <https://developer.android.com/reference/android/widget/ListView#setOverscrollHeader(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ExpandableListView::set_overscroll_header(
  self : ExpandableListView,
  header : T,
) -> Unit {
  self.as_list_view().set_overscroll_header(header)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#getOverscrollHeader()>
pub fn ExpandableListView::overscroll_header(
  self : ExpandableListView,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_list_view().overscroll_header()
}

///|
/// Sets the drawable that will be drawn below all other list content.
/// Docs: <https://developer.android.com/reference/android/widget/ListView#setOverscrollFooter(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ExpandableListView::set_overscroll_footer(
  self : ExpandableListView,
  footer : T,
) -> Unit {
  self.as_list_view().set_overscroll_footer(footer)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#getOverscrollFooter()>
pub fn ExpandableListView::overscroll_footer(
  self : ExpandableListView,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_list_view().overscroll_footer()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ListView#onFocusChanged(boolean,%20int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ExpandableListView::on_focus_changed(
  self : ExpandableListView,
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
pub fn ExpandableListView::on_finish_inflate(self : ExpandableListView) -> Unit {
  self.as_list_view().on_finish_inflate()
}

///|
/// Returns the set of checked items ids.
/// Docs: <https://developer.android.com/reference/android/widget/ListView#getCheckItemIds()>
pub fn ExpandableListView::check_item_ids(
  self : ExpandableListView,
) -> @JniRuntime.JLongArray? {
  self.as_list_view().check_item_ids()
}

///|
/// Returns the number of items currently selected.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getCheckedItemCount()>
pub fn ExpandableListView::checked_item_count(
  self : ExpandableListView,
) -> Int32 {
  self.as_abs_list_view().checked_item_count()
}

///|
/// Returns the checked state of the specified position.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#isItemChecked(int)>
pub fn ExpandableListView::is_item_checked(
  self : ExpandableListView,
  position : Int32,
) -> Bool {
  self.as_abs_list_view().is_item_checked(position)
}

///|
/// Returns the currently checked item.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getCheckedItemPosition()>
pub fn ExpandableListView::checked_item_position(
  self : ExpandableListView,
) -> Int32 {
  self.as_abs_list_view().checked_item_position()
}

///|
/// Returns the set of checked items in the list.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getCheckedItemPositions()>
pub fn ExpandableListView::checked_item_positions(
  self : ExpandableListView,
) -> @AndroidUtil.SparseBooleanArray? {
  self.as_abs_list_view().checked_item_positions()
}

///|
/// Returns the set of checked items ids.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getCheckedItemIds()>
pub fn ExpandableListView::checked_item_ids(
  self : ExpandableListView,
) -> @JniRuntime.JLongArray? {
  self.as_abs_list_view().checked_item_ids()
}

///|
/// Clear any choices previously set
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#clearChoices()>
pub fn ExpandableListView::clear_choices(self : ExpandableListView) -> Unit {
  self.as_abs_list_view().clear_choices()
}

///|
/// Sets the checked state of the specified position.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setItemChecked(int,%20boolean)>
pub fn ExpandableListView::set_item_checked(
  self : ExpandableListView,
  position : Int32,
  value : Bool,
) -> Unit {
  self.as_abs_list_view().set_item_checked(position, value)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getChoiceMode()>
pub fn ExpandableListView::choice_mode(self : ExpandableListView) -> Int32 {
  self.as_abs_list_view().choice_mode()
}

///|
/// Defines the choice behavior for the List.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setChoiceMode(int)>
pub fn ExpandableListView::set_choice_mode(
  self : ExpandableListView,
  choice_mode : Int32,
) -> Unit {
  self.as_abs_list_view().set_choice_mode(choice_mode)
}

///|
/// Set a `MultiChoiceModeListener` that will manage the lifecycle of the selection `ActionMode`.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setMultiChoiceModeListener(android.widget.AbsListView.MultiChoiceModeListener)>
pub fn[T : IsAbsListView_MultiChoiceModeListener] ExpandableListView::set_multi_choice_mode_listener(
  self : ExpandableListView,
  listener : T,
) -> Unit {
  self.as_abs_list_view().set_multi_choice_mode_listener(listener)
}

///|
/// Specifies whether fast scrolling is enabled or disabled.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setFastScrollEnabled(boolean)>
pub fn ExpandableListView::set_fast_scroll_enabled(
  self : ExpandableListView,
  enabled : Bool,
) -> Unit {
  self.as_abs_list_view().set_fast_scroll_enabled(enabled)
}

///|
/// Specifies the style of the fast scroller decorations.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setFastScrollStyle(int)>
pub fn ExpandableListView::set_fast_scroll_style(
  self : ExpandableListView,
  style_res_id : Int32,
) -> Unit {
  self.as_abs_list_view().set_fast_scroll_style(style_res_id)
}

///|
/// Set whether or not the fast scroller should always be shown in place of the standard scroll bars.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setFastScrollAlwaysVisible(boolean)>
pub fn ExpandableListView::set_fast_scroll_always_visible(
  self : ExpandableListView,
  always_show : Bool,
) -> Unit {
  self.as_abs_list_view().set_fast_scroll_always_visible(always_show)
}

///|
/// Returns true if the fast scroller is set to always show on this view.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#isFastScrollAlwaysVisible()>
pub fn ExpandableListView::is_fast_scroll_always_visible(
  self : ExpandableListView,
) -> Bool {
  self.as_abs_list_view().is_fast_scroll_always_visible()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getVerticalScrollbarWidth()>
pub fn ExpandableListView::vertical_scrollbar_width(
  self : ExpandableListView,
) -> Int32 {
  self.as_abs_list_view().vertical_scrollbar_width()
}

///|
/// Returns true if the fast scroller is enabled.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#isFastScrollEnabled()>
pub fn ExpandableListView::is_fast_scroll_enabled(
  self : ExpandableListView,
) -> Bool {
  self.as_abs_list_view().is_fast_scroll_enabled()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setVerticalScrollbarPosition(int)>
pub fn ExpandableListView::set_vertical_scrollbar_position(
  self : ExpandableListView,
  position : Int32,
) -> Unit {
  self.as_abs_list_view().set_vertical_scrollbar_position(position)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setScrollBarStyle(int)>
pub fn ExpandableListView::set_scroll_bar_style(
  self : ExpandableListView,
  style : Int32,
) -> Unit {
  self.as_abs_list_view().set_scroll_bar_style(style)
}

///|
/// When smooth scrollbar is enabled, the position and size of the scrollbar thumb is computed based on the number of visible pixels in the visible items.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setSmoothScrollbarEnabled(boolean)>
pub fn ExpandableListView::set_smooth_scrollbar_enabled(
  self : ExpandableListView,
  enabled : Bool,
) -> Unit {
  self.as_abs_list_view().set_smooth_scrollbar_enabled(enabled)
}

///|
/// Returns the current state of the fast scroll feature.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#isSmoothScrollbarEnabled()>
pub fn ExpandableListView::is_smooth_scrollbar_enabled(
  self : ExpandableListView,
) -> Bool {
  self.as_abs_list_view().is_smooth_scrollbar_enabled()
}

///|
/// Set the listener that will receive notifications every time the list scrolls.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setOnScrollListener(android.widget.AbsListView.OnScrollListener)>
pub fn[T : IsAbsListView_OnScrollListener] ExpandableListView::set_on_scroll_listener(
  self : ExpandableListView,
  l : T,
) -> Unit {
  self.as_abs_list_view().set_on_scroll_listener(l)
}

///|
/// Indicates whether the children's drawing cache is used during a scroll.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#isScrollingCacheEnabled()>
pub fn ExpandableListView::is_scrolling_cache_enabled(
  self : ExpandableListView,
) -> Bool {
  self.as_abs_list_view().is_scrolling_cache_enabled()
}

///|
/// Enables or disables the children's drawing cache during a scroll.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setScrollingCacheEnabled(boolean)>
pub fn ExpandableListView::set_scrolling_cache_enabled(
  self : ExpandableListView,
  enabled : Bool,
) -> Unit {
  self.as_abs_list_view().set_scrolling_cache_enabled(enabled)
}

///|
/// Enables or disables the type filter window.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setTextFilterEnabled(boolean)>
pub fn ExpandableListView::set_text_filter_enabled(
  self : ExpandableListView,
  text_filter_enabled : Bool,
) -> Unit {
  self.as_abs_list_view().set_text_filter_enabled(text_filter_enabled)
}

///|
/// Indicates whether type filtering is enabled for this view
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#isTextFilterEnabled()>
pub fn ExpandableListView::is_text_filter_enabled(
  self : ExpandableListView,
) -> Bool {
  self.as_abs_list_view().is_text_filter_enabled()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getFocusedRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ExpandableListView::get_focused_rect(
  self : ExpandableListView,
  r : T,
) -> Unit {
  self.as_abs_list_view().get_focused_rect(r)
}

///|
/// Indicates whether the content of this view is pinned to, or stacked from, the bottom edge.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#isStackFromBottom()>
pub fn ExpandableListView::is_stack_from_bottom(
  self : ExpandableListView,
) -> Bool {
  self.as_abs_list_view().is_stack_from_bottom()
}

///|
/// When stack from bottom is set to true, the list fills its content starting from the bottom of the view.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setStackFromBottom(boolean)>
pub fn ExpandableListView::set_stack_from_bottom(
  self : ExpandableListView,
  stack_from_bottom : Bool,
) -> Unit {
  self.as_abs_list_view().set_stack_from_bottom(stack_from_bottom)
}

///|
/// Sets the initial value for the text filter.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setFilterText(java.lang.String)>
pub fn ExpandableListView::set_filter_text(
  self : ExpandableListView,
  filter_text : String,
) -> Unit {
  self.as_abs_list_view().set_filter_text(filter_text)
}

///|
/// Returns the list's text filter, if available.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getTextFilter()>
pub fn ExpandableListView::text_filter(
  self : ExpandableListView,
) -> @JavaLang.CharSequence? {
  self.as_abs_list_view().text_filter()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#requestLayout()>
pub fn ExpandableListView::request_layout(self : ExpandableListView) -> Unit {
  self.as_abs_list_view().request_layout()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#computeVerticalScrollExtent()>
pub fn ExpandableListView::compute_vertical_scroll_extent(
  self : ExpandableListView,
) -> Int32 {
  self.as_abs_list_view().compute_vertical_scroll_extent()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#computeVerticalScrollOffset()>
pub fn ExpandableListView::compute_vertical_scroll_offset(
  self : ExpandableListView,
) -> Int32 {
  self.as_abs_list_view().compute_vertical_scroll_offset()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#computeVerticalScrollRange()>
pub fn ExpandableListView::compute_vertical_scroll_range(
  self : ExpandableListView,
) -> Int32 {
  self.as_abs_list_view().compute_vertical_scroll_range()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getTopFadingEdgeStrength()>
pub fn ExpandableListView::top_fading_edge_strength(
  self : ExpandableListView,
) -> Float {
  self.as_abs_list_view().top_fading_edge_strength()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getBottomFadingEdgeStrength()>
pub fn ExpandableListView::bottom_fading_edge_strength(
  self : ExpandableListView,
) -> Float {
  self.as_abs_list_view().bottom_fading_edge_strength()
}

///|
/// Subclasses should NOT override this method but `#layoutChildren()` instead.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#onLayout(boolean,%20int,%20int,%20int,%20int)>
pub fn ExpandableListView::on_layout(
  self : ExpandableListView,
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
pub fn ExpandableListView::selected_view(
  self : ExpandableListView,
) -> @AndroidView.View? {
  self.as_abs_list_view().selected_view()
}

///|
/// List padding is the maximum of the normal view's padding and the padding of the selector.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getListPaddingTop()>
pub fn ExpandableListView::list_padding_top(self : ExpandableListView) -> Int32 {
  self.as_abs_list_view().list_padding_top()
}

///|
/// List padding is the maximum of the normal view's padding and the padding of the selector.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getListPaddingBottom()>
pub fn ExpandableListView::list_padding_bottom(
  self : ExpandableListView,
) -> Int32 {
  self.as_abs_list_view().list_padding_bottom()
}

///|
/// List padding is the maximum of the normal view's padding and the padding of the selector.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getListPaddingLeft()>
pub fn ExpandableListView::list_padding_left(
  self : ExpandableListView,
) -> Int32 {
  self.as_abs_list_view().list_padding_left()
}

///|
/// List padding is the maximum of the normal view's padding and the padding of the selector.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getListPaddingRight()>
pub fn ExpandableListView::list_padding_right(
  self : ExpandableListView,
) -> Int32 {
  self.as_abs_list_view().list_padding_right()
}

///|
/// Returns whether the selected child view (from the adapter's getView) is enabled.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#isSelectedChildViewEnabled()>
pub fn ExpandableListView::is_selected_child_view_enabled(
  self : ExpandableListView,
) -> Bool raise @JniRuntime.JniError {
  self.as_abs_list_view().is_selected_child_view_enabled()
}

///|
/// Set whether the selected child view (from the adapter's getView) is enabled.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setSelectedChildViewEnabled(boolean)>
pub fn ExpandableListView::set_selected_child_view_enabled(
  self : ExpandableListView,
  selected_child_view_enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_abs_list_view()
  .set_selected_child_view_enabled(selected_child_view_enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#isPaddingOffsetRequired()>
pub fn ExpandableListView::is_padding_offset_required(
  self : ExpandableListView,
) -> Bool {
  self.as_abs_list_view().is_padding_offset_required()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getLeftPaddingOffset()>
pub fn ExpandableListView::left_padding_offset(
  self : ExpandableListView,
) -> Int32 {
  self.as_abs_list_view().left_padding_offset()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getTopPaddingOffset()>
pub fn ExpandableListView::top_padding_offset(
  self : ExpandableListView,
) -> Int32 {
  self.as_abs_list_view().top_padding_offset()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getRightPaddingOffset()>
pub fn ExpandableListView::right_padding_offset(
  self : ExpandableListView,
) -> Int32 {
  self.as_abs_list_view().right_padding_offset()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getBottomPaddingOffset()>
pub fn ExpandableListView::bottom_padding_offset(
  self : ExpandableListView,
) -> Int32 {
  self.as_abs_list_view().bottom_padding_offset()
}

///|
/// Controls whether the selection highlight drawable should be drawn on top of the item or behind it.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setDrawSelectorOnTop(boolean)>
pub fn ExpandableListView::set_draw_selector_on_top(
  self : ExpandableListView,
  on_top : Bool,
) -> Unit {
  self.as_abs_list_view().set_draw_selector_on_top(on_top)
}

///|
/// Returns whether the selection highlight drawable should be drawn on top of the item or behind it.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#isDrawSelectorOnTop()>
pub fn ExpandableListView::is_draw_selector_on_top(
  self : ExpandableListView,
) -> Bool raise @JniRuntime.JniError {
  self.as_abs_list_view().is_draw_selector_on_top()
}

///|
/// Set a Drawable that should be used to highlight the currently selected item.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setSelector(int)>
pub fn ExpandableListView::set_selector_int(
  self : ExpandableListView,
  res_id : Int32,
) -> Unit {
  self.as_abs_list_view().set_selector_int(res_id)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setSelector(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ExpandableListView::set_selector(
  self : ExpandableListView,
  sel : T,
) -> Unit {
  self.as_abs_list_view().set_selector(sel)
}

///|
/// Returns the selector `android.graphics.drawable.Drawable` that is used to draw the selection in the list.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getSelector()>
pub fn ExpandableListView::selector(
  self : ExpandableListView,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_abs_list_view().selector()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setScrollIndicators(android.view.View,%20android.view.View)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] ExpandableListView::set_scroll_indicators(
  self : ExpandableListView,
  up : T0,
  down : T1,
) -> Unit {
  self.as_abs_list_view().set_scroll_indicators(up, down)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#drawableStateChanged()>
pub fn ExpandableListView::drawable_state_changed(
  self : ExpandableListView,
) -> Unit {
  self.as_abs_list_view().drawable_state_changed()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#verifyDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ExpandableListView::verify_drawable(
  self : ExpandableListView,
  dr : T,
) -> Bool {
  self.as_abs_list_view().verify_drawable(dr)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#jumpDrawablesToCurrentState()>
pub fn ExpandableListView::jump_drawables_to_current_state(
  self : ExpandableListView,
) -> Unit {
  self.as_abs_list_view().jump_drawables_to_current_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#onAttachedToWindow()>
pub fn ExpandableListView::on_attached_to_window(
  self : ExpandableListView,
) -> Unit {
  self.as_abs_list_view().on_attached_to_window()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#onWindowFocusChanged(boolean)>
pub fn ExpandableListView::on_window_focus_changed(
  self : ExpandableListView,
  has_window_focus : Bool,
) -> Unit {
  self.as_abs_list_view().on_window_focus_changed(has_window_focus)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#onCancelPendingInputEvents()>
pub fn ExpandableListView::on_cancel_pending_input_events(
  self : ExpandableListView,
) -> Unit {
  self.as_abs_list_view().on_cancel_pending_input_events()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getContextMenuInfo()>
pub fn ExpandableListView::context_menu_info(
  self : ExpandableListView,
) -> @AndroidView.ContextMenu_ContextMenuInfo? {
  self.as_abs_list_view().context_menu_info()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#showContextMenu()>
pub fn ExpandableListView::show_context_menu(self : ExpandableListView) -> Bool {
  self.as_abs_list_view().show_context_menu()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#showContextMenu(float,%20float)>
pub fn ExpandableListView::show_context_menu_float_float(
  self : ExpandableListView,
  x : Float,
  y : Float,
) -> Bool {
  self.as_abs_list_view().show_context_menu_float_float(x, y)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#showContextMenuForChild(android.view.View)>
pub fn[T : @AndroidView.IsView] ExpandableListView::show_context_menu_for_child(
  self : ExpandableListView,
  original_view : T,
) -> Bool {
  self.as_abs_list_view().show_context_menu_for_child(original_view)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#showContextMenuForChild(android.view.View,%20float,%20float)>
pub fn[T : @AndroidView.IsView] ExpandableListView::show_context_menu_for_child_float_float(
  self : ExpandableListView,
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
pub fn ExpandableListView::dispatch_set_pressed(
  self : ExpandableListView,
  pressed : Bool,
) -> Unit {
  self.as_abs_list_view().dispatch_set_pressed(pressed)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#dispatchDrawableHotspotChanged(float,%20float)>
pub fn ExpandableListView::dispatch_drawable_hotspot_changed(
  self : ExpandableListView,
  x : Float,
  y : Float,
) -> Unit {
  self.as_abs_list_view().dispatch_drawable_hotspot_changed(x, y)
}

///|
/// Maps a point to a position in the list.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#pointToPosition(int,%20int)>
pub fn ExpandableListView::point_to_position(
  self : ExpandableListView,
  x : Int32,
  y : Int32,
) -> Int32 {
  self.as_abs_list_view().point_to_position(x, y)
}

///|
/// Maps a point to a the rowId of the item which intersects that point.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#pointToRowId(int,%20int)>
pub fn ExpandableListView::point_to_row_id(
  self : ExpandableListView,
  x : Int32,
  y : Int32,
) -> Int64 {
  self.as_abs_list_view().point_to_row_id(x, y)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#onTouchModeChanged(boolean)>
pub fn ExpandableListView::on_touch_mode_changed(
  self : ExpandableListView,
  is_in_touch_mode : Bool,
) -> Unit {
  self.as_abs_list_view().on_touch_mode_changed(is_in_touch_mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#onTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] ExpandableListView::on_touch_event(
  self : ExpandableListView,
  ev : T,
) -> Bool {
  self.as_abs_list_view().on_touch_event(ev)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#onOverScrolled(int,%20int,%20boolean,%20boolean)>
pub fn ExpandableListView::on_over_scrolled(
  self : ExpandableListView,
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
pub fn[T : @AndroidView.IsMotionEvent] ExpandableListView::on_generic_motion_event(
  self : ExpandableListView,
  event : T,
) -> Bool {
  self.as_abs_list_view().on_generic_motion_event(event)
}

///|
/// Initiate a fling with the given velocity.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#fling(int)>
pub fn ExpandableListView::fling(
  self : ExpandableListView,
  velocity_y : Int32,
) -> Unit {
  self.as_abs_list_view().fling(velocity_y)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#onStartNestedScroll(android.view.View,%20android.view.View,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] ExpandableListView::on_start_nested_scroll(
  self : ExpandableListView,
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
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] ExpandableListView::on_nested_scroll_accepted(
  self : ExpandableListView,
  child : T0,
  target : T1,
  axes : Int32,
) -> Unit {
  self.as_abs_list_view().on_nested_scroll_accepted(child, target, axes)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#onNestedScroll(android.view.View,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsView] ExpandableListView::on_nested_scroll(
  self : ExpandableListView,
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
pub fn[T : @AndroidView.IsView] ExpandableListView::on_nested_fling(
  self : ExpandableListView,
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
pub fn[T : @AndroidGraphics.IsCanvas] ExpandableListView::draw(
  self : ExpandableListView,
  canvas : T,
) -> Unit {
  self.as_abs_list_view().draw(canvas)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#requestDisallowInterceptTouchEvent(boolean)>
pub fn ExpandableListView::request_disallow_intercept_touch_event(
  self : ExpandableListView,
  disallow_intercept : Bool,
) -> Unit {
  self
  .as_abs_list_view()
  .request_disallow_intercept_touch_event(disallow_intercept)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#onInterceptHoverEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] ExpandableListView::on_intercept_hover_event(
  self : ExpandableListView,
  event : T,
) -> Bool {
  self.as_abs_list_view().on_intercept_hover_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#onResolvePointerIcon(android.view.MotionEvent,%20int)>
pub fn[T : @AndroidView.IsMotionEvent] ExpandableListView::on_resolve_pointer_icon(
  self : ExpandableListView,
  event : T,
  pointer_index : Int32,
) -> @AndroidView.PointerIcon? {
  self.as_abs_list_view().on_resolve_pointer_icon(event, pointer_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#onInterceptTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] ExpandableListView::on_intercept_touch_event(
  self : ExpandableListView,
  ev : T,
) -> Bool {
  self.as_abs_list_view().on_intercept_touch_event(ev)
}

///|
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#addTouchables(java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] ExpandableListView::add_touchables(
  self : ExpandableListView,
  views : T,
) -> Unit {
  self.as_abs_list_view().add_touchables(views)
}

///|
/// The amount of friction applied to flings.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setFriction(float)>
pub fn ExpandableListView::set_friction(
  self : ExpandableListView,
  friction : Float,
) -> Unit {
  self.as_abs_list_view().set_friction(friction)
}

///|
/// Sets a scale factor for the fling velocity.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setVelocityScale(float)>
pub fn ExpandableListView::set_velocity_scale(
  self : ExpandableListView,
  scale : Float,
) -> Unit {
  self.as_abs_list_view().set_velocity_scale(scale)
}

///|
/// Smoothly scroll to the specified adapter position.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#smoothScrollToPositionFromTop(int,%20int,%20int)>
pub fn ExpandableListView::smooth_scroll_to_position_from_top_int(
  self : ExpandableListView,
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
pub fn ExpandableListView::smooth_scroll_to_position_from_top(
  self : ExpandableListView,
  position : Int32,
  offset : Int32,
) -> Unit {
  self.as_abs_list_view().smooth_scroll_to_position_from_top(position, offset)
}

///|
/// Smoothly scroll to the specified adapter position.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#smoothScrollToPosition(int,%20int)>
pub fn ExpandableListView::smooth_scroll_to_position_int(
  self : ExpandableListView,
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
pub fn ExpandableListView::smooth_scroll_by(
  self : ExpandableListView,
  distance : Int32,
  duration : Int32,
) -> Unit {
  self.as_abs_list_view().smooth_scroll_by(distance, duration)
}

///|
/// Scrolls the list items within the view by a specified number of pixels.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#scrollListBy(int)>
pub fn ExpandableListView::scroll_list_by(
  self : ExpandableListView,
  y : Int32,
) -> Unit {
  self.as_abs_list_view().scroll_list_by(y)
}

///|
/// Check if the items in the list can be scrolled in a certain direction.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#canScrollList(int)>
pub fn ExpandableListView::can_scroll_list(
  self : ExpandableListView,
  direction : Int32,
) -> Bool {
  self.as_abs_list_view().can_scroll_list(direction)
}

///|
/// Causes all the views to be rebuilt and redrawn.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#invalidateViews()>
pub fn ExpandableListView::invalidate_views(self : ExpandableListView) -> Unit {
  self.as_abs_list_view().invalidate_views()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#handleDataChanged()>
pub fn ExpandableListView::handle_data_changed(
  self : ExpandableListView,
) -> Unit {
  self.as_abs_list_view().handle_data_changed()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#onDisplayHint(int)>
pub fn ExpandableListView::on_display_hint(
  self : ExpandableListView,
  hint : Int32,
) -> Unit {
  self.as_abs_list_view().on_display_hint(hint)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#isInFilterMode()>
pub fn ExpandableListView::is_in_filter_mode(self : ExpandableListView) -> Bool {
  self.as_abs_list_view().is_in_filter_mode()
}

///|
/// Return an InputConnection for editing of the filter text.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#onCreateInputConnection(android.view.inputmethod.EditorInfo)>
pub fn[T : @AndroidViewInputmethod.IsEditorInfo] ExpandableListView::on_create_input_connection(
  self : ExpandableListView,
  out_attrs : T,
) -> @AndroidViewInputmethod.InputConnection? {
  self.as_abs_list_view().on_create_input_connection(out_attrs)
}

///|
/// For filtering we proxy an input connection to an internal text editor, and this allows the proxying to happen.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#checkInputConnectionProxy(android.view.View)>
pub fn[T : @AndroidView.IsView] ExpandableListView::check_input_connection_proxy(
  self : ExpandableListView,
  view : T,
) -> Bool {
  self.as_abs_list_view().check_input_connection_proxy(view)
}

///|
/// Clear the text filter.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#clearTextFilter()>
pub fn ExpandableListView::clear_text_filter(self : ExpandableListView) -> Unit {
  self.as_abs_list_view().clear_text_filter()
}

///|
/// Returns if the ListView currently has a text filter.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#hasTextFilter()>
pub fn ExpandableListView::has_text_filter(self : ExpandableListView) -> Bool {
  self.as_abs_list_view().has_text_filter()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#onGlobalLayout()>
pub fn ExpandableListView::on_global_layout(self : ExpandableListView) -> Unit {
  self.as_abs_list_view().on_global_layout()
}

///|
/// For our text watcher that is associated with the text filter.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#beforeTextChanged(java.lang.CharSequence,%20int,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] ExpandableListView::before_text_changed(
  self : ExpandableListView,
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
pub fn[T : @JavaLang.ToCharSequence] ExpandableListView::on_text_changed(
  self : ExpandableListView,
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
pub fn[T : @AndroidText.IsEditable] ExpandableListView::after_text_changed(
  self : ExpandableListView,
  s : T,
) -> Unit {
  self.as_abs_list_view().after_text_changed(s)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#onFilterComplete(int)>
pub fn ExpandableListView::on_filter_complete(
  self : ExpandableListView,
  count : Int32,
) -> Unit {
  self.as_abs_list_view().on_filter_complete(count)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#generateDefaultLayoutParams()>
pub fn ExpandableListView::generate_default_layout_params(
  self : ExpandableListView,
) -> @AndroidView.ViewGroup_LayoutParams? {
  self.as_abs_list_view().generate_default_layout_params()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#generateLayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] ExpandableListView::generate_layout_params_layout_params(
  self : ExpandableListView,
  p : T,
) -> @AndroidView.ViewGroup_LayoutParams? {
  self.as_abs_list_view().generate_layout_params_layout_params(p)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#generateLayoutParams(android.util.AttributeSet)>
pub fn[T : @AndroidUtil.IsAttributeSet] ExpandableListView::generate_layout_params(
  self : ExpandableListView,
  attrs : T,
) -> AbsListView_LayoutParams? {
  self.as_abs_list_view().generate_layout_params(attrs)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#checkLayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] ExpandableListView::check_layout_params(
  self : ExpandableListView,
  p : T,
) -> Bool {
  self.as_abs_list_view().check_layout_params(p)
}

///|
/// Puts the list or grid into transcript mode.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setTranscriptMode(int)>
pub fn ExpandableListView::set_transcript_mode(
  self : ExpandableListView,
  mode : Int32,
) -> Unit {
  self.as_abs_list_view().set_transcript_mode(mode)
}

///|
/// Returns the current transcript mode.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getTranscriptMode()>
pub fn ExpandableListView::transcript_mode(self : ExpandableListView) -> Int32 {
  self.as_abs_list_view().transcript_mode()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getSolidColor()>
pub fn ExpandableListView::solid_color(self : ExpandableListView) -> Int32 {
  self.as_abs_list_view().solid_color()
}

///|
/// When set to a non-zero value, the cache color hint indicates that this list is always drawn on top of a solid, single-color, opaque background
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getCacheColorHint()>
pub fn ExpandableListView::cache_color_hint(self : ExpandableListView) -> Int32 {
  self.as_abs_list_view().cache_color_hint()
}

///|
/// Move all views (excluding headers and footers) held by this AbsListView into the supplied List.
/// signature: (Ljava/util/List<Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#reclaimViews(java.util.List)>
pub fn[T : @JavaUtil.IsList] ExpandableListView::reclaim_views(
  self : ExpandableListView,
  views : T,
) -> Unit {
  self.as_abs_list_view().reclaim_views(views)
}

///|
/// This defers a notifyDataSetChanged on the pending RemoteViewsAdapter if it has not connected yet.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#deferNotifyDataSetChanged()>
pub fn ExpandableListView::defer_notify_data_set_changed(
  self : ExpandableListView,
) -> Unit {
  self.as_abs_list_view().defer_notify_data_set_changed()
}

///|
/// Called back when the adapter connects to the RemoteViewsService.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#onRemoteAdapterConnected()>
pub fn ExpandableListView::on_remote_adapter_connected(
  self : ExpandableListView,
) -> Bool {
  self.as_abs_list_view().on_remote_adapter_connected()
}

///|
/// Called back when the adapter disconnects from the RemoteViewsService.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#onRemoteAdapterDisconnected()>
pub fn ExpandableListView::on_remote_adapter_disconnected(
  self : ExpandableListView,
) -> Unit {
  self.as_abs_list_view().on_remote_adapter_disconnected()
}

///|
/// Sets the edge effect color for both top and bottom edge effects.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setEdgeEffectColor(int)>
pub fn ExpandableListView::set_edge_effect_color(
  self : ExpandableListView,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_abs_list_view().set_edge_effect_color(color)
}

///|
/// Sets the bottom edge effect color.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setBottomEdgeEffectColor(int)>
pub fn ExpandableListView::set_bottom_edge_effect_color(
  self : ExpandableListView,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_abs_list_view().set_bottom_edge_effect_color(color)
}

///|
/// Sets the top edge effect color.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setTopEdgeEffectColor(int)>
pub fn ExpandableListView::set_top_edge_effect_color(
  self : ExpandableListView,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_abs_list_view().set_top_edge_effect_color(color)
}

///|
/// Returns the top edge effect color.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getTopEdgeEffectColor()>
pub fn ExpandableListView::top_edge_effect_color(
  self : ExpandableListView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_abs_list_view().top_edge_effect_color()
}

///|
/// Returns the bottom edge effect color.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#getBottomEdgeEffectColor()>
pub fn ExpandableListView::bottom_edge_effect_color(
  self : ExpandableListView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_abs_list_view().bottom_edge_effect_color()
}

///|
/// Sets the recycler listener to be notified whenever a View is set aside in the recycler for later reuse.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setRecyclerListener(android.widget.AbsListView.RecyclerListener)>
pub fn[T : IsAbsListView_RecyclerListener] ExpandableListView::set_recycler_listener(
  self : ExpandableListView,
  listener : T,
) -> Unit {
  self.as_abs_list_view().set_recycler_listener(listener)
}

///|
/// This method will initialize the fields of the `ViewStructure` using the base implementation in `View`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#onProvideContentCaptureStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] ExpandableListView::on_provide_content_capture_structure(
  self : ExpandableListView,
  structure : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_abs_list_view().on_provide_content_capture_structure(structure, flags)
}

///|
/// Sets the selected item and positions the selection y pixels from the top edge of the ListView.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView#setSelectionFromTop(int,%20int)>
pub fn ExpandableListView::set_selection_from_top(
  self : ExpandableListView,
  position : Int32,
  y : Int32,
) -> Unit {
  self.as_abs_list_view().set_selection_from_top(position, y)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#getOnItemClickListener()>
pub fn ExpandableListView::on_item_click_listener(
  self : ExpandableListView,
) -> AdapterView_OnItemClickListener? {
  let super_ : AdapterView[@JniRuntime.JObject] = AdapterView::from_jobject(
    self.0,
  )
  super_.on_item_click_listener()
}

///|
/// Register a callback to be invoked when an item in this AdapterView has been clicked and held
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#setOnItemLongClickListener(android.widget.AdapterView.OnItemLongClickListener)>
pub fn[T : IsAdapterView_OnItemLongClickListener] ExpandableListView::set_on_item_long_click_listener(
  self : ExpandableListView,
  listener : T,
) -> Unit {
  let super_ : AdapterView[@JniRuntime.JObject] = AdapterView::from_jobject(
    self.0,
  )
  super_.set_on_item_long_click_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#getOnItemLongClickListener()>
pub fn ExpandableListView::on_item_long_click_listener(
  self : ExpandableListView,
) -> AdapterView_OnItemLongClickListener? {
  let super_ : AdapterView[@JniRuntime.JObject] = AdapterView::from_jobject(
    self.0,
  )
  super_.on_item_long_click_listener()
}

///|
/// Register a callback to be invoked when an item in this AdapterView has been selected.
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#setOnItemSelectedListener(android.widget.AdapterView.OnItemSelectedListener)>
pub fn[T : IsAdapterView_OnItemSelectedListener] ExpandableListView::set_on_item_selected_listener(
  self : ExpandableListView,
  listener : T?,
) -> Unit {
  let super_ : AdapterView[@JniRuntime.JObject] = AdapterView::from_jobject(
    self.0,
  )
  super_.set_on_item_selected_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#getOnItemSelectedListener()>
pub fn ExpandableListView::on_item_selected_listener(
  self : ExpandableListView,
) -> AdapterView_OnItemSelectedListener? {
  let super_ : AdapterView[@JniRuntime.JObject] = AdapterView::from_jobject(
    self.0,
  )
  super_.on_item_selected_listener()
}

///|
/// This method is not supported and throws an UnsupportedOperationException when called.
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#addView(android.view.View)>
pub fn[T : @AndroidView.IsView] ExpandableListView::add_view(
  self : ExpandableListView,
  child : T,
) -> Unit {
  let super_ : AdapterView[@JniRuntime.JObject] = AdapterView::from_jobject(
    self.0,
  )
  super_.add_view(child)
}

///|
/// This method is not supported and throws an UnsupportedOperationException when called.
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#addView(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] ExpandableListView::add_view_int(
  self : ExpandableListView,
  child : T,
  index : Int32,
) -> Unit {
  let super_ : AdapterView[@JniRuntime.JObject] = AdapterView::from_jobject(
    self.0,
  )
  super_.add_view_int(child, index)
}

///|
/// This method is not supported and throws an UnsupportedOperationException when called.
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#addView(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] ExpandableListView::add_view_layout_params(
  self : ExpandableListView,
  child : T0,
  params : T1,
) -> Unit {
  let super_ : AdapterView[@JniRuntime.JObject] = AdapterView::from_jobject(
    self.0,
  )
  super_.add_view_layout_params(child, params)
}

///|
/// This method is not supported and throws an UnsupportedOperationException when called.
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#addView(android.view.View,%20int,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup_LayoutParams] ExpandableListView::add_view_int_layout_params(
  self : ExpandableListView,
  child : T0,
  index : Int32,
  params : T2,
) -> Unit {
  let super_ : AdapterView[@JniRuntime.JObject] = AdapterView::from_jobject(
    self.0,
  )
  super_.add_view_int_layout_params(child, index, params)
}

///|
/// This method is not supported and throws an UnsupportedOperationException when called.
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#removeView(android.view.View)>
pub fn[T : @AndroidView.IsView] ExpandableListView::remove_view(
  self : ExpandableListView,
  child : T,
) -> Unit {
  let super_ : AdapterView[@JniRuntime.JObject] = AdapterView::from_jobject(
    self.0,
  )
  super_.remove_view(child)
}

///|
/// This method is not supported and throws an UnsupportedOperationException when called.
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#removeViewAt(int)>
pub fn ExpandableListView::remove_view_at(
  self : ExpandableListView,
  index : Int32,
) -> Unit {
  let super_ : AdapterView[@JniRuntime.JObject] = AdapterView::from_jobject(
    self.0,
  )
  super_.remove_view_at(index)
}

///|
/// This method is not supported and throws an UnsupportedOperationException when called.
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#removeAllViews()>
pub fn ExpandableListView::remove_all_views(self : ExpandableListView) -> Unit {
  let super_ : AdapterView[@JniRuntime.JObject] = AdapterView::from_jobject(
    self.0,
  )
  super_.remove_all_views()
}

///|
/// Return the position of the currently selected item within the adapter's data set
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#getSelectedItemPosition()>
pub fn ExpandableListView::selected_item_position(
  self : ExpandableListView,
) -> Int32 {
  let super_ : AdapterView[@JniRuntime.JObject] = AdapterView::from_jobject(
    self.0,
  )
  super_.selected_item_position()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#getSelectedItemId()>
pub fn ExpandableListView::selected_item_id(self : ExpandableListView) -> Int64 {
  let super_ : AdapterView[@JniRuntime.JObject] = AdapterView::from_jobject(
    self.0,
  )
  super_.selected_item_id()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#getSelectedItem()>
pub fn ExpandableListView::selected_item(
  self : ExpandableListView,
) -> @JavaLang.Object? {
  let super_ : AdapterView[@JniRuntime.JObject] = AdapterView::from_jobject(
    self.0,
  )
  super_.selected_item()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#getCount()>
pub fn ExpandableListView::count(self : ExpandableListView) -> Int32 {
  let super_ : AdapterView[@JniRuntime.JObject] = AdapterView::from_jobject(
    self.0,
  )
  super_.count()
}

///|
/// Returns the position within the adapter's data set for the view, where view is a an adapter item or a descendant of an adapter item.
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#getPositionForView(android.view.View)>
pub fn[T : @AndroidView.IsView] ExpandableListView::get_position_for_view(
  self : ExpandableListView,
  view : T,
) -> Int32 {
  let super_ : AdapterView[@JniRuntime.JObject] = AdapterView::from_jobject(
    self.0,
  )
  super_.get_position_for_view(view)
}

///|
/// Returns the position within the adapter's data set for the first item displayed on screen.
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#getFirstVisiblePosition()>
pub fn ExpandableListView::first_visible_position(
  self : ExpandableListView,
) -> Int32 {
  let super_ : AdapterView[@JniRuntime.JObject] = AdapterView::from_jobject(
    self.0,
  )
  super_.first_visible_position()
}

///|
/// Returns the position within the adapter's data set for the last item displayed on screen.
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#getLastVisiblePosition()>
pub fn ExpandableListView::last_visible_position(
  self : ExpandableListView,
) -> Int32 {
  let super_ : AdapterView[@JniRuntime.JObject] = AdapterView::from_jobject(
    self.0,
  )
  super_.last_visible_position()
}

///|
/// Sets the view to show if the adapter is empty
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#setEmptyView(android.view.View)>
pub fn[T : @AndroidView.IsView] ExpandableListView::set_empty_view(
  self : ExpandableListView,
  empty_view : T,
) -> Unit {
  let super_ : AdapterView[@JniRuntime.JObject] = AdapterView::from_jobject(
    self.0,
  )
  super_.set_empty_view(empty_view)
}

///|
/// When the current adapter is empty, the AdapterView can display a special view called the empty view.
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#getEmptyView()>
pub fn ExpandableListView::empty_view(
  self : ExpandableListView,
) -> @AndroidView.View? {
  let super_ : AdapterView[@JniRuntime.JObject] = AdapterView::from_jobject(
    self.0,
  )
  super_.empty_view()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#setFocusable(int)>
pub fn ExpandableListView::set_focusable_int(
  self : ExpandableListView,
  focusable : Int32,
) -> Unit {
  let super_ : AdapterView[@JniRuntime.JObject] = AdapterView::from_jobject(
    self.0,
  )
  super_.set_focusable_int(focusable)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#setFocusableInTouchMode(boolean)>
pub fn ExpandableListView::set_focusable_in_touch_mode(
  self : ExpandableListView,
  focusable : Bool,
) -> Unit {
  let super_ : AdapterView[@JniRuntime.JObject] = AdapterView::from_jobject(
    self.0,
  )
  super_.set_focusable_in_touch_mode(focusable)
}

///|
/// Gets the data associated with the specified position in the list.
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#getItemAtPosition(int)>
pub fn ExpandableListView::get_item_at_position(
  self : ExpandableListView,
  position : Int32,
) -> @JavaLang.Object? {
  let super_ : AdapterView[@JniRuntime.JObject] = AdapterView::from_jobject(
    self.0,
  )
  super_.get_item_at_position(position)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#getItemIdAtPosition(int)>
pub fn ExpandableListView::get_item_id_at_position(
  self : ExpandableListView,
  position : Int32,
) -> Int64 {
  let super_ : AdapterView[@JniRuntime.JObject] = AdapterView::from_jobject(
    self.0,
  )
  super_.get_item_id_at_position(position)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#setOnClickListener(android.view.View.OnClickListener)>
pub fn[T : @AndroidView.IsView_OnClickListener] ExpandableListView::set_on_click_listener(
  self : ExpandableListView,
  l : T,
) -> Unit {
  let super_ : AdapterView[@JniRuntime.JObject] = AdapterView::from_jobject(
    self.0,
  )
  super_.set_on_click_listener(l)
}

///|
/// Override to prevent freezing of any views created by the adapter.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#dispatchSaveInstanceState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] ExpandableListView::dispatch_save_instance_state(
  self : ExpandableListView,
  container : T,
) -> Unit {
  let super_ : AdapterView[@JniRuntime.JObject] = AdapterView::from_jobject(
    self.0,
  )
  super_.dispatch_save_instance_state(container)
}

///|
/// Override to prevent thawing of any views created by the adapter.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#dispatchRestoreInstanceState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] ExpandableListView::dispatch_restore_instance_state(
  self : ExpandableListView,
  container : T,
) -> Unit {
  let super_ : AdapterView[@JniRuntime.JObject] = AdapterView::from_jobject(
    self.0,
  )
  super_.dispatch_restore_instance_state(container)
}

///|
/// It also sets the autofill options in the structure; when overridden, it should set it as well, either explicitly by calling `ViewStructure#setAutofillOptions(CharSequence[])` or implicitly
/// Docs: <https://developer.android.com/reference/android/widget/AdapterView#onProvideAutofillStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] ExpandableListView::on_provide_autofill_structure(
  self : ExpandableListView,
  structure : T,
  flags : Int32,
) -> Unit {
  let super_ : AdapterView[@JniRuntime.JObject] = AdapterView::from_jobject(
    self.0,
  )
  super_.on_provide_autofill_structure(structure, flags)
}

///|
/// Gets the descendant focusability of this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getDescendantFocusability()>
pub fn ExpandableListView::descendant_focusability(
  self : ExpandableListView,
) -> Int32 {
  self.as_view_group().descendant_focusability()
}

///|
/// Set the descendant focusability of this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setDescendantFocusability(int)>
pub fn ExpandableListView::set_descendant_focusability(
  self : ExpandableListView,
  focusability : Int32,
) -> Unit {
  self.as_view_group().set_descendant_focusability(focusability)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#requestChildFocus(android.view.View,%20android.view.View)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] ExpandableListView::request_child_focus(
  self : ExpandableListView,
  child : T0,
  focused : T1,
) -> Unit {
  self.as_view_group().request_child_focus(child, focused)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#focusableViewAvailable(android.view.View)>
pub fn[T : @AndroidView.IsView] ExpandableListView::focusable_view_available(
  self : ExpandableListView,
  v : T,
) -> Unit {
  self.as_view_group().focusable_view_available(v)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#startActionModeForChild(android.view.View,%20android.view.ActionMode.Callback)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsActionMode_Callback] ExpandableListView::start_action_mode_for_child(
  self : ExpandableListView,
  original_view : T0,
  callback : T1,
) -> @AndroidView.ActionMode? {
  self.as_view_group().start_action_mode_for_child(original_view, callback)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#startActionModeForChild(android.view.View,%20android.view.ActionMode.Callback,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsActionMode_Callback] ExpandableListView::start_action_mode_for_child_int(
  self : ExpandableListView,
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
pub fn[T : @AndroidView.IsView] ExpandableListView::focus_search_view_int(
  self : ExpandableListView,
  focused : T,
  direction : Int32,
) -> @AndroidView.View? {
  self.as_view_group().focus_search_view_int(focused, direction)
}

///|
/// Called when a child view has changed whether or not it is tracking transient state.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#childHasTransientStateChanged(android.view.View,%20boolean)>
pub fn[T : @AndroidView.IsView] ExpandableListView::child_has_transient_state_changed(
  self : ExpandableListView,
  child : T,
  child_has_transient_state : Bool,
) -> Unit {
  self
  .as_view_group()
  .child_has_transient_state_changed(child, child_has_transient_state)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#hasTransientState()>
pub fn ExpandableListView::has_transient_state(
  self : ExpandableListView,
) -> Bool {
  self.as_view_group().has_transient_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchUnhandledMove(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] ExpandableListView::dispatch_unhandled_move(
  self : ExpandableListView,
  focused : T,
  direction : Int32,
) -> Bool {
  self.as_view_group().dispatch_unhandled_move(focused, direction)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#clearChildFocus(android.view.View)>
pub fn[T : @AndroidView.IsView] ExpandableListView::clear_child_focus(
  self : ExpandableListView,
  child : T,
) -> Unit {
  self.as_view_group().clear_child_focus(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#clearFocus()>
pub fn ExpandableListView::clear_focus(self : ExpandableListView) -> Unit {
  self.as_view_group().clear_focus()
}

///|
/// Returns the focused child of this view, if any.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getFocusedChild()>
pub fn ExpandableListView::focused_child(
  self : ExpandableListView,
) -> @AndroidView.View? {
  self.as_view_group().focused_child()
}

///|
/// Returns true if this view has or contains focus
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#hasFocus()>
pub fn ExpandableListView::has_focus(self : ExpandableListView) -> Bool {
  self.as_view_group().has_focus()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#findFocus()>
pub fn ExpandableListView::find_focus(
  self : ExpandableListView,
) -> @AndroidView.View? {
  self.as_view_group().find_focus()
}

///|
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;II)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addFocusables(java.util.ArrayList,%20int,%20int)>
pub fn[T : @JavaUtil.IsArrayList] ExpandableListView::add_focusables_int(
  self : ExpandableListView,
  views : T,
  direction : Int32,
  focusable_mode : Int32,
) -> Unit {
  self.as_view_group().add_focusables_int(views, direction, focusable_mode)
}

///|
/// signature: (Ljava/util/Collection<Landroid/view/View;>;I)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addKeyboardNavigationClusters(java.util.Collection,%20int)>
pub fn[T : @JavaUtil.IsCollection] ExpandableListView::add_keyboard_navigation_clusters(
  self : ExpandableListView,
  views : T,
  direction : Int32,
) -> Unit {
  self.as_view_group().add_keyboard_navigation_clusters(views, direction)
}

///|
/// Set whether this ViewGroup should ignore focus requests for itself and its children.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setTouchscreenBlocksFocus(boolean)>
pub fn ExpandableListView::set_touchscreen_blocks_focus(
  self : ExpandableListView,
  touchscreen_blocks_focus : Bool,
) -> Unit {
  self.as_view_group().set_touchscreen_blocks_focus(touchscreen_blocks_focus)
}

///|
/// Check whether this ViewGroup should ignore focus requests for itself and its children.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getTouchscreenBlocksFocus()>
pub fn ExpandableListView::touchscreen_blocks_focus(
  self : ExpandableListView,
) -> Bool {
  self.as_view_group().touchscreen_blocks_focus()
}

///|
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;Ljava/lang/CharSequence;I)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#findViewsWithText(java.util.ArrayList,%20java.lang.CharSequence,%20int)>
pub fn[T0 : @JavaUtil.IsArrayList, T1 : @JavaLang.ToCharSequence] ExpandableListView::find_views_with_text(
  self : ExpandableListView,
  out_views : T0,
  text : T1,
  flags : Int32,
) -> Unit {
  self.as_view_group().find_views_with_text(out_views, text, flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowFocusChanged(boolean)>
pub fn ExpandableListView::dispatch_window_focus_changed(
  self : ExpandableListView,
  has_focus : Bool,
) -> Unit {
  self.as_view_group().dispatch_window_focus_changed(has_focus)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchDisplayHint(int)>
pub fn ExpandableListView::dispatch_display_hint(
  self : ExpandableListView,
  hint : Int32,
) -> Unit {
  self.as_view_group().dispatch_display_hint(hint)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchVisibilityChanged(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] ExpandableListView::dispatch_visibility_changed(
  self : ExpandableListView,
  changed_view : T,
  visibility : Int32,
) -> Unit {
  self.as_view_group().dispatch_visibility_changed(changed_view, visibility)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowVisibilityChanged(int)>
pub fn ExpandableListView::dispatch_window_visibility_changed(
  self : ExpandableListView,
  visibility : Int32,
) -> Unit {
  self.as_view_group().dispatch_window_visibility_changed(visibility)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] ExpandableListView::dispatch_configuration_changed(
  self : ExpandableListView,
  new_config : T,
) -> Unit {
  self.as_view_group().dispatch_configuration_changed(new_config)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#recomputeViewAttributes(android.view.View)>
pub fn[T : @AndroidView.IsView] ExpandableListView::recompute_view_attributes(
  self : ExpandableListView,
  child : T,
) -> Unit {
  self.as_view_group().recompute_view_attributes(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#bringChildToFront(android.view.View)>
pub fn[T : @AndroidView.IsView] ExpandableListView::bring_child_to_front(
  self : ExpandableListView,
  child : T,
) -> Unit {
  self.as_view_group().bring_child_to_front(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchDragEvent(android.view.DragEvent)>
pub fn[T : @AndroidView.IsDragEvent] ExpandableListView::dispatch_drag_event(
  self : ExpandableListView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_drag_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowSystemUiVisiblityChanged(int)>
pub fn ExpandableListView::dispatch_window_system_ui_visiblity_changed(
  self : ExpandableListView,
  visible : Int32,
) -> Unit {
  self.as_view_group().dispatch_window_system_ui_visiblity_changed(visible)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchSystemUiVisibilityChanged(int)>
pub fn ExpandableListView::dispatch_system_ui_visibility_changed(
  self : ExpandableListView,
  visible : Int32,
) -> Unit {
  self.as_view_group().dispatch_system_ui_visibility_changed(visible)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchKeyEventPreIme(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] ExpandableListView::dispatch_key_event_pre_ime(
  self : ExpandableListView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_key_event_pre_ime(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchKeyShortcutEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] ExpandableListView::dispatch_key_shortcut_event(
  self : ExpandableListView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_key_shortcut_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] ExpandableListView::dispatch_trackball_event(
  self : ExpandableListView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_trackball_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchCapturedPointerEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] ExpandableListView::dispatch_captured_pointer_event(
  self : ExpandableListView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_captured_pointer_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchPointerCaptureChanged(boolean)>
pub fn ExpandableListView::dispatch_pointer_capture_changed(
  self : ExpandableListView,
  has_capture : Bool,
) -> Unit {
  self.as_view_group().dispatch_pointer_capture_changed(has_capture)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchHoverEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] ExpandableListView::dispatch_hover_event(
  self : ExpandableListView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_hover_event(event)
}

///|
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addChildrenForAccessibility(java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] ExpandableListView::add_children_for_accessibility(
  self : ExpandableListView,
  out_children : T,
) -> Unit {
  self.as_view_group().add_children_for_accessibility(out_children)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchGenericPointerEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] ExpandableListView::dispatch_generic_pointer_event(
  self : ExpandableListView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_generic_pointer_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchGenericFocusedEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] ExpandableListView::dispatch_generic_focused_event(
  self : ExpandableListView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_generic_focused_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] ExpandableListView::dispatch_touch_event(
  self : ExpandableListView,
  ev : T,
) -> Bool {
  self.as_view_group().dispatch_touch_event(ev)
}

///|
/// Enable or disable the splitting of MotionEvents to multiple children during touch event dispatch.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setMotionEventSplittingEnabled(boolean)>
pub fn ExpandableListView::set_motion_event_splitting_enabled(
  self : ExpandableListView,
  split : Bool,
) -> Unit {
  self.as_view_group().set_motion_event_splitting_enabled(split)
}

///|
/// Returns true if MotionEvents dispatched to this ViewGroup can be split to multiple children.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isMotionEventSplittingEnabled()>
pub fn ExpandableListView::is_motion_event_splitting_enabled(
  self : ExpandableListView,
) -> Bool {
  self.as_view_group().is_motion_event_splitting_enabled()
}

///|
/// Returns true if this ViewGroup should be considered as a single entity for removal when executing an Activity transition.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isTransitionGroup()>
pub fn ExpandableListView::is_transition_group(
  self : ExpandableListView,
) -> Bool {
  self.as_view_group().is_transition_group()
}

///|
/// Changes whether or not this ViewGroup should be treated as a single entity during Activity Transitions.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setTransitionGroup(boolean)>
pub fn ExpandableListView::set_transition_group(
  self : ExpandableListView,
  is_transition_group : Bool,
) -> Unit {
  self.as_view_group().set_transition_group(is_transition_group)
}

///|
/// Looks for a view to give focus to respecting the setting specified by `#getDescendantFocusability()`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#requestFocus(int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ExpandableListView::request_focus_int_rect(
  self : ExpandableListView,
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
pub fn[T : @AndroidGraphics.IsRect] ExpandableListView::on_request_focus_in_descendants(
  self : ExpandableListView,
  direction : Int32,
  previously_focused_rect : T,
) -> Bool {
  self
  .as_view_group()
  .on_request_focus_in_descendants(direction, previously_focused_rect)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#restoreDefaultFocus()>
pub fn ExpandableListView::restore_default_focus(
  self : ExpandableListView,
) -> Bool {
  self.as_view_group().restore_default_focus()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchStartTemporaryDetach()>
pub fn ExpandableListView::dispatch_start_temporary_detach(
  self : ExpandableListView,
) -> Unit {
  self.as_view_group().dispatch_start_temporary_detach()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchFinishTemporaryDetach()>
pub fn ExpandableListView::dispatch_finish_temporary_detach(
  self : ExpandableListView,
) -> Unit {
  self.as_view_group().dispatch_finish_temporary_detach()
}

///|
/// Dispatch creation of `ViewStructure` down the hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchProvideStructure(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] ExpandableListView::dispatch_provide_structure(
  self : ExpandableListView,
  structure : T,
) -> Unit {
  self.as_view_group().dispatch_provide_structure(structure)
}

///|
/// This implementation adds in all child views of the view group, in addition to calling the default `View` implementation.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchProvideAutofillStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] ExpandableListView::dispatch_provide_autofill_structure(
  self : ExpandableListView,
  structure : T,
  flags : Int32,
) -> Unit {
  self.as_view_group().dispatch_provide_autofill_structure(structure, flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#notifySubtreeAccessibilityStateChanged(android.view.View,%20android.view.View,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] ExpandableListView::notify_subtree_accessibility_state_changed(
  self : ExpandableListView,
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
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidOs.IsBundle] ExpandableListView::on_nested_pre_perform_accessibility_action(
  self : ExpandableListView,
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
pub fn[T : @AndroidUtil.IsSparseArray] ExpandableListView::dispatch_freeze_self_only(
  self : ExpandableListView,
  container : T,
) -> Unit {
  self.as_view_group().dispatch_freeze_self_only(container)
}

///|
/// Perform dispatching of a `#restoreHierarchyState(android.util.SparseArray)` to only this view, not to its children.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchThawSelfOnly(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] ExpandableListView::dispatch_thaw_self_only(
  self : ExpandableListView,
  container : T,
) -> Unit {
  self.as_view_group().dispatch_thaw_self_only(container)
}

///|
/// Enables or disables the drawing cache for each child of this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setChildrenDrawingCacheEnabled(boolean)>
pub fn ExpandableListView::set_children_drawing_cache_enabled(
  self : ExpandableListView,
  enabled : Bool,
) -> Unit {
  self.as_view_group().set_children_drawing_cache_enabled(enabled)
}

///|
/// Returns the ViewGroupOverlay for this view group, creating it if it does not yet exist.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getOverlay()>
pub fn ExpandableListView::overlay(
  self : ExpandableListView,
) -> @AndroidView.ViewGroupOverlay? {
  self.as_view_group().overlay()
}

///|
/// Converts drawing order position to container position.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildDrawingOrder(int,%20int)>
pub fn ExpandableListView::get_child_drawing_order(
  self : ExpandableListView,
  child_count : Int32,
  drawing_position : Int32,
) -> Int32 {
  self.as_view_group().get_child_drawing_order(child_count, drawing_position)
}

///|
/// Converts drawing order position to container position.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildDrawingOrder(int)>
pub fn ExpandableListView::get_child_drawing_order_ret_int(
  self : ExpandableListView,
  drawing_position : Int32,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view_group().get_child_drawing_order_ret_int(drawing_position)
}

///|
/// Returns whether this group's children are clipped to their bounds before drawing.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getClipChildren()>
pub fn ExpandableListView::clip_children(self : ExpandableListView) -> Bool {
  self.as_view_group().clip_children()
}

///|
/// By default, children are clipped to their bounds before drawing.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setClipChildren(boolean)>
pub fn ExpandableListView::set_clip_children(
  self : ExpandableListView,
  clip_children : Bool,
) -> Unit {
  self.as_view_group().set_clip_children(clip_children)
}

///|
/// Sets whether this ViewGroup will clip its children to its padding and resize (but not clip) any EdgeEffect to the padded region, if padding is present.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setClipToPadding(boolean)>
pub fn ExpandableListView::set_clip_to_padding(
  self : ExpandableListView,
  clip_to_padding : Bool,
) -> Unit {
  self.as_view_group().set_clip_to_padding(clip_to_padding)
}

///|
/// Returns whether this ViewGroup will clip its children to its padding, and resize (but not clip) any EdgeEffect to the padded region, if padding is present.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getClipToPadding()>
pub fn ExpandableListView::clip_to_padding(self : ExpandableListView) -> Bool {
  self.as_view_group().clip_to_padding()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchSetSelected(boolean)>
pub fn ExpandableListView::dispatch_set_selected(
  self : ExpandableListView,
  selected : Bool,
) -> Unit {
  self.as_view_group().dispatch_set_selected(selected)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchSetActivated(boolean)>
pub fn ExpandableListView::dispatch_set_activated(
  self : ExpandableListView,
  activated : Bool,
) -> Unit {
  self.as_view_group().dispatch_set_activated(activated)
}

///|
/// When this property is set to true, this ViewGroup supports static transformations on children; this causes `#getChildStaticTransformation(View, android.view.animation.Transformation)`
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setStaticTransformationsEnabled(boolean)>
pub fn ExpandableListView::set_static_transformations_enabled(
  self : ExpandableListView,
  enabled : Bool,
) -> Unit {
  self.as_view_group().set_static_transformations_enabled(enabled)
}

///|
/// Adds a child view with this ViewGroup's default layout parameters and the specified width and height.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addView(android.view.View,%20int,%20int)>
pub fn[T : @AndroidView.IsView] ExpandableListView::add_view_int_int(
  self : ExpandableListView,
  child : T,
  width : Int32,
  height : Int32,
) -> Unit {
  self.as_view_group().add_view_int_int(child, width, height)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#updateViewLayout(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] ExpandableListView::update_view_layout(
  self : ExpandableListView,
  view : T0,
  params : T1,
) -> Unit {
  self.as_view_group().update_view_layout(view, params)
}

///|
/// Register a callback to be invoked when a child is added to or removed from this view.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setOnHierarchyChangeListener(android.view.ViewGroup.OnHierarchyChangeListener)>
pub fn[T : @AndroidView.IsViewGroup_OnHierarchyChangeListener] ExpandableListView::set_on_hierarchy_change_listener(
  self : ExpandableListView,
  listener : T,
) -> Unit {
  self.as_view_group().set_on_hierarchy_change_listener(listener)
}

///|
/// Called when a new child is added to this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onViewAdded(android.view.View)>
pub fn[T : @AndroidView.IsView] ExpandableListView::on_view_added(
  self : ExpandableListView,
  child : T,
) -> Unit {
  self.as_view_group().on_view_added(child)
}

///|
/// Called when a child view is removed from this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onViewRemoved(android.view.View)>
pub fn[T : @AndroidView.IsView] ExpandableListView::on_view_removed(
  self : ExpandableListView,
  child : T,
) -> Unit {
  self.as_view_group().on_view_removed(child)
}

///|
/// Adds a view during layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addViewInLayout(android.view.View,%20int,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup_LayoutParams] ExpandableListView::add_view_in_layout(
  self : ExpandableListView,
  child : T0,
  index : Int32,
  params : T2,
) -> Bool {
  self.as_view_group().add_view_in_layout(child, index, params)
}

///|
/// Adds a view during layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addViewInLayout(android.view.View,%20int,%20android.view.ViewGroup.LayoutParams,%20boolean)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup_LayoutParams] ExpandableListView::add_view_in_layout_bool(
  self : ExpandableListView,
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
pub fn[T : @AndroidView.IsView] ExpandableListView::cleanup_layout_state(
  self : ExpandableListView,
  child : T,
) -> Unit {
  self.as_view_group().cleanup_layout_state(child)
}

///|
/// Subclasses should override this method to set layout animation parameters on the supplied child.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#attachLayoutAnimationParameters(android.view.View,%20android.view.ViewGroup.LayoutParams,%20int,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] ExpandableListView::attach_layout_animation_parameters(
  self : ExpandableListView,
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
pub fn[T : @AndroidView.IsView] ExpandableListView::remove_view_in_layout(
  self : ExpandableListView,
  view : T,
) -> Unit {
  self.as_view_group().remove_view_in_layout(view)
}

///|
/// Removes a range of views during layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeViewsInLayout(int,%20int)>
pub fn ExpandableListView::remove_views_in_layout(
  self : ExpandableListView,
  start : Int32,
  count : Int32,
) -> Unit {
  self.as_view_group().remove_views_in_layout(start, count)
}

///|
/// Removes the specified range of views from the group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeViews(int,%20int)>
pub fn ExpandableListView::remove_views(
  self : ExpandableListView,
  start : Int32,
  count : Int32,
) -> Unit {
  self.as_view_group().remove_views(start, count)
}

///|
/// Called by a ViewGroup subclass to remove child views from itself, when it must first know its size on screen before it can calculate how many child views it will render.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeAllViewsInLayout()>
pub fn ExpandableListView::remove_all_views_in_layout(
  self : ExpandableListView,
) -> Unit {
  self.as_view_group().remove_all_views_in_layout()
}

///|
/// Finishes the removal of a detached view.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeDetachedView(android.view.View,%20boolean)>
pub fn[T : @AndroidView.IsView] ExpandableListView::remove_detached_view(
  self : ExpandableListView,
  child : T,
  animate : Bool,
) -> Unit {
  self.as_view_group().remove_detached_view(child, animate)
}

///|
/// Attaches a view to this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#attachViewToParent(android.view.View,%20int,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup_LayoutParams] ExpandableListView::attach_view_to_parent(
  self : ExpandableListView,
  child : T0,
  index : Int32,
  params : T2,
) -> Unit {
  self.as_view_group().attach_view_to_parent(child, index, params)
}

///|
/// Detaches a view from its parent.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#detachViewFromParent(android.view.View)>
pub fn[T : @AndroidView.IsView] ExpandableListView::detach_view_from_parent(
  self : ExpandableListView,
  child : T,
) -> Unit {
  self.as_view_group().detach_view_from_parent(child)
}

///|
/// Detaches a view from its parent.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#detachViewFromParent(int)>
pub fn ExpandableListView::detach_view_from_parent_int(
  self : ExpandableListView,
  index : Int32,
) -> Unit {
  self.as_view_group().detach_view_from_parent_int(index)
}

///|
/// Detaches a range of views from their parents.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#detachViewsFromParent(int,%20int)>
pub fn ExpandableListView::detach_views_from_parent(
  self : ExpandableListView,
  start : Int32,
  count : Int32,
) -> Unit {
  self.as_view_group().detach_views_from_parent(start, count)
}

///|
/// Detaches all views from the parent.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#detachAllViewsFromParent()>
pub fn ExpandableListView::detach_all_views_from_parent(
  self : ExpandableListView,
) -> Unit {
  self.as_view_group().detach_all_views_from_parent()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onDescendantInvalidated(android.view.View,%20android.view.View)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] ExpandableListView::on_descendant_invalidated(
  self : ExpandableListView,
  child : T0,
  target : T1,
) -> Unit {
  self.as_view_group().on_descendant_invalidated(child, target)
}

///|
/// Don't call or override this method.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#invalidateChild(android.view.View,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] ExpandableListView::invalidate_child(
  self : ExpandableListView,
  child : T0,
  dirty : T1,
) -> Unit {
  self.as_view_group().invalidate_child(child, dirty)
}

///|
/// Don't call or override this method.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#invalidateChildInParent(int[],%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ExpandableListView::invalidate_child_in_parent(
  self : ExpandableListView,
  location : @JniRuntime.JIntArray,
  dirty : T,
) -> @AndroidView.ViewParent? {
  self.as_view_group().invalidate_child_in_parent(location, dirty)
}

///|
/// Offset a rectangle that is in a descendant's coordinate space into our coordinate space.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#offsetDescendantRectToMyCoords(android.view.View,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] ExpandableListView::offset_descendant_rect_to_my_coords(
  self : ExpandableListView,
  descendant : T0,
  rect : T1,
) -> Unit {
  self.as_view_group().offset_descendant_rect_to_my_coords(descendant, rect)
}

///|
/// Offset a rectangle that is in our coordinate space into an ancestor's coordinate space.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#offsetRectIntoDescendantCoords(android.view.View,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] ExpandableListView::offset_rect_into_descendant_coords(
  self : ExpandableListView,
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
] ExpandableListView::get_child_visible_rect(
  self : ExpandableListView,
  child : T0,
  r : T1,
  offset : T2,
) -> Bool {
  self.as_view_group().get_child_visible_rect(child, r, offset)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#layout(int,%20int,%20int,%20int)>
pub fn ExpandableListView::layout(
  self : ExpandableListView,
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
pub fn ExpandableListView::start_layout_animation(
  self : ExpandableListView,
) -> Unit {
  self.as_view_group().start_layout_animation()
}

///|
/// Schedules the layout animation to be played after the next layout pass of this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#scheduleLayoutAnimation()>
pub fn ExpandableListView::schedule_layout_animation(
  self : ExpandableListView,
) -> Unit {
  self.as_view_group().schedule_layout_animation()
}

///|
/// Indicates whether the children's drawing cache is used during a layout animation.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isAnimationCacheEnabled()>
pub fn ExpandableListView::is_animation_cache_enabled(
  self : ExpandableListView,
) -> Bool {
  self.as_view_group().is_animation_cache_enabled()
}

///|
/// Enables or disables the children's drawing cache during a layout animation.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setAnimationCacheEnabled(boolean)>
pub fn ExpandableListView::set_animation_cache_enabled(
  self : ExpandableListView,
  enabled : Bool,
) -> Unit {
  self.as_view_group().set_animation_cache_enabled(enabled)
}

///|
/// Indicates whether this ViewGroup will always try to draw its children using their drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isAlwaysDrawnWithCacheEnabled()>
pub fn ExpandableListView::is_always_drawn_with_cache_enabled(
  self : ExpandableListView,
) -> Bool {
  self.as_view_group().is_always_drawn_with_cache_enabled()
}

///|
/// Indicates whether this ViewGroup will always try to draw its children using their drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setAlwaysDrawnWithCacheEnabled(boolean)>
pub fn ExpandableListView::set_always_drawn_with_cache_enabled(
  self : ExpandableListView,
  always : Bool,
) -> Unit {
  self.as_view_group().set_always_drawn_with_cache_enabled(always)
}

///|
/// Indicates whether the ViewGroup is currently drawing its children using their drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isChildrenDrawnWithCacheEnabled()>
pub fn ExpandableListView::is_children_drawn_with_cache_enabled(
  self : ExpandableListView,
) -> Bool {
  self.as_view_group().is_children_drawn_with_cache_enabled()
}

///|
/// Tells the ViewGroup to draw its children using their drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setChildrenDrawnWithCacheEnabled(boolean)>
pub fn ExpandableListView::set_children_drawn_with_cache_enabled(
  self : ExpandableListView,
  enabled : Bool,
) -> Unit {
  self.as_view_group().set_children_drawn_with_cache_enabled(enabled)
}

///|
/// Indicates whether the ViewGroup is drawing its children in the order defined by `#getChildDrawingOrder(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isChildrenDrawingOrderEnabled()>
pub fn ExpandableListView::is_children_drawing_order_enabled(
  self : ExpandableListView,
) -> Bool {
  self.as_view_group().is_children_drawing_order_enabled()
}

///|
/// Tells the ViewGroup whether to draw its children in the order defined by the method `#getChildDrawingOrder(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setChildrenDrawingOrderEnabled(boolean)>
pub fn ExpandableListView::set_children_drawing_order_enabled(
  self : ExpandableListView,
  enabled : Bool,
) -> Unit {
  self.as_view_group().set_children_drawing_order_enabled(enabled)
}

///|
/// Returns an integer indicating what types of drawing caches are kept in memory.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getPersistentDrawingCache()>
pub fn ExpandableListView::persistent_drawing_cache(
  self : ExpandableListView,
) -> Int32 {
  self.as_view_group().persistent_drawing_cache()
}

///|
/// Indicates what types of drawing caches should be kept in memory after they have been created.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setPersistentDrawingCache(int)>
pub fn ExpandableListView::set_persistent_drawing_cache(
  self : ExpandableListView,
  drawing_cache_to_keep : Int32,
) -> Unit {
  self.as_view_group().set_persistent_drawing_cache(drawing_cache_to_keep)
}

///|
/// Returns the basis of alignment during layout operations on this ViewGroup: either `#LAYOUT_MODE_CLIP_BOUNDS` or `#LAYOUT_MODE_OPTICAL_BOUNDS`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getLayoutMode()>
pub fn ExpandableListView::layout_mode(self : ExpandableListView) -> Int32 {
  self.as_view_group().layout_mode()
}

///|
/// Sets the basis of alignment during the layout of this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setLayoutMode(int)>
pub fn ExpandableListView::set_layout_mode(
  self : ExpandableListView,
  layout_mode : Int32,
) -> Unit {
  self.as_view_group().set_layout_mode(layout_mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#debug(int)>
pub fn ExpandableListView::debug(
  self : ExpandableListView,
  depth : Int32,
) -> Unit {
  self.as_view_group().debug(depth)
}

///|
/// Returns the position in the group of the specified child view.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#indexOfChild(android.view.View)>
pub fn[T : @AndroidView.IsView] ExpandableListView::index_of_child(
  self : ExpandableListView,
  child : T,
) -> Int32 {
  self.as_view_group().index_of_child(child)
}

///|
/// Returns the number of children in the group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildCount()>
pub fn ExpandableListView::child_count(self : ExpandableListView) -> Int32 {
  self.as_view_group().child_count()
}

///|
/// Returns the view at the specified position in the group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildAt(int)>
pub fn ExpandableListView::get_child_at(
  self : ExpandableListView,
  index : Int32,
) -> @AndroidView.View? {
  self.as_view_group().get_child_at(index)
}

///|
/// Ask all of the children of this view to measure themselves, taking into account both the MeasureSpec requirements for this view and its padding.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#measureChildren(int,%20int)>
pub fn ExpandableListView::measure_children(
  self : ExpandableListView,
  width_measure_spec : Int32,
  height_measure_spec : Int32,
) -> Unit {
  self.as_view_group().measure_children(width_measure_spec, height_measure_spec)
}

///|
/// Ask one of the children of this view to measure itself, taking into account both the MeasureSpec requirements for this view and its padding.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#measureChild(android.view.View,%20int,%20int)>
pub fn[T : @AndroidView.IsView] ExpandableListView::measure_child(
  self : ExpandableListView,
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
pub fn[T : @AndroidView.IsView] ExpandableListView::measure_child_with_margins(
  self : ExpandableListView,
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
pub fn ExpandableListView::clear_disappearing_children(
  self : ExpandableListView,
) -> Unit {
  self.as_view_group().clear_disappearing_children()
}

///|
/// This method tells the ViewGroup that the given View object, which should have this ViewGroup as its parent, should be kept around (re-displayed when the ViewGroup draws its children)
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#startViewTransition(android.view.View)>
pub fn[T : @AndroidView.IsView] ExpandableListView::start_view_transition(
  self : ExpandableListView,
  view : T,
) -> Unit {
  self.as_view_group().start_view_transition(view)
}

///|
/// This method should always be called following an earlier call to `#startViewTransition(View)`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#endViewTransition(android.view.View)>
pub fn[T : @AndroidView.IsView] ExpandableListView::end_view_transition(
  self : ExpandableListView,
  view : T,
) -> Unit {
  self.as_view_group().end_view_transition(view)
}

///|
/// Tells this ViewGroup to suppress all layout() calls until layout suppression is disabled with a later call to suppressLayout(false).
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#suppressLayout(boolean)>
pub fn ExpandableListView::suppress_layout(
  self : ExpandableListView,
  suppress : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view_group().suppress_layout(suppress)
}

///|
/// Returns whether layout calls on this container are currently being suppressed, due to an earlier call to `#suppressLayout(boolean)`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isLayoutSuppressed()>
pub fn ExpandableListView::is_layout_suppressed(
  self : ExpandableListView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view_group().is_layout_suppressed()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#gatherTransparentRegion(android.graphics.Region)>
pub fn[T : @AndroidGraphics.IsRegion] ExpandableListView::gather_transparent_region(
  self : ExpandableListView,
  region : T,
) -> Bool {
  self.as_view_group().gather_transparent_region(region)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#requestTransparentRegion(android.view.View)>
pub fn[T : @AndroidView.IsView] ExpandableListView::request_transparent_region(
  self : ExpandableListView,
  child : T,
) -> Unit {
  self.as_view_group().request_transparent_region(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchApplyWindowInsets(android.view.WindowInsets)>
pub fn[T : @AndroidView.IsWindowInsets] ExpandableListView::dispatch_apply_window_insets(
  self : ExpandableListView,
  insets : T,
) -> @AndroidView.WindowInsets? {
  self.as_view_group().dispatch_apply_window_insets(insets)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setWindowInsetsAnimationCallback(android.view.WindowInsetsAnimation.Callback)>
pub fn[T : @AndroidView.IsWindowInsetsAnimation_Callback] ExpandableListView::set_window_insets_animation_callback(
  self : ExpandableListView,
  callback : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view_group().set_window_insets_animation_callback(callback)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowInsetsAnimationPrepare(android.view.WindowInsetsAnimation)>
pub fn[T : @AndroidView.IsWindowInsetsAnimation] ExpandableListView::dispatch_window_insets_animation_prepare(
  self : ExpandableListView,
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
] ExpandableListView::dispatch_window_insets_animation_start(
  self : ExpandableListView,
  animation : T0,
  bounds : T1,
) -> @AndroidView.WindowInsetsAnimation_Bounds raise @JniRuntime.JniError {
  self.as_view_group().dispatch_window_insets_animation_start(animation, bounds)
}

///|
/// signature: (Landroid/view/WindowInsets;Ljava/util/List<Landroid/view/WindowInsetsAnimation;>;)Landroid/view/WindowInsets;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowInsetsAnimationProgress(android.view.WindowInsets,%20java.util.List)>
pub fn[T0 : @AndroidView.IsWindowInsets, T1 : @JavaUtil.IsList] ExpandableListView::dispatch_window_insets_animation_progress(
  self : ExpandableListView,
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
pub fn[T : @AndroidView.IsWindowInsetsAnimation] ExpandableListView::dispatch_window_insets_animation_end(
  self : ExpandableListView,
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
] ExpandableListView::dispatch_scroll_capture_search(
  self : ExpandableListView,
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
pub fn ExpandableListView::on_create_drawable_state(
  self : ExpandableListView,
  extra_space : Int32,
) -> @JniRuntime.JIntArray? {
  self.as_view_group().on_create_drawable_state(extra_space)
}

///|
/// Sets whether this ViewGroup's drawable states also include its children's drawable states.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setAddStatesFromChildren(boolean)>
pub fn ExpandableListView::set_add_states_from_children(
  self : ExpandableListView,
  adds_states : Bool,
) -> Unit {
  self.as_view_group().set_add_states_from_children(adds_states)
}

///|
/// Returns whether this ViewGroup's drawable states also include its children's drawable states.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addStatesFromChildren()>
pub fn ExpandableListView::add_states_from_children(
  self : ExpandableListView,
) -> Bool {
  self.as_view_group().add_states_from_children()
}

///|
/// If `#addStatesFromChildren` is true, refreshes this group's drawable state (to include the states from its children).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#childDrawableStateChanged(android.view.View)>
pub fn[T : @AndroidView.IsView] ExpandableListView::child_drawable_state_changed(
  self : ExpandableListView,
  child : T,
) -> Unit {
  self.as_view_group().child_drawable_state_changed(child)
}

///|
/// Return true if the pressed state should be delayed for children or descendants of this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#shouldDelayChildPressedState()>
pub fn ExpandableListView::should_delay_child_pressed_state(
  self : ExpandableListView,
) -> Bool {
  self.as_view_group().should_delay_child_pressed_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onStopNestedScroll(android.view.View)>
pub fn[T : @AndroidView.IsView] ExpandableListView::on_stop_nested_scroll(
  self : ExpandableListView,
  child : T,
) -> Unit {
  self.as_view_group().on_stop_nested_scroll(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onNestedPreScroll(android.view.View,%20int,%20int,%20int[])>
pub fn[T : @AndroidView.IsView] ExpandableListView::on_nested_pre_scroll(
  self : ExpandableListView,
  target : T,
  dx : Int32,
  dy : Int32,
  consumed : @JniRuntime.JIntArray,
) -> Unit {
  self.as_view_group().on_nested_pre_scroll(target, dx, dy, consumed)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onNestedPreFling(android.view.View,%20float,%20float)>
pub fn[T : @AndroidView.IsView] ExpandableListView::on_nested_pre_fling(
  self : ExpandableListView,
  target : T,
  velocity_x : Float,
  velocity_y : Float,
) -> Bool {
  self.as_view_group().on_nested_pre_fling(target, velocity_x, velocity_y)
}

///|
/// Return the current axes of nested scrolling for this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getNestedScrollAxes()>
pub fn ExpandableListView::nested_scroll_axes(
  self : ExpandableListView,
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
] ExpandableListView::dispatch_create_view_translation_request(
  self : ExpandableListView,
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
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] ExpandableListView::find_on_back_invoked_dispatcher_for_child(
  self : ExpandableListView,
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
pub fn ExpandableListView::is_layout_requested(
  self : ExpandableListView,
) -> Bool {
  self.as_view_parent().is_layout_requested()
}

///|
/// Returns the parent if it exists, or null.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getParent()>
pub fn ExpandableListView::parent(
  self : ExpandableListView,
) -> @AndroidView.ViewParent? {
  self.as_view_parent().parent()
}

///|
/// Find the nearest keyboard navigation cluster in the specified direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#keyboardNavigationClusterSearch(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] ExpandableListView::keyboard_navigation_cluster_search(
  self : ExpandableListView,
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
pub fn[T : @AndroidView.IsContextMenu] ExpandableListView::create_context_menu(
  self : ExpandableListView,
  menu : T,
) -> Unit {
  self.as_view_parent().create_context_menu(menu)
}

///|
/// Ask that a new dispatch of `View#fitSystemWindows(Rect)` View.fitSystemWindows(Rect)} be performed.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#requestFitSystemWindows()>
pub fn ExpandableListView::request_fit_system_windows(
  self : ExpandableListView,
) -> Unit {
  self.as_view_parent().request_fit_system_windows()
}

///|
/// Gets the parent of a given View for accessibility.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getParentForAccessibility()>
pub fn ExpandableListView::parent_for_accessibility(
  self : ExpandableListView,
) -> @AndroidView.ViewParent? {
  self.as_view_parent().parent_for_accessibility()
}

///|
/// Tells if this view parent can resolve the layout direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#canResolveLayoutDirection()>
pub fn ExpandableListView::can_resolve_layout_direction(
  self : ExpandableListView,
) -> Bool {
  self.as_view_parent().can_resolve_layout_direction()
}

///|
/// Tells if this view parent layout direction is resolved.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#isLayoutDirectionResolved()>
pub fn ExpandableListView::is_layout_direction_resolved(
  self : ExpandableListView,
) -> Bool {
  self.as_view_parent().is_layout_direction_resolved()
}

///|
/// Return this view parent layout direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getLayoutDirection()>
pub fn ExpandableListView::layout_direction(self : ExpandableListView) -> Int32 {
  self.as_view_parent().layout_direction()
}

///|
/// Tells if this view parent can resolve the text direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#canResolveTextDirection()>
pub fn ExpandableListView::can_resolve_text_direction(
  self : ExpandableListView,
) -> Bool {
  self.as_view_parent().can_resolve_text_direction()
}

///|
/// Tells if this view parent text direction is resolved.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#isTextDirectionResolved()>
pub fn ExpandableListView::is_text_direction_resolved(
  self : ExpandableListView,
) -> Bool {
  self.as_view_parent().is_text_direction_resolved()
}

///|
/// Return this view parent text direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getTextDirection()>
pub fn ExpandableListView::text_direction(self : ExpandableListView) -> Int32 {
  self.as_view_parent().text_direction()
}

///|
/// Tells if this view parent can resolve the text alignment.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#canResolveTextAlignment()>
pub fn ExpandableListView::can_resolve_text_alignment(
  self : ExpandableListView,
) -> Bool {
  self.as_view_parent().can_resolve_text_alignment()
}

///|
/// Tells if this view parent text alignment is resolved.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#isTextAlignmentResolved()>
pub fn ExpandableListView::is_text_alignment_resolved(
  self : ExpandableListView,
) -> Bool {
  self.as_view_parent().is_text_alignment_resolved()
}

///|
/// Return this view parent text alignment.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getTextAlignment()>
pub fn ExpandableListView::text_alignment(self : ExpandableListView) -> Int32 {
  self.as_view_parent().text_alignment()
}

///|
/// Returns the ordered list of resource ID that are considered when resolving attribute values for this `View`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAttributeResolutionStack(int)>
pub fn ExpandableListView::get_attribute_resolution_stack(
  self : ExpandableListView,
  attribute : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self.as_view().get_attribute_resolution_stack(attribute)
}

///|
/// Returns the mapping of attribute resource ID to source resource ID where the attribute value was set.
/// signature: ()Ljava/util/Map<Ljava/lang/Integer;Ljava/lang/Integer;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAttributeSourceResourceMap()>
pub fn ExpandableListView::attribute_source_resource_map(
  self : ExpandableListView,
) -> @JavaUtil.Map[@JavaLang.Integer, @JavaLang.Integer] raise @JniRuntime.JniError {
  self.as_view().attribute_source_resource_map()
}

///|
/// Returns the resource ID for the style specified using `style="..."` in the `AttributeSet`'s backing XML element or `Resources#ID_NULL` otherwise if not specified or otherwise not applicable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getExplicitStyle()>
pub fn ExpandableListView::explicit_style(
  self : ExpandableListView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().explicit_style()
}

///|
/// Returns `true` when the View is attached and the system developer setting to show the layout bounds is enabled or `false` otherwise.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isShowingLayoutBounds()>
pub fn ExpandableListView::is_showing_layout_bounds(
  self : ExpandableListView,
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
] ExpandableListView::save_attribute_data_for_styleable(
  self : ExpandableListView,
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
pub fn ExpandableListView::to_string_(self : ExpandableListView) -> String? {
  self.as_view().to_string_()
}

///|
/// Returns the size of the vertical faded edges used to indicate that more content in this view is visible.
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalFadingEdgeLength()>
pub fn ExpandableListView::vertical_fading_edge_length(
  self : ExpandableListView,
) -> Int32 {
  self.as_view().vertical_fading_edge_length()
}

///|
/// Set the size of the faded edge used to indicate that more content in this view is available.
/// Docs: <https://developer.android.com/reference/android/view/View#setFadingEdgeLength(int)>
pub fn ExpandableListView::set_fading_edge_length(
  self : ExpandableListView,
  length : Int32,
) -> Unit {
  self.as_view().set_fading_edge_length(length)
}

///|
/// Clears the request and callback previously set through `View#setPendingCredentialRequest`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#clearPendingCredentialRequest()>
pub fn ExpandableListView::clear_pending_credential_request(
  self : ExpandableListView,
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
] ExpandableListView::set_pending_credential_request(
  self : ExpandableListView,
  request : T0,
  callback : T1,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_pending_credential_request(request, callback)
}

///|
/// Returns the size of the horizontal faded edges used to indicate that more content in this view is visible.
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalFadingEdgeLength()>
pub fn ExpandableListView::horizontal_fading_edge_length(
  self : ExpandableListView,
) -> Int32 {
  self.as_view().horizontal_fading_edge_length()
}

///|
/// Returns the height of the horizontal scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarHeight()>
pub fn ExpandableListView::horizontal_scrollbar_height(
  self : ExpandableListView,
) -> Int32 {
  self.as_view().horizontal_scrollbar_height()
}

///|
/// Defines the vertical scrollbar thumb drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarThumbDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ExpandableListView::set_vertical_scrollbar_thumb_drawable(
  self : ExpandableListView,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_vertical_scrollbar_thumb_drawable(drawable)
}

///|
/// Defines the vertical scrollbar track drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarTrackDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ExpandableListView::set_vertical_scrollbar_track_drawable(
  self : ExpandableListView,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_vertical_scrollbar_track_drawable(drawable)
}

///|
/// Defines the horizontal thumb drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollbarThumbDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ExpandableListView::set_horizontal_scrollbar_thumb_drawable(
  self : ExpandableListView,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_horizontal_scrollbar_thumb_drawable(drawable)
}

///|
/// Defines the horizontal track drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollbarTrackDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ExpandableListView::set_horizontal_scrollbar_track_drawable(
  self : ExpandableListView,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_horizontal_scrollbar_track_drawable(drawable)
}

///|
/// Returns the currently configured Drawable for the thumb of the vertical scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarThumbDrawable()>
pub fn ExpandableListView::vertical_scrollbar_thumb_drawable(
  self : ExpandableListView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().vertical_scrollbar_thumb_drawable()
}

///|
/// Returns the currently configured Drawable for the track of the vertical scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarTrackDrawable()>
pub fn ExpandableListView::vertical_scrollbar_track_drawable(
  self : ExpandableListView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().vertical_scrollbar_track_drawable()
}

///|
/// Returns the currently configured Drawable for the thumb of the horizontal scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarThumbDrawable()>
pub fn ExpandableListView::horizontal_scrollbar_thumb_drawable(
  self : ExpandableListView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().horizontal_scrollbar_thumb_drawable()
}

///|
/// Returns the currently configured Drawable for the track of the horizontal scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarTrackDrawable()>
pub fn ExpandableListView::horizontal_scrollbar_track_drawable(
  self : ExpandableListView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().horizontal_scrollbar_track_drawable()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarPosition()>
pub fn ExpandableListView::vertical_scrollbar_position(
  self : ExpandableListView,
) -> Int32 {
  self.as_view().vertical_scrollbar_position()
}

///|
/// Sets the state of the scroll indicators specified by the mask.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollIndicators(int,%20int)>
pub fn ExpandableListView::set_scroll_indicators_int(
  self : ExpandableListView,
  indicators : Int32,
  mask : Int32,
) -> Unit {
  self.as_view().set_scroll_indicators_int(indicators, mask)
}

///|
/// Returns a bitmask representing the enabled scroll indicators.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollIndicators()>
pub fn ExpandableListView::scroll_indicators(
  self : ExpandableListView,
) -> Int32 {
  self.as_view().scroll_indicators()
}

///|
/// Register a callback to be invoked when the scroll X or Y positions of this view change.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnScrollChangeListener(android.view.View.OnScrollChangeListener)>
pub fn[T : @AndroidView.IsView_OnScrollChangeListener] ExpandableListView::set_on_scroll_change_listener(
  self : ExpandableListView,
  l : T,
) -> Unit {
  self.as_view().set_on_scroll_change_listener(l)
}

///|
/// Register a callback to be invoked when focus of this view changed.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnFocusChangeListener(android.view.View.OnFocusChangeListener)>
pub fn[T : @AndroidView.IsView_OnFocusChangeListener] ExpandableListView::set_on_focus_change_listener(
  self : ExpandableListView,
  l : T,
) -> Unit {
  self.as_view().set_on_focus_change_listener(l)
}

///|
/// Add a listener that will be called when the bounds of the view change due to layout processing.
/// Docs: <https://developer.android.com/reference/android/view/View#addOnLayoutChangeListener(android.view.View.OnLayoutChangeListener)>
pub fn[T : @AndroidView.IsView_OnLayoutChangeListener] ExpandableListView::add_on_layout_change_listener(
  self : ExpandableListView,
  listener : T,
) -> Unit {
  self.as_view().add_on_layout_change_listener(listener)
}

///|
/// Remove a listener for layout changes.
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnLayoutChangeListener(android.view.View.OnLayoutChangeListener)>
pub fn[T : @AndroidView.IsView_OnLayoutChangeListener] ExpandableListView::remove_on_layout_change_listener(
  self : ExpandableListView,
  listener : T,
) -> Unit {
  self.as_view().remove_on_layout_change_listener(listener)
}

///|
/// Add a listener for attach state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#addOnAttachStateChangeListener(android.view.View.OnAttachStateChangeListener)>
pub fn[T : @AndroidView.IsView_OnAttachStateChangeListener] ExpandableListView::add_on_attach_state_change_listener(
  self : ExpandableListView,
  listener : T,
) -> Unit {
  self.as_view().add_on_attach_state_change_listener(listener)
}

///|
/// Remove a listener for attach state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnAttachStateChangeListener(android.view.View.OnAttachStateChangeListener)>
pub fn[T : @AndroidView.IsView_OnAttachStateChangeListener] ExpandableListView::remove_on_attach_state_change_listener(
  self : ExpandableListView,
  listener : T,
) -> Unit {
  self.as_view().remove_on_attach_state_change_listener(listener)
}

///|
/// Returns the focus-change callback registered for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getOnFocusChangeListener()>
pub fn ExpandableListView::on_focus_change_listener(
  self : ExpandableListView,
) -> @AndroidView.View_OnFocusChangeListener? {
  self.as_view().on_focus_change_listener()
}

///|
/// Return whether this view has an attached OnClickListener.
/// Docs: <https://developer.android.com/reference/android/view/View#hasOnClickListeners()>
pub fn ExpandableListView::has_on_click_listeners(
  self : ExpandableListView,
) -> Bool {
  self.as_view().has_on_click_listeners()
}

///|
/// Register a callback to be invoked when this view is clicked and held.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnLongClickListener(android.view.View.OnLongClickListener)>
pub fn[T : @AndroidView.IsView_OnLongClickListener] ExpandableListView::set_on_long_click_listener(
  self : ExpandableListView,
  l : T?,
) -> Unit {
  self.as_view().set_on_long_click_listener(l)
}

///|
/// Return whether this view has an attached OnLongClickListener.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#hasOnLongClickListeners()>
pub fn ExpandableListView::has_on_long_click_listeners(
  self : ExpandableListView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().has_on_long_click_listeners()
}

///|
/// Register a callback to be invoked when this view is context clicked.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnContextClickListener(android.view.View.OnContextClickListener)>
pub fn[T : @AndroidView.IsView_OnContextClickListener] ExpandableListView::set_on_context_click_listener(
  self : ExpandableListView,
  l : T?,
) -> Unit {
  self.as_view().set_on_context_click_listener(l)
}

///|
/// Register a callback to be invoked when the context menu for this view is being built.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnCreateContextMenuListener(android.view.View.OnCreateContextMenuListener)>
pub fn[T : @AndroidView.IsView_OnCreateContextMenuListener] ExpandableListView::set_on_create_context_menu_listener(
  self : ExpandableListView,
  l : T,
) -> Unit {
  self.as_view().set_on_create_context_menu_listener(l)
}

///|
/// Call this view's OnClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performClick()>
pub fn ExpandableListView::perform_click(self : ExpandableListView) -> Bool {
  self.as_view().perform_click()
}

///|
/// Directly call any attached OnClickListener.
/// Docs: <https://developer.android.com/reference/android/view/View#callOnClick()>
pub fn ExpandableListView::call_on_click(self : ExpandableListView) -> Bool {
  self.as_view().call_on_click()
}

///|
/// Calls this view's OnLongClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performLongClick()>
pub fn ExpandableListView::perform_long_click(
  self : ExpandableListView,
) -> Bool {
  self.as_view().perform_long_click()
}

///|
/// Calls this view's OnLongClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performLongClick(float,%20float)>
pub fn ExpandableListView::perform_long_click_float_float(
  self : ExpandableListView,
  x : Float,
  y : Float,
) -> Bool {
  self.as_view().perform_long_click_float_float(x, y)
}

///|
/// Call this view's OnContextClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performContextClick(float,%20float)>
pub fn ExpandableListView::perform_context_click_float_float(
  self : ExpandableListView,
  x : Float,
  y : Float,
) -> Bool {
  self.as_view().perform_context_click_float_float(x, y)
}

///|
/// Call this view's OnContextClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performContextClick()>
pub fn ExpandableListView::perform_context_click(
  self : ExpandableListView,
) -> Bool {
  self.as_view().perform_context_click()
}

///|
/// Start an action mode with the default type `ActionMode#TYPE_PRIMARY`.
/// Docs: <https://developer.android.com/reference/android/view/View#startActionMode(android.view.ActionMode.Callback)>
pub fn[T : @AndroidView.IsActionMode_Callback] ExpandableListView::start_action_mode(
  self : ExpandableListView,
  callback : T,
) -> @AndroidView.ActionMode? {
  self.as_view().start_action_mode(callback)
}

///|
/// Start an action mode with the given type.
/// Docs: <https://developer.android.com/reference/android/view/View#startActionMode(android.view.ActionMode.Callback,%20int)>
pub fn[T : @AndroidView.IsActionMode_Callback] ExpandableListView::start_action_mode_int(
  self : ExpandableListView,
  callback : T,
  type_ : Int32,
) -> @AndroidView.ActionMode? {
  self.as_view().start_action_mode_int(callback, type_)
}

///|
/// Register a callback to be invoked when a hardware key is pressed in this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnKeyListener(android.view.View.OnKeyListener)>
pub fn[T : @AndroidView.IsView_OnKeyListener] ExpandableListView::set_on_key_listener(
  self : ExpandableListView,
  l : T,
) -> Unit {
  self.as_view().set_on_key_listener(l)
}

///|
/// Register a callback to be invoked when a touch event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnTouchListener(android.view.View.OnTouchListener)>
pub fn[T : @AndroidView.IsView_OnTouchListener] ExpandableListView::set_on_touch_listener(
  self : ExpandableListView,
  l : T,
) -> Unit {
  self.as_view().set_on_touch_listener(l)
}

///|
/// Register a callback to be invoked when a generic motion event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnGenericMotionListener(android.view.View.OnGenericMotionListener)>
pub fn[T : @AndroidView.IsView_OnGenericMotionListener] ExpandableListView::set_on_generic_motion_listener(
  self : ExpandableListView,
  l : T,
) -> Unit {
  self.as_view().set_on_generic_motion_listener(l)
}

///|
/// Register a callback to be invoked when a hover event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnHoverListener(android.view.View.OnHoverListener)>
pub fn[T : @AndroidView.IsView_OnHoverListener] ExpandableListView::set_on_hover_listener(
  self : ExpandableListView,
  l : T,
) -> Unit {
  self.as_view().set_on_hover_listener(l)
}

///|
/// Register a drag event listener callback object for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnDragListener(android.view.View.OnDragListener)>
pub fn[T : @AndroidView.IsView_OnDragListener] ExpandableListView::set_on_drag_listener(
  self : ExpandableListView,
  l : T,
) -> Unit {
  self.as_view().set_on_drag_listener(l)
}

///|
/// Sets this view's preference for reveal behavior when it gains focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setRevealOnFocusHint(boolean)>
pub fn ExpandableListView::set_reveal_on_focus_hint(
  self : ExpandableListView,
  reveal_on_focus : Bool,
) -> Unit {
  self.as_view().set_reveal_on_focus_hint(reveal_on_focus)
}

///|
/// Returns this view's preference for reveal behavior when it gains focus.
/// Docs: <https://developer.android.com/reference/android/view/View#getRevealOnFocusHint()>
pub fn ExpandableListView::reveal_on_focus_hint(
  self : ExpandableListView,
) -> Bool {
  self.as_view().reveal_on_focus_hint()
}

///|
/// Request that a rectangle of this view be visible on the screen, scrolling if necessary just enough.
/// Docs: <https://developer.android.com/reference/android/view/View#requestRectangleOnScreen(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ExpandableListView::request_rectangle_on_screen(
  self : ExpandableListView,
  rectangle : T,
) -> Bool {
  self.as_view().request_rectangle_on_screen(rectangle)
}

///|
/// Request that a rectangle of this view be visible on the screen, scrolling if necessary just enough.
/// Docs: <https://developer.android.com/reference/android/view/View#requestRectangleOnScreen(android.graphics.Rect,%20boolean)>
pub fn[T : @AndroidGraphics.IsRect] ExpandableListView::request_rectangle_on_screen_bool(
  self : ExpandableListView,
  rectangle : T,
  immediate : Bool,
) -> Bool {
  self.as_view().request_rectangle_on_screen_bool(rectangle, immediate)
}

///|
/// Returns true if this view is focusable or if it contains a reachable View for which `#hasFocusable()` returns `true`.
/// Docs: <https://developer.android.com/reference/android/view/View#hasFocusable()>
pub fn ExpandableListView::has_focusable(self : ExpandableListView) -> Bool {
  self.as_view().has_focusable()
}

///|
/// Returns true if this view is focusable or if it contains a reachable View for which `#hasExplicitFocusable()` returns `true`.
/// Docs: <https://developer.android.com/reference/android/view/View#hasExplicitFocusable()>
pub fn ExpandableListView::has_explicit_focusable(
  self : ExpandableListView,
) -> Bool {
  self.as_view().has_explicit_focusable()
}

///|
/// Visually distinct portion of a window with window-like semantics are considered panes for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityPaneTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] ExpandableListView::set_accessibility_pane_title(
  self : ExpandableListView,
  accessibility_pane_title : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_pane_title(accessibility_pane_title)
}

///|
/// Get the title of the pane for purposes of accessibility.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityPaneTitle()>
pub fn ExpandableListView::accessibility_pane_title(
  self : ExpandableListView,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  self.as_view().accessibility_pane_title()
}

///|
/// Sends an accessibility event of the given type.
/// Docs: <https://developer.android.com/reference/android/view/View#sendAccessibilityEvent(int)>
pub fn ExpandableListView::send_accessibility_event(
  self : ExpandableListView,
  event_type : Int32,
) -> Unit {
  self.as_view().send_accessibility_event(event_type)
}

///|
/// Convenience method for sending a `AccessibilityEvent#TYPE_ANNOUNCEMENT` `AccessibilityEvent` to suggest that an accessibility service announce the specified text to its users.
/// Docs: <https://developer.android.com/reference/android/view/View#announceForAccessibility(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] ExpandableListView::announce_for_accessibility(
  self : ExpandableListView,
  text : T,
) -> Unit {
  self.as_view().announce_for_accessibility(text)
}

///|
/// Called when assist structure is being retrieved from a view as part of `android.app.Activity#onProvideAssistData Activity.onProvideAssistData`.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideStructure(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] ExpandableListView::on_provide_structure(
  self : ExpandableListView,
  structure : T,
) -> Unit {
  self.as_view().on_provide_structure(structure)
}

///|
/// Called when assist structure is being retrieved from a view as part of `android.app.Activity#onProvideAssistData Activity.onProvideAssistData` to generate additional virtual structure
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideVirtualStructure(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] ExpandableListView::on_provide_virtual_structure(
  self : ExpandableListView,
  structure : T,
) -> Unit {
  self.as_view().on_provide_virtual_structure(structure)
}

///|
/// Populates a `ViewStructure` containing virtual children to fullfil an autofill request.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideAutofillVirtualStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] ExpandableListView::on_provide_autofill_virtual_structure(
  self : ExpandableListView,
  structure : T,
  flags : Int32,
) -> Unit {
  self.as_view().on_provide_autofill_virtual_structure(structure, flags)
}

///|
/// Sets the listener to be `#performReceiveContent used` to handle insertion of content into this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOnReceiveContentListener(java.lang.String[],%20android.view.OnReceiveContentListener)>
pub fn[T : @AndroidView.IsOnReceiveContentListener] ExpandableListView::set_on_receive_content_listener(
  self : ExpandableListView,
  mime_types : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  listener : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_on_receive_content_listener(mime_types, listener)
}

///|
/// Receives the given content.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#performReceiveContent(android.view.ContentInfo)>
pub fn[T : @AndroidView.IsContentInfo] ExpandableListView::perform_receive_content(
  self : ExpandableListView,
  payload : T,
) -> @AndroidView.ContentInfo? raise @JniRuntime.JniError {
  self.as_view().perform_receive_content(payload)
}

///|
/// Implements the default behavior for receiving content for this type of view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onReceiveContent(android.view.ContentInfo)>
pub fn[T : @AndroidView.IsContentInfo] ExpandableListView::on_receive_content(
  self : ExpandableListView,
  payload : T,
) -> @AndroidView.ContentInfo? raise @JniRuntime.JniError {
  self.as_view().on_receive_content(payload)
}

///|
/// Returns the MIME types accepted by `#performReceiveContent` for this view, as configured via `#setOnReceiveContentListener`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getReceiveContentMimeTypes()>
pub fn ExpandableListView::receive_content_mime_types(
  self : ExpandableListView,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? raise @JniRuntime.JniError {
  self.as_view().receive_content_mime_types()
}

///|
/// Automatically fills the content of this view with the `value`.
/// Docs: <https://developer.android.com/reference/android/view/View#autofill(android.view.autofill.AutofillValue)>
pub fn[T : @AndroidViewAutofill.IsAutofillValue] ExpandableListView::autofill_autofill_value(
  self : ExpandableListView,
  value : T,
) -> Unit {
  self.as_view().autofill_autofill_value(value)
}

///|
/// Automatically fills the content of the virtual children within this view.
/// signature: (Landroid/util/SparseArray<Landroid/view/autofill/AutofillValue;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#autofill(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] ExpandableListView::autofill(
  self : ExpandableListView,
  values : T,
) -> Unit {
  self.as_view().autofill(values)
}

///|
/// Gets the unique, logical identifier of this view in the activity, for autofill purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillId()>
pub fn ExpandableListView::autofill_id(
  self : ExpandableListView,
) -> @AndroidViewAutofill.AutofillId? {
  self.as_view().autofill_id()
}

///|
/// Returns the `GetCredentialRequest` associated with the view.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPendingCredentialRequest()>
pub fn ExpandableListView::pending_credential_request(
  self : ExpandableListView,
) -> @AndroidCredentials.GetCredentialRequest? raise @JniRuntime.JniError {
  self.as_view().pending_credential_request()
}

///|
/// Returns the callback that has previously been set up on this view through the `#setPendingCredentialRequest` API.
/// signature: ()Landroid/os/OutcomeReceiver<Landroid/credentials/GetCredentialResponse;Landroid/credentials/GetCredentialException;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPendingCredentialCallback()>
pub fn ExpandableListView::pending_credential_callback(
  self : ExpandableListView,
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
pub fn[T : @AndroidViewAutofill.IsAutofillId] ExpandableListView::set_autofill_id(
  self : ExpandableListView,
  id : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_autofill_id(id)
}

///|
/// Describes the autofill type of this view, so an `android.service.autofill.AutofillService` can create the proper `AutofillValue` when autofilling the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillType()>
pub fn ExpandableListView::autofill_type(self : ExpandableListView) -> Int32 {
  self.as_view().autofill_type()
}

///|
/// Gets the hints that help an `android.service.autofill.AutofillService` determine how to autofill the view with the user's data.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillHints()>
pub fn ExpandableListView::autofill_hints(
  self : ExpandableListView,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_view().autofill_hints()
}

///|
/// Gets the `View`'s current autofill value.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillValue()>
pub fn ExpandableListView::autofill_value(
  self : ExpandableListView,
) -> @AndroidViewAutofill.AutofillValue? {
  self.as_view().autofill_value()
}

///|
/// Gets the mode for determining whether this view is important for autofill.
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForAutofill()>
pub fn ExpandableListView::important_for_autofill(
  self : ExpandableListView,
) -> Int32 {
  self.as_view().important_for_autofill()
}

///|
/// Sets the mode for determining whether this view is considered important for autofill.
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForAutofill(int)>
pub fn ExpandableListView::set_important_for_autofill(
  self : ExpandableListView,
  mode : Int32,
) -> Unit {
  self.as_view().set_important_for_autofill(mode)
}

///|
/// Hints the Android System whether the `android.app.assist.AssistStructure.ViewNode` associated with this view is considered important for autofill purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForAutofill()>
pub fn ExpandableListView::is_important_for_autofill(
  self : ExpandableListView,
) -> Bool {
  self.as_view().is_important_for_autofill()
}

///|
/// Sets content sensitivity mode to determine whether this view displays sensitive content (e.g.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setContentSensitivity(int)>
pub fn ExpandableListView::set_content_sensitivity(
  self : ExpandableListView,
  mode : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_content_sensitivity(mode)
}

///|
/// Gets content sensitivity mode to determine whether this view displays sensitive content.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getContentSensitivity()>
pub fn ExpandableListView::content_sensitivity(
  self : ExpandableListView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().content_sensitivity()
}

///|
/// Returns whether this view displays sensitive content, based on the value explicitly set by `#setContentSensitivity(int)`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isContentSensitive()>
pub fn ExpandableListView::is_content_sensitive(
  self : ExpandableListView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_content_sensitive()
}

///|
/// Gets the mode for determining whether this view is important for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForContentCapture()>
pub fn ExpandableListView::important_for_content_capture(
  self : ExpandableListView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().important_for_content_capture()
}

///|
/// Sets the mode for determining whether this view is considered important for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForContentCapture(int)>
pub fn ExpandableListView::set_important_for_content_capture(
  self : ExpandableListView,
  mode : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_important_for_content_capture(mode)
}

///|
/// Hints the Android System whether this view is considered important for content capture, based on the value explicitly set by `#setImportantForContentCapture(int)` and heuristics when
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForContentCapture()>
pub fn ExpandableListView::is_important_for_content_capture(
  self : ExpandableListView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_important_for_content_capture()
}

///|
/// Sets the (optional) `ContentCaptureSession` associated with this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setContentCaptureSession(android.view.contentcapture.ContentCaptureSession)>
pub fn[T : @AndroidViewContentcapture.IsContentCaptureSession] ExpandableListView::set_content_capture_session(
  self : ExpandableListView,
  content_capture_session : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_content_capture_session(content_capture_session)
}

///|
/// Gets the session used to notify content capture events.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getContentCaptureSession()>
pub fn ExpandableListView::content_capture_session(
  self : ExpandableListView,
) -> @AndroidViewContentcapture.ContentCaptureSession? raise @JniRuntime.JniError {
  self.as_view().content_capture_session()
}

///|
/// Computes whether this virtual autofill view is visible to the user.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isVisibleToUserForAutofill(int)>
pub fn ExpandableListView::is_visible_to_user_for_autofill(
  self : ExpandableListView,
  virtual_id : Int32,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_visible_to_user_for_autofill(virtual_id)
}

///|
/// Returns the delegate for implementing accessibility support via composition.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityDelegate()>
pub fn ExpandableListView::accessibility_delegate(
  self : ExpandableListView,
) -> @AndroidView.View_AccessibilityDelegate? raise @JniRuntime.JniError {
  self.as_view().accessibility_delegate()
}

///|
/// Sets a delegate for implementing accessibility support via composition (as opposed to inheritance).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityDelegate(android.view.View.AccessibilityDelegate)>
pub fn[T : @AndroidView.IsView_AccessibilityDelegate] ExpandableListView::set_accessibility_delegate(
  self : ExpandableListView,
  delegate : T?,
) -> Unit {
  self.as_view().set_accessibility_delegate(delegate)
}

///|
/// Returns the `View`'s state description.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getStateDescription()>
pub fn ExpandableListView::state_description(
  self : ExpandableListView,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  self.as_view().state_description()
}

///|
/// Returns the `View`'s content description.
/// Docs: <https://developer.android.com/reference/android/view/View#getContentDescription()>
pub fn ExpandableListView::content_description(
  self : ExpandableListView,
) -> @JavaLang.CharSequence? {
  self.as_view().content_description()
}

///|
/// Sets the `View`'s state description.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setStateDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] ExpandableListView::set_state_description(
  self : ExpandableListView,
  state_description : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_state_description(state_description)
}

///|
/// Sets the `View`'s content description.
/// Docs: <https://developer.android.com/reference/android/view/View#setContentDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] ExpandableListView::set_content_description(
  self : ExpandableListView,
  content_description : T,
) -> Unit {
  self.as_view().set_content_description(content_description)
}

///|
/// Sets the id of a view that screen readers are requested to visit after this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityTraversalBefore(int)>
pub fn ExpandableListView::set_accessibility_traversal_before(
  self : ExpandableListView,
  before_id : Int32,
) -> Unit {
  self.as_view().set_accessibility_traversal_before(before_id)
}

///|
/// Gets the id of a view before which this one is visited in accessibility traversal.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityTraversalBefore()>
pub fn ExpandableListView::accessibility_traversal_before(
  self : ExpandableListView,
) -> Int32 {
  self.as_view().accessibility_traversal_before()
}

///|
/// Sets the id of a view that screen readers are requested to visit before this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityTraversalAfter(int)>
pub fn ExpandableListView::set_accessibility_traversal_after(
  self : ExpandableListView,
  after_id : Int32,
) -> Unit {
  self.as_view().set_accessibility_traversal_after(after_id)
}

///|
/// Gets the id of a view after which this one is visited in accessibility traversal.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityTraversalAfter()>
pub fn ExpandableListView::accessibility_traversal_after(
  self : ExpandableListView,
) -> Int32 {
  self.as_view().accessibility_traversal_after()
}

///|
/// Gets the id of a view for which this view serves as a label for accessibility purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#getLabelFor()>
pub fn ExpandableListView::label_for(self : ExpandableListView) -> Int32 {
  self.as_view().label_for()
}

///|
/// Sets the id of a view for which this view serves as a label for accessibility purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#setLabelFor(int)>
pub fn ExpandableListView::set_label_for(
  self : ExpandableListView,
  id : Int32,
) -> Unit {
  self.as_view().set_label_for(id)
}

///|
/// Returns true if this view has focus
/// Docs: <https://developer.android.com/reference/android/view/View#isFocused()>
pub fn ExpandableListView::is_focused(self : ExpandableListView) -> Bool {
  self.as_view().is_focused()
}

///|
/// Indicates whether this view is one of the set of scrollable containers in its window.
/// Docs: <https://developer.android.com/reference/android/view/View#isScrollContainer()>
pub fn ExpandableListView::is_scroll_container(
  self : ExpandableListView,
) -> Bool {
  self.as_view().is_scroll_container()
}

///|
/// Change whether this view is one of the set of scrollable containers in its window.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollContainer(boolean)>
pub fn ExpandableListView::set_scroll_container(
  self : ExpandableListView,
  is_scroll_container : Bool,
) -> Unit {
  self.as_view().set_scroll_container(is_scroll_container)
}

///|
/// Returns the quality of the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCacheQuality()>
pub fn ExpandableListView::drawing_cache_quality(
  self : ExpandableListView,
) -> Int32 {
  self.as_view().drawing_cache_quality()
}

///|
/// Set the drawing cache quality of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheQuality(int)>
pub fn ExpandableListView::set_drawing_cache_quality(
  self : ExpandableListView,
  quality : Int32,
) -> Unit {
  self.as_view().set_drawing_cache_quality(quality)
}

///|
/// Returns whether the screen should remain on, corresponding to the current value of `#KEEP_SCREEN_ON`.
/// Docs: <https://developer.android.com/reference/android/view/View#getKeepScreenOn()>
pub fn ExpandableListView::keep_screen_on(self : ExpandableListView) -> Bool {
  self.as_view().keep_screen_on()
}

///|
/// Controls whether the screen should remain on, modifying the value of `#KEEP_SCREEN_ON`.
/// Docs: <https://developer.android.com/reference/android/view/View#setKeepScreenOn(boolean)>
pub fn ExpandableListView::set_keep_screen_on(
  self : ExpandableListView,
  keep_screen_on : Bool,
) -> Unit {
  self.as_view().set_keep_screen_on(keep_screen_on)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_LEFT`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusLeftId()>
pub fn ExpandableListView::next_focus_left_id(
  self : ExpandableListView,
) -> Int32 {
  self.as_view().next_focus_left_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_LEFT`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusLeftId(int)>
pub fn ExpandableListView::set_next_focus_left_id(
  self : ExpandableListView,
  next_focus_left_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_left_id(next_focus_left_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_RIGHT`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusRightId()>
pub fn ExpandableListView::next_focus_right_id(
  self : ExpandableListView,
) -> Int32 {
  self.as_view().next_focus_right_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_RIGHT`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusRightId(int)>
pub fn ExpandableListView::set_next_focus_right_id(
  self : ExpandableListView,
  next_focus_right_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_right_id(next_focus_right_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_UP`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusUpId()>
pub fn ExpandableListView::next_focus_up_id(self : ExpandableListView) -> Int32 {
  self.as_view().next_focus_up_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_UP`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusUpId(int)>
pub fn ExpandableListView::set_next_focus_up_id(
  self : ExpandableListView,
  next_focus_up_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_up_id(next_focus_up_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_DOWN`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusDownId()>
pub fn ExpandableListView::next_focus_down_id(
  self : ExpandableListView,
) -> Int32 {
  self.as_view().next_focus_down_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_DOWN`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusDownId(int)>
pub fn ExpandableListView::set_next_focus_down_id(
  self : ExpandableListView,
  next_focus_down_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_down_id(next_focus_down_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_FORWARD`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusForwardId()>
pub fn ExpandableListView::next_focus_forward_id(
  self : ExpandableListView,
) -> Int32 {
  self.as_view().next_focus_forward_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_FORWARD`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusForwardId(int)>
pub fn ExpandableListView::set_next_focus_forward_id(
  self : ExpandableListView,
  next_focus_forward_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_forward_id(next_focus_forward_id)
}

///|
/// Gets the id of the root of the next keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextClusterForwardId()>
pub fn ExpandableListView::next_cluster_forward_id(
  self : ExpandableListView,
) -> Int32 {
  self.as_view().next_cluster_forward_id()
}

///|
/// Sets the id of the view to use as the root of the next keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextClusterForwardId(int)>
pub fn ExpandableListView::set_next_cluster_forward_id(
  self : ExpandableListView,
  next_cluster_forward_id : Int32,
) -> Unit {
  self.as_view().set_next_cluster_forward_id(next_cluster_forward_id)
}

///|
/// Returns the visibility of this view and all of its ancestors
/// Docs: <https://developer.android.com/reference/android/view/View#isShown()>
pub fn ExpandableListView::is_shown(self : ExpandableListView) -> Bool {
  self.as_view().is_shown()
}

///|
/// Called by the view hierarchy when the content insets for a window have changed, to allow it to adjust its content to fit within those windows.
/// Docs: <https://developer.android.com/reference/android/view/View#fitSystemWindows(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ExpandableListView::fit_system_windows(
  self : ExpandableListView,
  insets : T,
) -> Bool {
  self.as_view().fit_system_windows(insets)
}

///|
/// Called when the view should apply `WindowInsets` according to its internal policy.
/// Docs: <https://developer.android.com/reference/android/view/View#onApplyWindowInsets(android.view.WindowInsets)>
pub fn[T : @AndroidView.IsWindowInsets] ExpandableListView::on_apply_window_insets(
  self : ExpandableListView,
  insets : T,
) -> @AndroidView.WindowInsets? {
  self.as_view().on_apply_window_insets(insets)
}

///|
/// Set an `OnApplyWindowInsetsListener` to take over the policy for applying window insets to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnApplyWindowInsetsListener(android.view.View.OnApplyWindowInsetsListener)>
pub fn[T : @AndroidView.IsView_OnApplyWindowInsetsListener] ExpandableListView::set_on_apply_window_insets_listener(
  self : ExpandableListView,
  listener : T,
) -> Unit {
  self.as_view().set_on_apply_window_insets_listener(listener)
}

///|
/// Sets a list of areas within this view's post-layout coordinate space where the system should not intercept touch or other pointing device gestures.
/// signature: (Ljava/util/List<Landroid/graphics/Rect;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setSystemGestureExclusionRects(java.util.List)>
pub fn[T : @JavaUtil.IsList] ExpandableListView::set_system_gesture_exclusion_rects(
  self : ExpandableListView,
  rects : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_system_gesture_exclusion_rects(rects)
}

///|
/// Retrieve the list of areas within this view's post-layout coordinate space where the system should not intercept touch or other pointing device gestures.
/// signature: ()Ljava/util/List<Landroid/graphics/Rect;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getSystemGestureExclusionRects()>
pub fn ExpandableListView::system_gesture_exclusion_rects(
  self : ExpandableListView,
) -> @JavaUtil.List[@AndroidGraphics.Rect] raise @JniRuntime.JniError {
  self.as_view().system_gesture_exclusion_rects()
}

///|
/// Set a preference to keep the bounds of this view clear from floating windows above this view's window.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setPreferKeepClear(boolean)>
pub fn ExpandableListView::set_prefer_keep_clear(
  self : ExpandableListView,
  prefer_keep_clear : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_prefer_keep_clear(prefer_keep_clear)
}

///|
/// Retrieve the preference for this view to be kept clear.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isPreferKeepClear()>
pub fn ExpandableListView::is_prefer_keep_clear(
  self : ExpandableListView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_prefer_keep_clear()
}

///|
/// Set a preference to keep the provided rects clear from floating windows above this view's window.
/// signature: (Ljava/util/List<Landroid/graphics/Rect;>;)V
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setPreferKeepClearRects(java.util.List)>
pub fn[T : @JavaUtil.IsList] ExpandableListView::set_prefer_keep_clear_rects(
  self : ExpandableListView,
  rects : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_prefer_keep_clear_rects(rects)
}

///|
/// signature: ()Ljava/util/List<Landroid/graphics/Rect;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPreferKeepClearRects()>
pub fn ExpandableListView::prefer_keep_clear_rects(
  self : ExpandableListView,
) -> @JavaUtil.List[@AndroidGraphics.Rect] raise @JniRuntime.JniError {
  self.as_view().prefer_keep_clear_rects()
}

///|
/// Set the amount of offset applied to this view's stylus handwriting bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingBoundsOffsets(float,%20float,%20float,%20float)>
pub fn ExpandableListView::set_handwriting_bounds_offsets(
  self : ExpandableListView,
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
pub fn ExpandableListView::handwriting_bounds_offset_left(
  self : ExpandableListView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_left()
}

///|
/// Return the amount of offset applied to the top edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetTop()>
pub fn ExpandableListView::handwriting_bounds_offset_top(
  self : ExpandableListView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_top()
}

///|
/// Return the amount of offset applied to the right edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetRight()>
pub fn ExpandableListView::handwriting_bounds_offset_right(
  self : ExpandableListView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_right()
}

///|
/// Return the amount of offset applied to the bottom edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetBottom()>
pub fn ExpandableListView::handwriting_bounds_offset_bottom(
  self : ExpandableListView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_bottom()
}

///|
/// Sets a callback which should be called when a stylus `MotionEvent` occurs within this view's bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingDelegatorCallback(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] ExpandableListView::set_handwriting_delegator_callback(
  self : ExpandableListView,
  callback : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_handwriting_delegator_callback(callback)
}

///|
/// Returns the callback set by `#setHandwritingDelegatorCallback` which should be called when a stylus `MotionEvent` occurs within this view's bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingDelegatorCallback()>
pub fn ExpandableListView::handwriting_delegator_callback(
  self : ExpandableListView,
) -> @JavaLang.Runnable? raise @JniRuntime.JniError {
  self.as_view().handwriting_delegator_callback()
}

///|
/// Specifies that this view may act as a handwriting initiation delegator for a delegate editor view from the specified package.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowedHandwritingDelegatePackage(java.lang.String)>
pub fn ExpandableListView::set_allowed_handwriting_delegate_package(
  self : ExpandableListView,
  allowed_package_name : String?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allowed_handwriting_delegate_package(allowed_package_name)
}

///|
/// Returns the allowed package for delegate editor views for which this view may act as a handwriting delegator, as set by `#setAllowedHandwritingDelegatePackage`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAllowedHandwritingDelegatePackageName()>
pub fn ExpandableListView::allowed_handwriting_delegate_package_name(
  self : ExpandableListView,
) -> String? raise @JniRuntime.JniError {
  self.as_view().allowed_handwriting_delegate_package_name()
}

///|
/// Sets this view to be a handwriting delegate.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setIsHandwritingDelegate(boolean)>
pub fn ExpandableListView::set_is_handwriting_delegate(
  self : ExpandableListView,
  is_handwriting_delegate : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_is_handwriting_delegate(is_handwriting_delegate)
}

///|
/// Returns whether this view has been set as a handwriting delegate by #setIsHandwritingDelegate}.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isHandwritingDelegate()>
pub fn ExpandableListView::is_handwriting_delegate(
  self : ExpandableListView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_handwriting_delegate()
}

///|
/// Specifies that a view from the specified package may act as a handwriting delegator for this delegate editor view.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowedHandwritingDelegatorPackage(java.lang.String)>
pub fn ExpandableListView::set_allowed_handwriting_delegator_package(
  self : ExpandableListView,
  allowed_package_name : String?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allowed_handwriting_delegator_package(allowed_package_name)
}

///|
/// Returns the allowed package for views which may act as a handwriting delegator for this delegate editor view, as set by `#setAllowedHandwritingDelegatorPackage`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAllowedHandwritingDelegatorPackageName()>
pub fn ExpandableListView::allowed_handwriting_delegator_package_name(
  self : ExpandableListView,
) -> String? raise @JniRuntime.JniError {
  self.as_view().allowed_handwriting_delegator_package_name()
}

///|
/// Sets flags configuring the handwriting delegation behavior for this delegate editor view.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingDelegateFlags(int)>
pub fn ExpandableListView::set_handwriting_delegate_flags(
  self : ExpandableListView,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_handwriting_delegate_flags(flags)
}

///|
/// Returns flags configuring the handwriting delegation behavior for this delegate editor view, as set by `#setHandwritingDelegateFlags`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingDelegateFlags()>
pub fn ExpandableListView::handwriting_delegate_flags(
  self : ExpandableListView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().handwriting_delegate_flags()
}

///|
/// Gets the coordinates of this view in the coordinate space of the `Surface` that contains the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationInSurface(int[])>
pub fn ExpandableListView::get_location_in_surface(
  self : ExpandableListView,
  location : @JniRuntime.JIntArray,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().get_location_in_surface(location)
}

///|
/// Provide original WindowInsets that are dispatched to the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getRootWindowInsets()>
pub fn ExpandableListView::root_window_insets(
  self : ExpandableListView,
) -> @AndroidView.WindowInsets? {
  self.as_view().root_window_insets()
}

///|
/// Retrieves the single `WindowInsetsController` of the window this view is attached to.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowInsetsController()>
pub fn ExpandableListView::window_insets_controller(
  self : ExpandableListView,
) -> @AndroidView.WindowInsetsController? raise @JniRuntime.JniError {
  self.as_view().window_insets_controller()
}

///|
/// Walk up the View hierarchy to find the nearest `OnBackInvokedDispatcher`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#findOnBackInvokedDispatcher()>
pub fn ExpandableListView::find_on_back_invoked_dispatcher(
  self : ExpandableListView,
) -> @AndroidWindow.OnBackInvokedDispatcher? raise @JniRuntime.JniError {
  self.as_view().find_on_back_invoked_dispatcher()
}

///|
/// Compute insets that should be consumed by this view and the ones that should propagate to those under it.
/// Docs: <https://developer.android.com/reference/android/view/View#computeSystemWindowInsets(android.view.WindowInsets,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsWindowInsets, T1 : @AndroidGraphics.IsRect] ExpandableListView::compute_system_window_insets(
  self : ExpandableListView,
  in_ : T0,
  out_local_insets : T1,
) -> @AndroidView.WindowInsets? {
  self.as_view().compute_system_window_insets(in_, out_local_insets)
}

///|
/// Sets whether or not this view should account for system screen decorations such as the status bar and inset its content; that is, controlling whether the default implementation of `#fitSystemWindows(Rect)`
/// Docs: <https://developer.android.com/reference/android/view/View#setFitsSystemWindows(boolean)>
pub fn ExpandableListView::set_fits_system_windows(
  self : ExpandableListView,
  fit_system_windows : Bool,
) -> Unit {
  self.as_view().set_fits_system_windows(fit_system_windows)
}

///|
/// Check for state of `#setFitsSystemWindows(boolean)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getFitsSystemWindows()>
pub fn ExpandableListView::fits_system_windows(
  self : ExpandableListView,
) -> Bool {
  self.as_view().fits_system_windows()
}

///|
/// Ask that a new dispatch of `#onApplyWindowInsets(WindowInsets)` be performed.
/// Docs: <https://developer.android.com/reference/android/view/View#requestApplyInsets()>
pub fn ExpandableListView::request_apply_insets(
  self : ExpandableListView,
) -> Unit {
  self.as_view().request_apply_insets()
}

///|
/// Returns the visibility status for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getVisibility()>
pub fn ExpandableListView::visibility(self : ExpandableListView) -> Int32 {
  self.as_view().visibility()
}

///|
/// Set the visibility state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setVisibility(int)>
pub fn ExpandableListView::set_visibility(
  self : ExpandableListView,
  visibility : Int32,
) -> Unit {
  self.as_view().set_visibility(visibility)
}

///|
/// Returns the enabled status for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isEnabled()>
pub fn ExpandableListView::is_enabled(self : ExpandableListView) -> Bool {
  self.as_view().is_enabled()
}

///|
/// Set the enabled state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setEnabled(boolean)>
pub fn ExpandableListView::set_enabled(
  self : ExpandableListView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_enabled(enabled)
}

///|
/// Set whether this view can receive the focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusable(boolean)>
pub fn ExpandableListView::set_focusable(
  self : ExpandableListView,
  focusable : Bool,
) -> Unit {
  self.as_view().set_focusable(focusable)
}

///|
/// Sets the hints that help an `android.service.autofill.AutofillService` determine how to autofill the view with the user's data.
/// Docs: <https://developer.android.com/reference/android/view/View#setAutofillHints(java.lang.String[])>
pub fn ExpandableListView::set_autofill_hints(
  self : ExpandableListView,
  autofill_hints : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Unit {
  self.as_view().set_autofill_hints(autofill_hints)
}

///|
/// Set whether this view should have sound effects enabled for events such as clicking and touching.
/// Docs: <https://developer.android.com/reference/android/view/View#setSoundEffectsEnabled(boolean)>
pub fn ExpandableListView::set_sound_effects_enabled(
  self : ExpandableListView,
  sound_effects_enabled : Bool,
) -> Unit {
  self.as_view().set_sound_effects_enabled(sound_effects_enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isSoundEffectsEnabled()>
pub fn ExpandableListView::is_sound_effects_enabled(
  self : ExpandableListView,
) -> Bool {
  self.as_view().is_sound_effects_enabled()
}

///|
/// Set whether this view should have haptic feedback for events such as long presses.
/// Docs: <https://developer.android.com/reference/android/view/View#setHapticFeedbackEnabled(boolean)>
pub fn ExpandableListView::set_haptic_feedback_enabled(
  self : ExpandableListView,
  haptic_feedback_enabled : Bool,
) -> Unit {
  self.as_view().set_haptic_feedback_enabled(haptic_feedback_enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isHapticFeedbackEnabled()>
pub fn ExpandableListView::is_haptic_feedback_enabled(
  self : ExpandableListView,
) -> Bool {
  self.as_view().is_haptic_feedback_enabled()
}

///|
/// Set the layout direction for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayoutDirection(int)>
pub fn ExpandableListView::set_layout_direction(
  self : ExpandableListView,
  layout_direction : Int32,
) -> Unit {
  self.as_view().set_layout_direction(layout_direction)
}

///|
/// Set whether this view is currently tracking transient state that the framework should attempt to preserve when possible.
/// Docs: <https://developer.android.com/reference/android/view/View#setHasTransientState(boolean)>
pub fn ExpandableListView::set_has_transient_state(
  self : ExpandableListView,
  has_transient_state : Bool,
) -> Unit {
  self.as_view().set_has_transient_state(has_transient_state)
}

///|
/// Returns true if this view is currently attached to a window.
/// Docs: <https://developer.android.com/reference/android/view/View#isAttachedToWindow()>
pub fn ExpandableListView::is_attached_to_window(
  self : ExpandableListView,
) -> Bool {
  self.as_view().is_attached_to_window()
}

///|
/// Returns true if this view has been through at least one layout since it was last attached to or detached from a window.
/// Docs: <https://developer.android.com/reference/android/view/View#isLaidOut()>
pub fn ExpandableListView::is_laid_out(self : ExpandableListView) -> Bool {
  self.as_view().is_laid_out()
}

///|
/// If this view doesn't do any drawing on its own, set this flag to allow further optimizations.
/// Docs: <https://developer.android.com/reference/android/view/View#setWillNotDraw(boolean)>
pub fn ExpandableListView::set_will_not_draw(
  self : ExpandableListView,
  will_not_draw : Bool,
) -> Unit {
  self.as_view().set_will_not_draw(will_not_draw)
}

///|
/// Returns whether or not this View draws on its own.
/// Docs: <https://developer.android.com/reference/android/view/View#willNotDraw()>
pub fn ExpandableListView::will_not_draw(self : ExpandableListView) -> Bool {
  self.as_view().will_not_draw()
}

///|
/// When a View's drawing cache is enabled, drawing is redirected to an offscreen bitmap.
/// Docs: <https://developer.android.com/reference/android/view/View#setWillNotCacheDrawing(boolean)>
pub fn ExpandableListView::set_will_not_cache_drawing(
  self : ExpandableListView,
  will_not_cache_drawing : Bool,
) -> Unit {
  self.as_view().set_will_not_cache_drawing(will_not_cache_drawing)
}

///|
/// Returns whether or not this View can cache its drawing or not.
/// Docs: <https://developer.android.com/reference/android/view/View#willNotCacheDrawing()>
pub fn ExpandableListView::will_not_cache_drawing(
  self : ExpandableListView,
) -> Bool {
  self.as_view().will_not_cache_drawing()
}

///|
/// Indicates whether this view reacts to click events or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isClickable()>
pub fn ExpandableListView::is_clickable(self : ExpandableListView) -> Bool {
  self.as_view().is_clickable()
}

///|
/// Enables or disables click events for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setClickable(boolean)>
pub fn ExpandableListView::set_clickable(
  self : ExpandableListView,
  clickable : Bool,
) -> Unit {
  self.as_view().set_clickable(clickable)
}

///|
/// Enables or disables click events for this view when disabled.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowClickWhenDisabled(boolean)>
pub fn ExpandableListView::set_allow_click_when_disabled(
  self : ExpandableListView,
  clickable_when_disabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allow_click_when_disabled(clickable_when_disabled)
}

///|
/// Indicates whether this view reacts to long click events or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isLongClickable()>
pub fn ExpandableListView::is_long_clickable(self : ExpandableListView) -> Bool {
  self.as_view().is_long_clickable()
}

///|
/// Enables or disables long click events for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLongClickable(boolean)>
pub fn ExpandableListView::set_long_clickable(
  self : ExpandableListView,
  long_clickable : Bool,
) -> Unit {
  self.as_view().set_long_clickable(long_clickable)
}

///|
/// Indicates whether this view reacts to context clicks or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isContextClickable()>
pub fn ExpandableListView::is_context_clickable(
  self : ExpandableListView,
) -> Bool {
  self.as_view().is_context_clickable()
}

///|
/// Enables or disables context clicking for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setContextClickable(boolean)>
pub fn ExpandableListView::set_context_clickable(
  self : ExpandableListView,
  context_clickable : Bool,
) -> Unit {
  self.as_view().set_context_clickable(context_clickable)
}

///|
/// Sets the pressed state for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setPressed(boolean)>
pub fn ExpandableListView::set_pressed(
  self : ExpandableListView,
  pressed : Bool,
) -> Unit {
  self.as_view().set_pressed(pressed)
}

///|
/// Indicates whether the view is currently in pressed state.
/// Docs: <https://developer.android.com/reference/android/view/View#isPressed()>
pub fn ExpandableListView::is_pressed(self : ExpandableListView) -> Bool {
  self.as_view().is_pressed()
}

///|
/// Indicates whether this view will save its state (that is, whether its `#onSaveInstanceState` method will be called).
/// Docs: <https://developer.android.com/reference/android/view/View#isSaveEnabled()>
pub fn ExpandableListView::is_save_enabled(self : ExpandableListView) -> Bool {
  self.as_view().is_save_enabled()
}

///|
/// Controls whether the saving of this view's state is enabled (that is, whether its `#onSaveInstanceState` method will be called).
/// Docs: <https://developer.android.com/reference/android/view/View#setSaveEnabled(boolean)>
pub fn ExpandableListView::set_save_enabled(
  self : ExpandableListView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_save_enabled(enabled)
}

///|
/// Gets whether the framework should discard touches when the view's window is obscured by another visible window at the touched location.
/// Docs: <https://developer.android.com/reference/android/view/View#getFilterTouchesWhenObscured()>
pub fn ExpandableListView::filter_touches_when_obscured(
  self : ExpandableListView,
) -> Bool {
  self.as_view().filter_touches_when_obscured()
}

///|
/// Sets whether the framework should discard touches when the view's window is obscured by another visible window at the touched location.
/// Docs: <https://developer.android.com/reference/android/view/View#setFilterTouchesWhenObscured(boolean)>
pub fn ExpandableListView::set_filter_touches_when_obscured(
  self : ExpandableListView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_filter_touches_when_obscured(enabled)
}

///|
/// Indicates whether the entire hierarchy under this view will save its state when a state saving traversal occurs from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#isSaveFromParentEnabled()>
pub fn ExpandableListView::is_save_from_parent_enabled(
  self : ExpandableListView,
) -> Bool {
  self.as_view().is_save_from_parent_enabled()
}

///|
/// Controls whether the entire hierarchy under this view will save its state when a state saving traversal occurs from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setSaveFromParentEnabled(boolean)>
pub fn ExpandableListView::set_save_from_parent_enabled(
  self : ExpandableListView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_save_from_parent_enabled(enabled)
}

///|
/// Returns whether this View is currently able to take focus.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusable()>
pub fn ExpandableListView::is_focusable(self : ExpandableListView) -> Bool {
  self.as_view().is_focusable()
}

///|
/// Returns the focusable setting for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getFocusable()>
pub fn ExpandableListView::focusable(self : ExpandableListView) -> Int32 {
  self.as_view().focusable()
}

///|
/// When a view is focusable, it may not want to take focus when in touch mode.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusableInTouchMode()>
pub fn ExpandableListView::is_focusable_in_touch_mode(
  self : ExpandableListView,
) -> Bool {
  self.as_view().is_focusable_in_touch_mode()
}

///|
/// Returns whether the view should be treated as a focusable unit by screen reader accessibility tools.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isScreenReaderFocusable()>
pub fn ExpandableListView::is_screen_reader_focusable(
  self : ExpandableListView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_screen_reader_focusable()
}

///|
/// Sets whether this View should be a focusable element for screen readers and include non-focusable Views from its subtree when providing feedback.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScreenReaderFocusable(boolean)>
pub fn ExpandableListView::set_screen_reader_focusable(
  self : ExpandableListView,
  screen_reader_focusable : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_screen_reader_focusable(screen_reader_focusable)
}

///|
/// Gets whether this view is a heading for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityHeading()>
pub fn ExpandableListView::is_accessibility_heading(
  self : ExpandableListView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_accessibility_heading()
}

///|
/// Set if view is a heading for a section of content for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityHeading(boolean)>
pub fn ExpandableListView::set_accessibility_heading(
  self : ExpandableListView,
  is_heading : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_heading(is_heading)
}

///|
/// Find the nearest view in the specified direction that can take focus.
/// Docs: <https://developer.android.com/reference/android/view/View#focusSearch(int)>
pub fn ExpandableListView::focus_search(
  self : ExpandableListView,
  direction : Int32,
) -> @AndroidView.View? {
  self.as_view().focus_search(direction)
}

///|
/// Returns whether this View is a root of a keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#isKeyboardNavigationCluster()>
pub fn ExpandableListView::is_keyboard_navigation_cluster(
  self : ExpandableListView,
) -> Bool {
  self.as_view().is_keyboard_navigation_cluster()
}

///|
/// Set whether this view is a root of a keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#setKeyboardNavigationCluster(boolean)>
pub fn ExpandableListView::set_keyboard_navigation_cluster(
  self : ExpandableListView,
  is_cluster : Bool,
) -> Unit {
  self.as_view().set_keyboard_navigation_cluster(is_cluster)
}

///|
/// Returns whether this View should receive focus when the focus is restored for the view hierarchy containing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusedByDefault()>
pub fn ExpandableListView::is_focused_by_default(
  self : ExpandableListView,
) -> Bool {
  self.as_view().is_focused_by_default()
}

///|
/// Sets whether this View should receive focus when the focus is restored for the view hierarchy containing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusedByDefault(boolean)>
pub fn ExpandableListView::set_focused_by_default(
  self : ExpandableListView,
  is_focused_by_default : Bool,
) -> Unit {
  self.as_view().set_focused_by_default(is_focused_by_default)
}

///|
/// Sets whether this View should use a default focus highlight when it gets focused but doesn't have `android.R.attr#state_focused` defined in its background.
/// Docs: <https://developer.android.com/reference/android/view/View#setDefaultFocusHighlightEnabled(boolean)>
pub fn ExpandableListView::set_default_focus_highlight_enabled(
  self : ExpandableListView,
  default_focus_highlight_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_default_focus_highlight_enabled(default_focus_highlight_enabled)
}

///|
/// Returns whether this View should use a default focus highlight when it gets focused but doesn't have `android.R.attr#state_focused` defined in its background.
/// Docs: <https://developer.android.com/reference/android/view/View#getDefaultFocusHighlightEnabled()>
pub fn ExpandableListView::default_focus_highlight_enabled(
  self : ExpandableListView,
) -> Bool {
  self.as_view().default_focus_highlight_enabled()
}

///|
/// Find and return all focusable views that are descendants of this view, possibly including this view if it is focusable itself.
/// signature: (I)Ljava/util/ArrayList<Landroid/view/View;>;
/// Docs: <https://developer.android.com/reference/android/view/View#getFocusables(int)>
pub fn ExpandableListView::get_focusables(
  self : ExpandableListView,
  direction : Int32,
) -> @JavaUtil.ArrayList[@AndroidView.View]? {
  self.as_view().get_focusables(direction)
}

///|
/// Add any focusable views that are descendants of this view (possibly including this view if it is focusable itself) to views.
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;I)V
/// Docs: <https://developer.android.com/reference/android/view/View#addFocusables(java.util.ArrayList,%20int)>
pub fn[T : @JavaUtil.IsArrayList] ExpandableListView::add_focusables(
  self : ExpandableListView,
  views : T,
  direction : Int32,
) -> Unit {
  self.as_view().add_focusables(views, direction)
}

///|
/// Find and return all touchable views that are descendants of this view, possibly including this view if it is touchable itself.
/// signature: ()Ljava/util/ArrayList<Landroid/view/View;>;
/// Docs: <https://developer.android.com/reference/android/view/View#getTouchables()>
pub fn ExpandableListView::touchables(
  self : ExpandableListView,
) -> @JavaUtil.ArrayList[@AndroidView.View]? {
  self.as_view().touchables()
}

///|
/// Returns whether this View is accessibility focused.
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityFocused()>
pub fn ExpandableListView::is_accessibility_focused(
  self : ExpandableListView,
) -> Bool {
  self.as_view().is_accessibility_focused()
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocus()>
pub fn ExpandableListView::request_focus(self : ExpandableListView) -> Bool {
  self.as_view().request_focus()
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants and give it a hint about what direction focus is heading.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocus(int)>
pub fn ExpandableListView::request_focus_int(
  self : ExpandableListView,
  direction : Int32,
) -> Bool {
  self.as_view().request_focus_int(direction)
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocusFromTouch()>
pub fn ExpandableListView::request_focus_from_touch(
  self : ExpandableListView,
) -> Bool {
  self.as_view().request_focus_from_touch()
}

///|
/// Gets the mode for determining whether this View is important for accessibility.
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForAccessibility()>
pub fn ExpandableListView::important_for_accessibility(
  self : ExpandableListView,
) -> Int32 {
  self.as_view().important_for_accessibility()
}

///|
/// Sets the live region mode for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityLiveRegion(int)>
pub fn ExpandableListView::set_accessibility_live_region(
  self : ExpandableListView,
  mode : Int32,
) -> Unit {
  self.as_view().set_accessibility_live_region(mode)
}

///|
/// Gets the live region mode for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityLiveRegion()>
pub fn ExpandableListView::accessibility_live_region(
  self : ExpandableListView,
) -> Int32 {
  self.as_view().accessibility_live_region()
}

///|
/// Sets how to determine whether this view is important for accessibility which is if it fires accessibility events and if it is reported to accessibility services that query the screen.
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForAccessibility(int)>
pub fn ExpandableListView::set_important_for_accessibility(
  self : ExpandableListView,
  mode : Int32,
) -> Unit {
  self.as_view().set_important_for_accessibility(mode)
}

///|
/// Computes whether this view should be exposed for accessibility.
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForAccessibility()>
pub fn ExpandableListView::is_important_for_accessibility(
  self : ExpandableListView,
) -> Bool {
  self.as_view().is_important_for_accessibility()
}

///|
/// Whether this view should restrict accessibility service access only to services that have the `android.accessibilityservice.AccessibilityServiceInfo#isAccessibilityTool` property set
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityDataSensitive()>
pub fn ExpandableListView::is_accessibility_data_sensitive(
  self : ExpandableListView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_accessibility_data_sensitive()
}

///|
/// Specifies whether this view should only allow interactions from `android.accessibilityservice.AccessibilityService`s with the `android.accessibilityservice.AccessibilityServiceInfo#isAccessibilityTool`
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityDataSensitive(int)>
pub fn ExpandableListView::set_accessibility_data_sensitive(
  self : ExpandableListView,
  accessibility_data_sensitive : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_data_sensitive(accessibility_data_sensitive)
}

///|
/// Changes the visibility of this View without triggering any other changes.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionVisibility(int)>
pub fn ExpandableListView::set_transition_visibility(
  self : ExpandableListView,
  visibility : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_transition_visibility(visibility)
}

///|
/// Report an accessibility action to this view's parents for delegated processing.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedPrePerformAccessibilityAction(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ExpandableListView::dispatch_nested_pre_perform_accessibility_action(
  self : ExpandableListView,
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
pub fn[T : @AndroidOs.IsBundle] ExpandableListView::perform_accessibility_action(
  self : ExpandableListView,
  action : Int32,
  arguments : T?,
) -> Bool {
  self.as_view().perform_accessibility_action(action, arguments)
}

///|
/// Tells whether the `View` is in the state between `#onStartTemporaryDetach()` and `#onFinishTemporaryDetach()`.
/// Docs: <https://developer.android.com/reference/android/view/View#isTemporarilyDetached()>
pub fn ExpandableListView::is_temporarily_detached(
  self : ExpandableListView,
) -> Bool {
  self.as_view().is_temporarily_detached()
}

///|
/// This is called when a container is going to temporarily detach a child, with `ViewGroup#detachViewFromParent(View) ViewGroup.detachViewFromParent`.
/// Docs: <https://developer.android.com/reference/android/view/View#onStartTemporaryDetach()>
pub fn ExpandableListView::on_start_temporary_detach(
  self : ExpandableListView,
) -> Unit {
  self.as_view().on_start_temporary_detach()
}

///|
/// Called after `#onStartTemporaryDetach` when the container is done changing the view.
/// Docs: <https://developer.android.com/reference/android/view/View#onFinishTemporaryDetach()>
pub fn ExpandableListView::on_finish_temporary_detach(
  self : ExpandableListView,
) -> Unit {
  self.as_view().on_finish_temporary_detach()
}

///|
/// Return the global `KeyEvent.DispatcherState KeyEvent.DispatcherState` for this view's window.
/// Docs: <https://developer.android.com/reference/android/view/View#getKeyDispatcherState()>
pub fn ExpandableListView::key_dispatcher_state(
  self : ExpandableListView,
) -> @AndroidView.KeyEvent_DispatcherState? {
  self.as_view().key_dispatcher_state()
}

///|
/// Filter the touch event to apply security policies.
/// Docs: <https://developer.android.com/reference/android/view/View#onFilterTouchEventForSecurity(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] ExpandableListView::on_filter_touch_event_for_security(
  self : ExpandableListView,
  event : T,
) -> Bool {
  self.as_view().on_filter_touch_event_for_security(event)
}

///|
/// Dispatch a generic motion event.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] ExpandableListView::dispatch_generic_motion_event(
  self : ExpandableListView,
  event : T,
) -> Bool {
  self.as_view().dispatch_generic_motion_event(event)
}

///|
/// Returns true if this view is in a window that currently has window focus.
/// Docs: <https://developer.android.com/reference/android/view/View#hasWindowFocus()>
pub fn ExpandableListView::has_window_focus(self : ExpandableListView) -> Bool {
  self.as_view().has_window_focus()
}

///|
/// Called when the visibility of the view or an ancestor of the view has changed.
/// Docs: <https://developer.android.com/reference/android/view/View#onVisibilityChanged(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] ExpandableListView::on_visibility_changed(
  self : ExpandableListView,
  changed_view : T,
  visibility : Int32,
) -> Unit {
  self.as_view().on_visibility_changed(changed_view, visibility)
}

///|
/// Called when the window containing has change its visibility (between `#GONE`, `#INVISIBLE`, and `#VISIBLE`).
/// Docs: <https://developer.android.com/reference/android/view/View#onWindowVisibilityChanged(int)>
pub fn ExpandableListView::on_window_visibility_changed(
  self : ExpandableListView,
  visibility : Int32,
) -> Unit {
  self.as_view().on_window_visibility_changed(visibility)
}

///|
/// Called when the user-visibility of this View is potentially affected by a change to this view itself, an ancestor view or the window this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#onVisibilityAggregated(boolean)>
pub fn ExpandableListView::on_visibility_aggregated(
  self : ExpandableListView,
  is_visible : Bool,
) -> Unit {
  self.as_view().on_visibility_aggregated(is_visible)
}

///|
/// Returns the current visibility of the window this view is attached to (either `#GONE`, `#INVISIBLE`, or `#VISIBLE`).
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowVisibility()>
pub fn ExpandableListView::window_visibility(
  self : ExpandableListView,
) -> Int32 {
  self.as_view().window_visibility()
}

///|
/// Retrieve the overall visible display size in which the window this view is attached to has been positioned in.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowVisibleDisplayFrame(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ExpandableListView::get_window_visible_display_frame(
  self : ExpandableListView,
  out_rect : T,
) -> Unit {
  self.as_view().get_window_visible_display_frame(out_rect)
}

///|
/// Called when the current configuration of the resources being used by the application have changed.
/// Docs: <https://developer.android.com/reference/android/view/View#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] ExpandableListView::on_configuration_changed(
  self : ExpandableListView,
  new_config : T,
) -> Unit {
  self.as_view().on_configuration_changed(new_config)
}

///|
/// Returns the touch mode state associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isInTouchMode()>
pub fn ExpandableListView::is_in_touch_mode(self : ExpandableListView) -> Bool {
  self.as_view().is_in_touch_mode()
}

///|
/// Returns the context the view is running in, through which it can access the current theme, resources, etc.
/// Docs: <https://developer.android.com/reference/android/view/View#getContext()>
pub fn ExpandableListView::context(
  self : ExpandableListView,
) -> @AndroidContent.Context {
  self.as_view().context()
}

///|
/// Handle a key event before it is processed by any input method associated with the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyPreIme(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] ExpandableListView::on_key_pre_ime(
  self : ExpandableListView,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_pre_ime(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyLongPress(int, KeyEvent)` KeyEvent.Callback.onKeyLongPress()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyLongPress(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] ExpandableListView::on_key_long_press(
  self : ExpandableListView,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_long_press(key_code, event)
}

///|
/// Called on the focused view when a key shortcut event is not handled.
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyShortcut(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] ExpandableListView::on_key_shortcut(
  self : ExpandableListView,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_shortcut(key_code, event)
}

///|
/// Check whether the called view is a text editor, in which case it would make sense to automatically display a soft input window for it.
/// Docs: <https://developer.android.com/reference/android/view/View#onCheckIsTextEditor()>
pub fn ExpandableListView::on_check_is_text_editor(
  self : ExpandableListView,
) -> Bool {
  self.as_view().on_check_is_text_editor()
}

///|
/// Views should implement this if the view itself is going to add items to the context menu.
/// Docs: <https://developer.android.com/reference/android/view/View#onCreateContextMenu(android.view.ContextMenu)>
pub fn[T : @AndroidView.IsContextMenu] ExpandableListView::on_create_context_menu(
  self : ExpandableListView,
  menu : T,
) -> Unit {
  self.as_view().on_create_context_menu(menu)
}

///|
/// Implement this method to handle trackball motion events.
/// Docs: <https://developer.android.com/reference/android/view/View#onTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] ExpandableListView::on_trackball_event(
  self : ExpandableListView,
  event : T,
) -> Bool {
  self.as_view().on_trackball_event(event)
}

///|
/// Implement this method to handle hover events.
/// Docs: <https://developer.android.com/reference/android/view/View#onHoverEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] ExpandableListView::on_hover_event(
  self : ExpandableListView,
  event : T,
) -> Bool {
  self.as_view().on_hover_event(event)
}

///|
/// Returns true if the view is currently hovered.
/// Docs: <https://developer.android.com/reference/android/view/View#isHovered()>
pub fn ExpandableListView::is_hovered(self : ExpandableListView) -> Bool {
  self.as_view().is_hovered()
}

///|
/// Sets whether the view is currently hovered.
/// Docs: <https://developer.android.com/reference/android/view/View#setHovered(boolean)>
pub fn ExpandableListView::set_hovered(
  self : ExpandableListView,
  hovered : Bool,
) -> Unit {
  self.as_view().set_hovered(hovered)
}

///|
/// Implement this method to handle hover state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#onHoverChanged(boolean)>
pub fn ExpandableListView::on_hover_changed(
  self : ExpandableListView,
  hovered : Bool,
) -> Unit {
  self.as_view().on_hover_changed(hovered)
}

///|
/// Cancels a pending long press.
/// Docs: <https://developer.android.com/reference/android/view/View#cancelLongPress()>
pub fn ExpandableListView::cancel_long_press(self : ExpandableListView) -> Unit {
  self.as_view().cancel_long_press()
}

///|
/// Sets the TouchDelegate for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#setTouchDelegate(android.view.TouchDelegate)>
pub fn[T : @AndroidView.IsTouchDelegate] ExpandableListView::set_touch_delegate(
  self : ExpandableListView,
  delegate : T,
) -> Unit {
  self.as_view().set_touch_delegate(delegate)
}

///|
/// Gets the TouchDelegate for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getTouchDelegate()>
pub fn ExpandableListView::touch_delegate(
  self : ExpandableListView,
) -> @AndroidView.TouchDelegate? {
  self.as_view().touch_delegate()
}

///|
/// Request unbuffered dispatch of the given stream of MotionEvents to this View.
/// Docs: <https://developer.android.com/reference/android/view/View#requestUnbufferedDispatch(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] ExpandableListView::request_unbuffered_dispatch(
  self : ExpandableListView,
  event : T,
) -> Unit {
  self.as_view().request_unbuffered_dispatch(event)
}

///|
/// Request unbuffered dispatch of the given event source class to this view.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#requestUnbufferedDispatch(int)>
pub fn ExpandableListView::request_unbuffered_dispatch_int(
  self : ExpandableListView,
  source : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().request_unbuffered_dispatch_int(source)
}

///|
/// Change the view's z order in the tree, so it's on top of other sibling views.
/// Docs: <https://developer.android.com/reference/android/view/View#bringToFront()>
pub fn ExpandableListView::bring_to_front(self : ExpandableListView) -> Unit {
  self.as_view().bring_to_front()
}

///|
/// This is called in response to an internal scroll in this view (i.e., the view scrolled its own contents).
/// Docs: <https://developer.android.com/reference/android/view/View#onScrollChanged(int,%20int,%20int,%20int)>
pub fn ExpandableListView::on_scroll_changed(
  self : ExpandableListView,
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
pub fn ExpandableListView::set_scroll_x(
  self : ExpandableListView,
  value : Int32,
) -> Unit {
  self.as_view().set_scroll_x(value)
}

///|
/// Set the vertical scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollY(int)>
pub fn ExpandableListView::set_scroll_y(
  self : ExpandableListView,
  value : Int32,
) -> Unit {
  self.as_view().set_scroll_y(value)
}

///|
/// Return the scrolled left position of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollX()>
pub fn ExpandableListView::scroll_x(self : ExpandableListView) -> Int32 {
  self.as_view().scroll_x()
}

///|
/// Return the scrolled top position of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollY()>
pub fn ExpandableListView::scroll_y(self : ExpandableListView) -> Int32 {
  self.as_view().scroll_y()
}

///|
/// Return the width of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getWidth()>
pub fn ExpandableListView::width(self : ExpandableListView) -> Int32 {
  self.as_view().width()
}

///|
/// Return the height of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getHeight()>
pub fn ExpandableListView::height(self : ExpandableListView) -> Int32 {
  self.as_view().height()
}

///|
/// Return the visible drawing bounds of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ExpandableListView::get_drawing_rect(
  self : ExpandableListView,
  out_rect : T,
) -> Unit {
  self.as_view().get_drawing_rect(out_rect)
}

///|
/// Like `#getMeasuredWidthAndState()`, but only returns the raw width component (that is the result is masked by `#MEASURED_SIZE_MASK`).
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredWidth()>
pub fn ExpandableListView::measured_width(self : ExpandableListView) -> Int32 {
  self.as_view().measured_width()
}

///|
/// Return the full width measurement information for this view as computed by the most recent call to `#measure(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredWidthAndState()>
pub fn ExpandableListView::measured_width_and_state(
  self : ExpandableListView,
) -> Int32 {
  self.as_view().measured_width_and_state()
}

///|
/// Like `#getMeasuredHeightAndState()`, but only returns the raw height component (that is the result is masked by `#MEASURED_SIZE_MASK`).
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredHeight()>
pub fn ExpandableListView::measured_height(self : ExpandableListView) -> Int32 {
  self.as_view().measured_height()
}

///|
/// Return the full height measurement information for this view as computed by the most recent call to `#measure(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredHeightAndState()>
pub fn ExpandableListView::measured_height_and_state(
  self : ExpandableListView,
) -> Int32 {
  self.as_view().measured_height_and_state()
}

///|
/// Return only the state bits of `#getMeasuredWidthAndState()` and `#getMeasuredHeightAndState()`, combined into one integer.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredState()>
pub fn ExpandableListView::measured_state(self : ExpandableListView) -> Int32 {
  self.as_view().measured_state()
}

///|
/// The transform matrix of this view, which is calculated based on the current rotation, scale, and pivot properties.
/// Docs: <https://developer.android.com/reference/android/view/View#getMatrix()>
pub fn ExpandableListView::matrix(
  self : ExpandableListView,
) -> @AndroidGraphics.Matrix? {
  self.as_view().matrix()
}

///|
/// Gets the distance along the Z axis from the camera to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getCameraDistance()>
pub fn ExpandableListView::camera_distance(self : ExpandableListView) -> Float {
  self.as_view().camera_distance()
}

///|
/// Sets the distance along the Z axis (orthogonal to the X/Y plane on which views are drawn) from the camera to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setCameraDistance(float)>
pub fn ExpandableListView::set_camera_distance(
  self : ExpandableListView,
  distance : Float,
) -> Unit {
  self.as_view().set_camera_distance(distance)
}

///|
/// The degrees that the view is rotated around the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotation()>
pub fn ExpandableListView::rotation(self : ExpandableListView) -> Float {
  self.as_view().rotation()
}

///|
/// Sets the degrees that the view is rotated around the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotation(float)>
pub fn ExpandableListView::set_rotation(
  self : ExpandableListView,
  rotation : Float,
) -> Unit {
  self.as_view().set_rotation(rotation)
}

///|
/// The degrees that the view is rotated around the vertical axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotationY()>
pub fn ExpandableListView::rotation_y(self : ExpandableListView) -> Float {
  self.as_view().rotation_y()
}

///|
/// Sets the degrees that the view is rotated around the vertical axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotationY(float)>
pub fn ExpandableListView::set_rotation_y(
  self : ExpandableListView,
  rotation_y : Float,
) -> Unit {
  self.as_view().set_rotation_y(rotation_y)
}

///|
/// The degrees that the view is rotated around the horizontal axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotationX()>
pub fn ExpandableListView::rotation_x(self : ExpandableListView) -> Float {
  self.as_view().rotation_x()
}

///|
/// Sets the degrees that the view is rotated around the horizontal axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotationX(float)>
pub fn ExpandableListView::set_rotation_x(
  self : ExpandableListView,
  rotation_x : Float,
) -> Unit {
  self.as_view().set_rotation_x(rotation_x)
}

///|
/// The amount that the view is scaled in x around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#getScaleX()>
pub fn ExpandableListView::scale_x(self : ExpandableListView) -> Float {
  self.as_view().scale_x()
}

///|
/// Sets the amount that the view is scaled in x around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#setScaleX(float)>
pub fn ExpandableListView::set_scale_x(
  self : ExpandableListView,
  scale_x : Float,
) -> Unit {
  self.as_view().set_scale_x(scale_x)
}

///|
/// The amount that the view is scaled in y around the pivot point, as a proportion of the view's unscaled height.
/// Docs: <https://developer.android.com/reference/android/view/View#getScaleY()>
pub fn ExpandableListView::scale_y(self : ExpandableListView) -> Float {
  self.as_view().scale_y()
}

///|
/// Sets the amount that the view is scaled in Y around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#setScaleY(float)>
pub fn ExpandableListView::set_scale_y(
  self : ExpandableListView,
  scale_y : Float,
) -> Unit {
  self.as_view().set_scale_y(scale_y)
}

///|
/// The x location of the point around which the view is `#setRotation(float) rotated` and `#setScaleX(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#getPivotX()>
pub fn ExpandableListView::pivot_x(self : ExpandableListView) -> Float {
  self.as_view().pivot_x()
}

///|
/// Sets the x location of the point around which the view is `#setRotation(float) rotated` and `#setScaleX(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#setPivotX(float)>
pub fn ExpandableListView::set_pivot_x(
  self : ExpandableListView,
  pivot_x : Float,
) -> Unit {
  self.as_view().set_pivot_x(pivot_x)
}

///|
/// The y location of the point around which the view is `#setRotation(float) rotated` and `#setScaleY(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#getPivotY()>
pub fn ExpandableListView::pivot_y(self : ExpandableListView) -> Float {
  self.as_view().pivot_y()
}

///|
/// Sets the y location of the point around which the view is `#setRotation(float) rotated` and `#setScaleY(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#setPivotY(float)>
pub fn ExpandableListView::set_pivot_y(
  self : ExpandableListView,
  pivot_y : Float,
) -> Unit {
  self.as_view().set_pivot_y(pivot_y)
}

///|
/// Returns whether or not a pivot has been set by a call to `#setPivotX(float)` or `#setPivotY(float)`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isPivotSet()>
pub fn ExpandableListView::is_pivot_set(
  self : ExpandableListView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_pivot_set()
}

///|
/// Clears any pivot previously set by a call to `#setPivotX(float)` or `#setPivotY(float)`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#resetPivot()>
pub fn ExpandableListView::reset_pivot(
  self : ExpandableListView,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().reset_pivot()
}

///|
/// The opacity of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getAlpha()>
pub fn ExpandableListView::alpha(self : ExpandableListView) -> Float {
  self.as_view().alpha()
}

///|
/// Sets the behavior for overlapping rendering for this view (see #hasOverlappingRendering()} for more details on this behavior).
/// Docs: <https://developer.android.com/reference/android/view/View#forceHasOverlappingRendering(boolean)>
pub fn ExpandableListView::force_has_overlapping_rendering(
  self : ExpandableListView,
  has_overlapping_rendering : Bool,
) -> Unit {
  self.as_view().force_has_overlapping_rendering(has_overlapping_rendering)
}

///|
/// Returns the value for overlapping rendering that is used internally.
/// Docs: <https://developer.android.com/reference/android/view/View#getHasOverlappingRendering()>
pub fn ExpandableListView::get_has_overlapping_rendering(
  self : ExpandableListView,
) -> Bool {
  self.as_view().get_has_overlapping_rendering()
}

///|
/// Returns whether this View has content which overlaps.
/// Docs: <https://developer.android.com/reference/android/view/View#hasOverlappingRendering()>
pub fn ExpandableListView::has_overlapping_rendering(
  self : ExpandableListView,
) -> Bool {
  self.as_view().has_overlapping_rendering()
}

///|
/// Sets the opacity of the view to a value from 0 to 1, where 0 means the view is completely transparent and 1 means the view is completely opaque.
/// Docs: <https://developer.android.com/reference/android/view/View#setAlpha(float)>
pub fn ExpandableListView::set_alpha(
  self : ExpandableListView,
  alpha : Float,
) -> Unit {
  self.as_view().set_alpha(alpha)
}

///|
/// This property is intended only for use by the Fade transition, which animates it to produce a visual translucency that does not side-effect (or get affected by) the real alpha property.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionAlpha(float)>
pub fn ExpandableListView::set_transition_alpha(
  self : ExpandableListView,
  alpha : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_transition_alpha(alpha)
}

///|
/// This property is intended only for use by the Fade transition, which animates it to produce a visual translucency that does not side-effect (or get affected by) the real alpha property.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getTransitionAlpha()>
pub fn ExpandableListView::transition_alpha(
  self : ExpandableListView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().transition_alpha()
}

///|
/// Sets whether or not to allow force dark to apply to this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setForceDarkAllowed(boolean)>
pub fn ExpandableListView::set_force_dark_allowed(
  self : ExpandableListView,
  allow : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_force_dark_allowed(allow)
}

///|
/// See `#setForceDarkAllowed(boolean)`
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isForceDarkAllowed()>
pub fn ExpandableListView::is_force_dark_allowed(
  self : ExpandableListView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_force_dark_allowed()
}

///|
/// Top position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getTop()>
pub fn ExpandableListView::top(self : ExpandableListView) -> Int32 {
  self.as_view().top()
}

///|
/// Sets the top position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setTop(int)>
pub fn ExpandableListView::set_top(
  self : ExpandableListView,
  top : Int32,
) -> Unit {
  self.as_view().set_top(top)
}

///|
/// Bottom position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getBottom()>
pub fn ExpandableListView::bottom(self : ExpandableListView) -> Int32 {
  self.as_view().bottom()
}

///|
/// True if this view has changed since the last time being drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#isDirty()>
pub fn ExpandableListView::is_dirty(self : ExpandableListView) -> Bool {
  self.as_view().is_dirty()
}

///|
/// Sets the bottom position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setBottom(int)>
pub fn ExpandableListView::set_bottom(
  self : ExpandableListView,
  bottom : Int32,
) -> Unit {
  self.as_view().set_bottom(bottom)
}

///|
/// Left position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getLeft()>
pub fn ExpandableListView::left(self : ExpandableListView) -> Int32 {
  self.as_view().left()
}

///|
/// Sets the left position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setLeft(int)>
pub fn ExpandableListView::set_left(
  self : ExpandableListView,
  left : Int32,
) -> Unit {
  self.as_view().set_left(left)
}

///|
/// Right position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getRight()>
pub fn ExpandableListView::right(self : ExpandableListView) -> Int32 {
  self.as_view().right()
}

///|
/// Sets the right position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setRight(int)>
pub fn ExpandableListView::set_right(
  self : ExpandableListView,
  right : Int32,
) -> Unit {
  self.as_view().set_right(right)
}

///|
/// The visual x position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getX()>
pub fn ExpandableListView::x(self : ExpandableListView) -> Float {
  self.as_view().x()
}

///|
/// Sets the visual x position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setX(float)>
pub fn ExpandableListView::set_x(self : ExpandableListView, x : Float) -> Unit {
  self.as_view().set_x(x)
}

///|
/// The visual y position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getY()>
pub fn ExpandableListView::y(self : ExpandableListView) -> Float {
  self.as_view().y()
}

///|
/// Sets the visual y position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setY(float)>
pub fn ExpandableListView::set_y(self : ExpandableListView, y : Float) -> Unit {
  self.as_view().set_y(y)
}

///|
/// The visual z position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getZ()>
pub fn ExpandableListView::z(self : ExpandableListView) -> Float {
  self.as_view().z()
}

///|
/// Sets the visual z position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setZ(float)>
pub fn ExpandableListView::set_z(self : ExpandableListView, z : Float) -> Unit {
  self.as_view().set_z(z)
}

///|
/// The base elevation of this view relative to its parent, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getElevation()>
pub fn ExpandableListView::elevation(self : ExpandableListView) -> Float {
  self.as_view().elevation()
}

///|
/// Sets the base elevation of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setElevation(float)>
pub fn ExpandableListView::set_elevation(
  self : ExpandableListView,
  elevation : Float,
) -> Unit {
  self.as_view().set_elevation(elevation)
}

///|
/// The horizontal location of this view relative to its `#getLeft() left` position.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationX()>
pub fn ExpandableListView::translation_x(self : ExpandableListView) -> Float {
  self.as_view().translation_x()
}

///|
/// Sets the horizontal location of this view relative to its `#getLeft() left` position.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationX(float)>
pub fn ExpandableListView::set_translation_x(
  self : ExpandableListView,
  translation_x : Float,
) -> Unit {
  self.as_view().set_translation_x(translation_x)
}

///|
/// The vertical location of this view relative to its `#getTop() top` position.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationY()>
pub fn ExpandableListView::translation_y(self : ExpandableListView) -> Float {
  self.as_view().translation_y()
}

///|
/// Sets the vertical location of this view relative to its `#getTop() top` position.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationY(float)>
pub fn ExpandableListView::set_translation_y(
  self : ExpandableListView,
  translation_y : Float,
) -> Unit {
  self.as_view().set_translation_y(translation_y)
}

///|
/// The depth location of this view relative to its `#getElevation() elevation`.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationZ()>
pub fn ExpandableListView::translation_z(self : ExpandableListView) -> Float {
  self.as_view().translation_z()
}

///|
/// Sets the depth location of this view relative to its `#getElevation() elevation`.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationZ(float)>
pub fn ExpandableListView::set_translation_z(
  self : ExpandableListView,
  translation_z : Float,
) -> Unit {
  self.as_view().set_translation_z(translation_z)
}

///|
/// Changes the transformation matrix on the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAnimationMatrix(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] ExpandableListView::set_animation_matrix(
  self : ExpandableListView,
  matrix : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_animation_matrix(matrix)
}

///|
/// Return the current transformation matrix of the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAnimationMatrix()>
pub fn ExpandableListView::animation_matrix(
  self : ExpandableListView,
) -> @AndroidGraphics.Matrix? raise @JniRuntime.JniError {
  self.as_view().animation_matrix()
}

///|
/// Returns whether the Outline should be used to clip the contents of the View.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipToOutline()>
pub fn ExpandableListView::clip_to_outline(self : ExpandableListView) -> Bool {
  self.as_view().clip_to_outline()
}

///|
/// Sets whether the View's Outline should be used to clip the contents of the View.
/// Docs: <https://developer.android.com/reference/android/view/View#setClipToOutline(boolean)>
pub fn ExpandableListView::set_clip_to_outline(
  self : ExpandableListView,
  clip_to_outline : Bool,
) -> Unit {
  self.as_view().set_clip_to_outline(clip_to_outline)
}

///|
/// Sets the `ViewOutlineProvider` of the view, which generates the Outline that defines the shape of the shadow it casts, and enables outline clipping.
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineProvider(android.view.ViewOutlineProvider)>
pub fn[T : @AndroidView.IsViewOutlineProvider] ExpandableListView::set_outline_provider(
  self : ExpandableListView,
  provider : T,
) -> Unit {
  self.as_view().set_outline_provider(provider)
}

///|
/// Returns the current `ViewOutlineProvider` of the view, which generates the Outline that defines the shape of the shadow it casts, and enables outline clipping.
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineProvider()>
pub fn ExpandableListView::outline_provider(
  self : ExpandableListView,
) -> @AndroidView.ViewOutlineProvider? {
  self.as_view().outline_provider()
}

///|
/// Called to rebuild this View's Outline from its `ViewOutlineProvider outline provider`
/// Docs: <https://developer.android.com/reference/android/view/View#invalidateOutline()>
pub fn ExpandableListView::invalidate_outline(
  self : ExpandableListView,
) -> Unit {
  self.as_view().invalidate_outline()
}

///|
/// Sets the color of the spot shadow that is drawn when the view has a positive Z or elevation value.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineSpotShadowColor(int)>
pub fn ExpandableListView::set_outline_spot_shadow_color(
  self : ExpandableListView,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_outline_spot_shadow_color(color)
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineSpotShadowColor()>
pub fn ExpandableListView::outline_spot_shadow_color(
  self : ExpandableListView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().outline_spot_shadow_color()
}

///|
/// Sets the color of the ambient shadow that is drawn when the view has a positive Z or elevation value.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineAmbientShadowColor(int)>
pub fn ExpandableListView::set_outline_ambient_shadow_color(
  self : ExpandableListView,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_outline_ambient_shadow_color(color)
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineAmbientShadowColor()>
pub fn ExpandableListView::outline_ambient_shadow_color(
  self : ExpandableListView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().outline_ambient_shadow_color()
}

///|
/// Hit rectangle in parent's coordinates
/// Docs: <https://developer.android.com/reference/android/view/View#getHitRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ExpandableListView::get_hit_rect(
  self : ExpandableListView,
  out_rect : T,
) -> Unit {
  self.as_view().get_hit_rect(out_rect)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view in the coordinate space of the view's root view.
/// Docs: <https://developer.android.com/reference/android/view/View#getGlobalVisibleRect(android.graphics.Rect,%20android.graphics.Point)>
pub fn[T0 : @AndroidGraphics.IsRect, T1 : @AndroidGraphics.IsPoint] ExpandableListView::get_global_visible_rect_point(
  self : ExpandableListView,
  r : T0,
  global_offset : T1,
) -> Bool {
  self.as_view().get_global_visible_rect_point(r, global_offset)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view in the coordinate space of the view's root view.
/// Docs: <https://developer.android.com/reference/android/view/View#getGlobalVisibleRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ExpandableListView::get_global_visible_rect(
  self : ExpandableListView,
  r : T,
) -> Bool {
  self.as_view().get_global_visible_rect(r)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view relative to the top left corner of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocalVisibleRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ExpandableListView::get_local_visible_rect(
  self : ExpandableListView,
  r : T,
) -> Bool {
  self.as_view().get_local_visible_rect(r)
}

///|
/// Offset this view's vertical location by the specified number of pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#offsetTopAndBottom(int)>
pub fn ExpandableListView::offset_top_and_bottom(
  self : ExpandableListView,
  offset : Int32,
) -> Unit {
  self.as_view().offset_top_and_bottom(offset)
}

///|
/// Offset this view's horizontal location by the specified amount of pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#offsetLeftAndRight(int)>
pub fn ExpandableListView::offset_left_and_right(
  self : ExpandableListView,
  offset : Int32,
) -> Unit {
  self.as_view().offset_left_and_right(offset)
}

///|
/// Get the LayoutParams associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLayoutParams()>
pub fn ExpandableListView::layout_params(
  self : ExpandableListView,
) -> @AndroidView.ViewGroup_LayoutParams? {
  self.as_view().layout_params()
}

///|
/// Set the layout parameters associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] ExpandableListView::set_layout_params(
  self : ExpandableListView,
  params : T,
) -> Unit {
  self.as_view().set_layout_params(params)
}

///|
/// Set the scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#scrollTo(int,%20int)>
pub fn ExpandableListView::scroll_to(
  self : ExpandableListView,
  x : Int32,
  y : Int32,
) -> Unit {
  self.as_view().scroll_to(x, y)
}

///|
/// Move the scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#scrollBy(int,%20int)>
pub fn ExpandableListView::scroll_by(
  self : ExpandableListView,
  x : Int32,
  y : Int32,
) -> Unit {
  self.as_view().scroll_by(x, y)
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars()>
pub fn ExpandableListView::awaken_scroll_bars(
  self : ExpandableListView,
) -> Bool {
  self.as_view().awaken_scroll_bars()
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars(int)>
pub fn ExpandableListView::awaken_scroll_bars_int(
  self : ExpandableListView,
  start_delay : Int32,
) -> Bool {
  self.as_view().awaken_scroll_bars_int(start_delay)
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars(int,%20boolean)>
pub fn ExpandableListView::awaken_scroll_bars_int_bool(
  self : ExpandableListView,
  start_delay : Int32,
  invalidate : Bool,
) -> Bool {
  self.as_view().awaken_scroll_bars_int_bool(start_delay, invalidate)
}

///|
/// Mark the area defined by dirty as needing to be drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidate(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ExpandableListView::invalidate_rect(
  self : ExpandableListView,
  dirty : T,
) -> Unit {
  self.as_view().invalidate_rect(dirty)
}

///|
/// Mark the area defined by the rect (l,t,r,b) as needing to be drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidate(int,%20int,%20int,%20int)>
pub fn ExpandableListView::invalidate_int_int_int_int(
  self : ExpandableListView,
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
pub fn ExpandableListView::invalidate(self : ExpandableListView) -> Unit {
  self.as_view().invalidate()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getHandler()>
pub fn ExpandableListView::handler(
  self : ExpandableListView,
) -> @AndroidOs.Handler? {
  self.as_view().handler()
}

///|
/// Causes the Runnable to be added to the message queue.
/// Docs: <https://developer.android.com/reference/android/view/View#post(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] ExpandableListView::post(
  self : ExpandableListView,
  action : T,
) -> Bool {
  self.as_view().post(action)
}

///|
/// Causes the Runnable to be added to the message queue, to be run after the specified amount of time elapses.
/// Docs: <https://developer.android.com/reference/android/view/View#postDelayed(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] ExpandableListView::post_delayed(
  self : ExpandableListView,
  action : T,
  delay_millis : Int64,
) -> Bool {
  self.as_view().post_delayed(action, delay_millis)
}

///|
/// Causes the Runnable to execute on the next animation time step.
/// Docs: <https://developer.android.com/reference/android/view/View#postOnAnimation(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] ExpandableListView::post_on_animation(
  self : ExpandableListView,
  action : T,
) -> Unit {
  self.as_view().post_on_animation(action)
}

///|
/// Causes the Runnable to execute on the next animation time step, after the specified amount of time elapses.
/// Docs: <https://developer.android.com/reference/android/view/View#postOnAnimationDelayed(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] ExpandableListView::post_on_animation_delayed(
  self : ExpandableListView,
  action : T,
  delay_millis : Int64,
) -> Unit {
  self.as_view().post_on_animation_delayed(action, delay_millis)
}

///|
/// Removes the specified Runnable from the message queue.
/// Docs: <https://developer.android.com/reference/android/view/View#removeCallbacks(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] ExpandableListView::remove_callbacks(
  self : ExpandableListView,
  action : T,
) -> Bool {
  self.as_view().remove_callbacks(action)
}

///|
/// Cause an invalidate to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidate()>
pub fn ExpandableListView::post_invalidate(self : ExpandableListView) -> Unit {
  self.as_view().post_invalidate()
}

///|
/// Cause an invalidate of the specified area to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidate(int,%20int,%20int,%20int)>
pub fn ExpandableListView::post_invalidate_int_int_int_int(
  self : ExpandableListView,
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
pub fn ExpandableListView::post_invalidate_delayed(
  self : ExpandableListView,
  delay_milliseconds : Int64,
) -> Unit {
  self.as_view().post_invalidate_delayed(delay_milliseconds)
}

///|
/// Cause an invalidate of the specified area to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateDelayed(long,%20int,%20int,%20int,%20int)>
pub fn ExpandableListView::post_invalidate_delayed_int_int_int_int(
  self : ExpandableListView,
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
pub fn ExpandableListView::post_invalidate_on_animation(
  self : ExpandableListView,
) -> Unit {
  self.as_view().post_invalidate_on_animation()
}

///|
/// Cause an invalidate of the specified area to happen on the next animation time step, typically the next display frame.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateOnAnimation(int,%20int,%20int,%20int)>
pub fn ExpandableListView::post_invalidate_on_animation_int_int_int_int(
  self : ExpandableListView,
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
pub fn ExpandableListView::compute_scroll(self : ExpandableListView) -> Unit {
  self.as_view().compute_scroll()
}

///|
/// Indicate whether the horizontal edges are faded when the view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#isHorizontalFadingEdgeEnabled()>
pub fn ExpandableListView::is_horizontal_fading_edge_enabled(
  self : ExpandableListView,
) -> Bool {
  self.as_view().is_horizontal_fading_edge_enabled()
}

///|
/// Define whether the horizontal edges should be faded when this view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalFadingEdgeEnabled(boolean)>
pub fn ExpandableListView::set_horizontal_fading_edge_enabled(
  self : ExpandableListView,
  horizontal_fading_edge_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_horizontal_fading_edge_enabled(horizontal_fading_edge_enabled)
}

///|
/// Indicate whether the vertical edges are faded when the view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#isVerticalFadingEdgeEnabled()>
pub fn ExpandableListView::is_vertical_fading_edge_enabled(
  self : ExpandableListView,
) -> Bool {
  self.as_view().is_vertical_fading_edge_enabled()
}

///|
/// Define whether the vertical edges should be faded when this view is scrolled vertically.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalFadingEdgeEnabled(boolean)>
pub fn ExpandableListView::set_vertical_fading_edge_enabled(
  self : ExpandableListView,
  vertical_fading_edge_enabled : Bool,
) -> Unit {
  self.as_view().set_vertical_fading_edge_enabled(vertical_fading_edge_enabled)
}

///|
/// Returns the strength, or intensity, of the left faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getLeftFadingEdgeStrength()>
pub fn ExpandableListView::left_fading_edge_strength(
  self : ExpandableListView,
) -> Float {
  self.as_view().left_fading_edge_strength()
}

///|
/// Returns the strength, or intensity, of the right faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getRightFadingEdgeStrength()>
pub fn ExpandableListView::right_fading_edge_strength(
  self : ExpandableListView,
) -> Float {
  self.as_view().right_fading_edge_strength()
}

///|
/// Indicate whether the horizontal scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isHorizontalScrollBarEnabled()>
pub fn ExpandableListView::is_horizontal_scroll_bar_enabled(
  self : ExpandableListView,
) -> Bool {
  self.as_view().is_horizontal_scroll_bar_enabled()
}

///|
/// Define whether the horizontal scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollBarEnabled(boolean)>
pub fn ExpandableListView::set_horizontal_scroll_bar_enabled(
  self : ExpandableListView,
  horizontal_scroll_bar_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_horizontal_scroll_bar_enabled(horizontal_scroll_bar_enabled)
}

///|
/// Indicate whether the vertical scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isVerticalScrollBarEnabled()>
pub fn ExpandableListView::is_vertical_scroll_bar_enabled(
  self : ExpandableListView,
) -> Bool {
  self.as_view().is_vertical_scroll_bar_enabled()
}

///|
/// Define whether the vertical scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollBarEnabled(boolean)>
pub fn ExpandableListView::set_vertical_scroll_bar_enabled(
  self : ExpandableListView,
  vertical_scroll_bar_enabled : Bool,
) -> Unit {
  self.as_view().set_vertical_scroll_bar_enabled(vertical_scroll_bar_enabled)
}

///|
/// Define whether scrollbars will fade when the view is not scrolling.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollbarFadingEnabled(boolean)>
pub fn ExpandableListView::set_scrollbar_fading_enabled(
  self : ExpandableListView,
  fade_scrollbars : Bool,
) -> Unit {
  self.as_view().set_scrollbar_fading_enabled(fade_scrollbars)
}

///|
/// Returns true if scrollbars will fade when this view is not scrolling
/// Docs: <https://developer.android.com/reference/android/view/View#isScrollbarFadingEnabled()>
pub fn ExpandableListView::is_scrollbar_fading_enabled(
  self : ExpandableListView,
) -> Bool {
  self.as_view().is_scrollbar_fading_enabled()
}

///|
/// Returns the delay before scrollbars fade.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarDefaultDelayBeforeFade()>
pub fn ExpandableListView::scroll_bar_default_delay_before_fade(
  self : ExpandableListView,
) -> Int32 {
  self.as_view().scroll_bar_default_delay_before_fade()
}

///|
/// Define the delay before scrollbars fade.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarDefaultDelayBeforeFade(int)>
pub fn ExpandableListView::set_scroll_bar_default_delay_before_fade(
  self : ExpandableListView,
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
pub fn ExpandableListView::scroll_bar_fade_duration(
  self : ExpandableListView,
) -> Int32 {
  self.as_view().scroll_bar_fade_duration()
}

///|
/// Define the scrollbar fade duration.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarFadeDuration(int)>
pub fn ExpandableListView::set_scroll_bar_fade_duration(
  self : ExpandableListView,
  scroll_bar_fade_duration : Int32,
) -> Unit {
  self.as_view().set_scroll_bar_fade_duration(scroll_bar_fade_duration)
}

///|
/// Returns the scrollbar size.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarSize()>
pub fn ExpandableListView::scroll_bar_size(self : ExpandableListView) -> Int32 {
  self.as_view().scroll_bar_size()
}

///|
/// Define the scrollbar size.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarSize(int)>
pub fn ExpandableListView::set_scroll_bar_size(
  self : ExpandableListView,
  scroll_bar_size : Int32,
) -> Unit {
  self.as_view().set_scroll_bar_size(scroll_bar_size)
}

///|
/// Returns the current scrollbar style.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarStyle()>
pub fn ExpandableListView::scroll_bar_style(self : ExpandableListView) -> Int32 {
  self.as_view().scroll_bar_style()
}

///|
/// Compute the horizontal range that the horizontal scrollbar represents.
/// Docs: <https://developer.android.com/reference/android/view/View#computeHorizontalScrollRange()>
pub fn ExpandableListView::compute_horizontal_scroll_range(
  self : ExpandableListView,
) -> Int32 {
  self.as_view().compute_horizontal_scroll_range()
}

///|
/// Compute the horizontal offset of the horizontal scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeHorizontalScrollOffset()>
pub fn ExpandableListView::compute_horizontal_scroll_offset(
  self : ExpandableListView,
) -> Int32 {
  self.as_view().compute_horizontal_scroll_offset()
}

///|
/// Compute the horizontal extent of the horizontal scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeHorizontalScrollExtent()>
pub fn ExpandableListView::compute_horizontal_scroll_extent(
  self : ExpandableListView,
) -> Int32 {
  self.as_view().compute_horizontal_scroll_extent()
}

///|
/// Check if this view can be scrolled horizontally in a certain direction.
/// Docs: <https://developer.android.com/reference/android/view/View#canScrollHorizontally(int)>
pub fn ExpandableListView::can_scroll_horizontally(
  self : ExpandableListView,
  direction : Int32,
) -> Bool {
  self.as_view().can_scroll_horizontally(direction)
}

///|
/// Check if this view can be scrolled vertically in a certain direction.
/// Docs: <https://developer.android.com/reference/android/view/View#canScrollVertically(int)>
pub fn ExpandableListView::can_scroll_vertically(
  self : ExpandableListView,
  direction : Int32,
) -> Bool {
  self.as_view().can_scroll_vertically(direction)
}

///|
/// Request the drawing of the horizontal and the vertical scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#onDrawScrollBars(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] ExpandableListView::on_draw_scroll_bars(
  self : ExpandableListView,
  canvas : T,
) -> Unit {
  self.as_view().on_draw_scroll_bars(canvas)
}

///|
/// Implement this to do your drawing.
/// Docs: <https://developer.android.com/reference/android/view/View#onDraw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] ExpandableListView::on_draw(
  self : ExpandableListView,
  canvas : T,
) -> Unit {
  self.as_view().on_draw(canvas)
}

///|
/// This method is called whenever the state of the screen this view is attached to changes.
/// Docs: <https://developer.android.com/reference/android/view/View#onScreenStateChanged(int)>
pub fn ExpandableListView::on_screen_state_changed(
  self : ExpandableListView,
  screen_state : Int32,
) -> Unit {
  self.as_view().on_screen_state_changed(screen_state)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowAttachCount()>
pub fn ExpandableListView::window_attach_count(
  self : ExpandableListView,
) -> Int32 {
  self.as_view().window_attach_count()
}

///|
/// Retrieve a unique token identifying the window this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowToken()>
pub fn ExpandableListView::window_token(
  self : ExpandableListView,
) -> @AndroidOs.IBinder? {
  self.as_view().window_token()
}

///|
/// Retrieve the `WindowId` for the window this view is currently attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowId()>
pub fn ExpandableListView::window_id(
  self : ExpandableListView,
) -> @AndroidView.WindowId? {
  self.as_view().window_id()
}

///|
/// Retrieve a unique token identifying the top-level "real" window of the window that this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getApplicationWindowToken()>
pub fn ExpandableListView::application_window_token(
  self : ExpandableListView,
) -> @AndroidOs.IBinder? {
  self.as_view().application_window_token()
}

///|
/// Gets the logical display to which the view's window has been attached.
/// Docs: <https://developer.android.com/reference/android/view/View#getDisplay()>
pub fn ExpandableListView::display(
  self : ExpandableListView,
) -> @AndroidView.Display? {
  self.as_view().display()
}

///|
/// Cancel any deferred high-level input events that were previously posted to the event queue.
/// Docs: <https://developer.android.com/reference/android/view/View#cancelPendingInputEvents()>
pub fn ExpandableListView::cancel_pending_input_events(
  self : ExpandableListView,
) -> Unit {
  self.as_view().cancel_pending_input_events()
}

///|
/// Store this view hierarchy's frozen state into the given container.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#saveHierarchyState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] ExpandableListView::save_hierarchy_state(
  self : ExpandableListView,
  container : T,
) -> Unit {
  self.as_view().save_hierarchy_state(container)
}

///|
/// Restore this view hierarchy's frozen state from the given container.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#restoreHierarchyState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] ExpandableListView::restore_hierarchy_state(
  self : ExpandableListView,
  container : T,
) -> Unit {
  self.as_view().restore_hierarchy_state(container)
}

///|
/// Return the time at which the drawing of the view hierarchy started.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingTime()>
pub fn ExpandableListView::drawing_time(self : ExpandableListView) -> Int64 {
  self.as_view().drawing_time()
}

///|
/// Enables or disables the duplication of the parent's state into this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setDuplicateParentStateEnabled(boolean)>
pub fn ExpandableListView::set_duplicate_parent_state_enabled(
  self : ExpandableListView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_duplicate_parent_state_enabled(enabled)
}

///|
/// Indicates whether this duplicates its drawable state from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#isDuplicateParentStateEnabled()>
pub fn ExpandableListView::is_duplicate_parent_state_enabled(
  self : ExpandableListView,
) -> Bool {
  self.as_view().is_duplicate_parent_state_enabled()
}

///|
/// Specifies the type of layer backing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayerType(int,%20android.graphics.Paint)>
pub fn[T : @AndroidGraphics.IsPaint] ExpandableListView::set_layer_type(
  self : ExpandableListView,
  layer_type : Int32,
  paint : T?,
) -> Unit {
  self.as_view().set_layer_type(layer_type, paint)
}

///|
/// Configure the `android.graphics.RenderEffect` to apply to this View.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setRenderEffect(android.graphics.RenderEffect)>
pub fn[T : @AndroidGraphics.IsRenderEffect] ExpandableListView::set_render_effect(
  self : ExpandableListView,
  render_effect : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_render_effect(render_effect)
}

///|
/// Updates the `Paint` object used with the current layer (used only if the current layer type is not set to `#LAYER_TYPE_NONE`).
/// Docs: <https://developer.android.com/reference/android/view/View#setLayerPaint(android.graphics.Paint)>
pub fn[T : @AndroidGraphics.IsPaint] ExpandableListView::set_layer_paint(
  self : ExpandableListView,
  paint : T?,
) -> Unit {
  self.as_view().set_layer_paint(paint)
}

///|
/// Indicates what type of layer is currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLayerType()>
pub fn ExpandableListView::layer_type(self : ExpandableListView) -> Int32 {
  self.as_view().layer_type()
}

///|
/// Forces this view's layer to be created and this view to be rendered into its layer.
/// Docs: <https://developer.android.com/reference/android/view/View#buildLayer()>
pub fn ExpandableListView::build_layer(self : ExpandableListView) -> Unit {
  self.as_view().build_layer()
}

///|
/// Enables or disables the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheEnabled(boolean)>
pub fn ExpandableListView::set_drawing_cache_enabled(
  self : ExpandableListView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_drawing_cache_enabled(enabled)
}

///|
/// Indicates whether the drawing cache is enabled for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isDrawingCacheEnabled()>
pub fn ExpandableListView::is_drawing_cache_enabled(
  self : ExpandableListView,
) -> Bool {
  self.as_view().is_drawing_cache_enabled()
}

///|
/// Calling this method is equivalent to calling getDrawingCache(false).
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCache()>
pub fn ExpandableListView::drawing_cache(
  self : ExpandableListView,
) -> @AndroidGraphics.Bitmap? {
  self.as_view().drawing_cache()
}

///|
/// Returns the bitmap in which this view drawing is cached.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCache(boolean)>
pub fn ExpandableListView::get_drawing_cache(
  self : ExpandableListView,
  auto_scale : Bool,
) -> @AndroidGraphics.Bitmap? {
  self.as_view().get_drawing_cache(auto_scale)
}

///|
/// Frees the resources used by the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#destroyDrawingCache()>
pub fn ExpandableListView::destroy_drawing_cache(
  self : ExpandableListView,
) -> Unit {
  self.as_view().destroy_drawing_cache()
}

///|
/// Setting a solid background color for the drawing cache's bitmaps will improve performance and memory usage.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheBackgroundColor(int)>
pub fn ExpandableListView::set_drawing_cache_background_color(
  self : ExpandableListView,
  color : Int32,
) -> Unit {
  self.as_view().set_drawing_cache_background_color(color)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCacheBackgroundColor()>
pub fn ExpandableListView::drawing_cache_background_color(
  self : ExpandableListView,
) -> Int32 {
  self.as_view().drawing_cache_background_color()
}

///|
/// Calling this method is equivalent to calling buildDrawingCache(false).
/// Docs: <https://developer.android.com/reference/android/view/View#buildDrawingCache()>
pub fn ExpandableListView::build_drawing_cache(
  self : ExpandableListView,
) -> Unit {
  self.as_view().build_drawing_cache()
}

///|
/// Forces the drawing cache to be built if the drawing cache is invalid.
/// Docs: <https://developer.android.com/reference/android/view/View#buildDrawingCache(boolean)>
pub fn ExpandableListView::build_drawing_cache_bool(
  self : ExpandableListView,
  auto_scale : Bool,
) -> Unit {
  self.as_view().build_drawing_cache_bool(auto_scale)
}

///|
/// Indicates whether this View is currently in edit mode.
/// Docs: <https://developer.android.com/reference/android/view/View#isInEditMode()>
pub fn ExpandableListView::is_in_edit_mode(self : ExpandableListView) -> Bool {
  self.as_view().is_in_edit_mode()
}

///|
/// Indicates whether this view is attached to a hardware accelerated window or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isHardwareAccelerated()>
pub fn ExpandableListView::is_hardware_accelerated(
  self : ExpandableListView,
) -> Bool {
  self.as_view().is_hardware_accelerated()
}

///|
/// Sets a rectangular area on this view to which the view will be clipped when it is drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#setClipBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ExpandableListView::set_clip_bounds(
  self : ExpandableListView,
  clip_bounds : T,
) -> Unit {
  self.as_view().set_clip_bounds(clip_bounds)
}

///|
/// Returns a copy of the current `#setClipBounds(Rect) clipBounds`.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipBounds()>
pub fn ExpandableListView::clip_bounds(
  self : ExpandableListView,
) -> @AndroidGraphics.Rect? {
  self.as_view().clip_bounds()
}

///|
/// Populates an output rectangle with the clip bounds of the view, returning `true` if successful or `false` if the view's clip bounds are `null`.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ExpandableListView::get_clip_bounds(
  self : ExpandableListView,
  out_rect : T,
) -> Bool {
  self.as_view().get_clip_bounds(out_rect)
}

///|
/// Assign a size and position to this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setLeftTopRightBottom(int,%20int,%20int,%20int)>
pub fn ExpandableListView::set_left_top_right_bottom(
  self : ExpandableListView,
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
pub fn ExpandableListView::resources(
  self : ExpandableListView,
) -> @AndroidContentRes.Resources {
  self.as_view().resources()
}

///|
/// Invalidates the specified Drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidateDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ExpandableListView::invalidate_drawable(
  self : ExpandableListView,
  drawable : T,
) -> Unit {
  self.as_view().invalidate_drawable(drawable)
}

///|
/// Schedules an action on a drawable to occur at a specified time.
/// Docs: <https://developer.android.com/reference/android/view/View#scheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable,%20long)>
pub fn[T0 : @AndroidGraphicsDrawable.IsDrawable, T1 : @JavaLang.IsRunnable] ExpandableListView::schedule_drawable(
  self : ExpandableListView,
  who : T0,
  what : T1,
  when : Int64,
) -> Unit {
  self.as_view().schedule_drawable(who, what, when)
}

///|
/// Cancels a scheduled action on a drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#unscheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable)>
pub fn[T0 : @AndroidGraphicsDrawable.IsDrawable, T1 : @JavaLang.IsRunnable] ExpandableListView::unschedule_drawable_runnable(
  self : ExpandableListView,
  who : T0,
  what : T1,
) -> Unit {
  self.as_view().unschedule_drawable_runnable(who, what)
}

///|
/// Unschedule any events associated with the given Drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#unscheduleDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ExpandableListView::unschedule_drawable(
  self : ExpandableListView,
  who : T,
) -> Unit {
  self.as_view().unschedule_drawable(who)
}

///|
/// This function is called whenever the view hotspot changes and needs to be propagated to drawables or child views managed by the view.
/// Docs: <https://developer.android.com/reference/android/view/View#drawableHotspotChanged(float,%20float)>
pub fn ExpandableListView::drawable_hotspot_changed(
  self : ExpandableListView,
  x : Float,
  y : Float,
) -> Unit {
  self.as_view().drawable_hotspot_changed(x, y)
}

///|
/// Call this to force a view to update its drawable state.
/// Docs: <https://developer.android.com/reference/android/view/View#refreshDrawableState()>
pub fn ExpandableListView::refresh_drawable_state(
  self : ExpandableListView,
) -> Unit {
  self.as_view().refresh_drawable_state()
}

///|
/// Return an array of resource IDs of the drawable states representing the current state of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawableState()>
pub fn ExpandableListView::drawable_state(
  self : ExpandableListView,
) -> @JniRuntime.JIntArray? {
  self.as_view().drawable_state()
}

///|
/// Sets the background color for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundColor(int)>
pub fn ExpandableListView::set_background_color(
  self : ExpandableListView,
  color : Int32,
) -> Unit {
  self.as_view().set_background_color(color)
}

///|
/// Set the background to a given resource.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundResource(int)>
pub fn ExpandableListView::set_background_resource(
  self : ExpandableListView,
  resid : Int32,
) -> Unit {
  self.as_view().set_background_resource(resid)
}

///|
/// Set the background to a given Drawable, or remove the background.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackground(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ExpandableListView::set_background(
  self : ExpandableListView,
  background : T,
) -> Unit {
  self.as_view().set_background(background)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ExpandableListView::set_background_drawable(
  self : ExpandableListView,
  background : T,
) -> Unit {
  self.as_view().set_background_drawable(background)
}

///|
/// Gets the background drawable
/// Docs: <https://developer.android.com/reference/android/view/View#getBackground()>
pub fn ExpandableListView::background(
  self : ExpandableListView,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_view().background()
}

///|
/// Applies a tint to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] ExpandableListView::set_background_tint_list(
  self : ExpandableListView,
  tint : T?,
) -> Unit {
  self.as_view().set_background_tint_list(tint)
}

///|
/// Return the tint applied to the background drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintList()>
pub fn ExpandableListView::background_tint_list(
  self : ExpandableListView,
) -> @AndroidContentRes.ColorStateList? {
  self.as_view().background_tint_list()
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setBackgroundTintList(ColorStateList)`} to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] ExpandableListView::set_background_tint_mode(
  self : ExpandableListView,
  tint_mode : T?,
) -> Unit {
  self.as_view().set_background_tint_mode(tint_mode)
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setBackgroundTintList(ColorStateList)`} to the background drawable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] ExpandableListView::set_background_tint_blend_mode(
  self : ExpandableListView,
  blend_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_background_tint_blend_mode(blend_mode)
}

///|
/// Return the blending mode used to apply the tint to the background drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintMode()>
pub fn ExpandableListView::background_tint_mode(
  self : ExpandableListView,
) -> @AndroidGraphics.PorterDuff_Mode? {
  self.as_view().background_tint_mode()
}

///|
/// Return the blending mode used to apply the tint to the background drawable, if specified.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintBlendMode()>
pub fn ExpandableListView::background_tint_blend_mode(
  self : ExpandableListView,
) -> @AndroidGraphics.BlendMode? raise @JniRuntime.JniError {
  self.as_view().background_tint_blend_mode()
}

///|
/// Returns the drawable used as the foreground of this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getForeground()>
pub fn ExpandableListView::foreground(
  self : ExpandableListView,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_view().foreground()
}

///|
/// Supply a Drawable that is to be rendered on top of all of the content in the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setForeground(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ExpandableListView::set_foreground(
  self : ExpandableListView,
  foreground : T,
) -> Unit {
  self.as_view().set_foreground(foreground)
}

///|
/// Describes how the foreground is positioned.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundGravity()>
pub fn ExpandableListView::foreground_gravity(
  self : ExpandableListView,
) -> Int32 {
  self.as_view().foreground_gravity()
}

///|
/// Describes how the foreground is positioned.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundGravity(int)>
pub fn ExpandableListView::set_foreground_gravity(
  self : ExpandableListView,
  gravity : Int32,
) -> Unit {
  self.as_view().set_foreground_gravity(gravity)
}

///|
/// Applies a tint to the foreground drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] ExpandableListView::set_foreground_tint_list(
  self : ExpandableListView,
  tint : T?,
) -> Unit {
  self.as_view().set_foreground_tint_list(tint)
}

///|
/// Return the tint applied to the foreground drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintList()>
pub fn ExpandableListView::foreground_tint_list(
  self : ExpandableListView,
) -> @AndroidContentRes.ColorStateList? {
  self.as_view().foreground_tint_list()
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setForegroundTintList(ColorStateList)`} to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] ExpandableListView::set_foreground_tint_mode(
  self : ExpandableListView,
  tint_mode : T?,
) -> Unit {
  self.as_view().set_foreground_tint_mode(tint_mode)
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setForegroundTintList(ColorStateList)`} to the background drawable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] ExpandableListView::set_foreground_tint_blend_mode(
  self : ExpandableListView,
  blend_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_foreground_tint_blend_mode(blend_mode)
}

///|
/// Return the blending mode used to apply the tint to the foreground drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintMode()>
pub fn ExpandableListView::foreground_tint_mode(
  self : ExpandableListView,
) -> @AndroidGraphics.PorterDuff_Mode? {
  self.as_view().foreground_tint_mode()
}

///|
/// Return the blending mode used to apply the tint to the foreground drawable, if specified.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintBlendMode()>
pub fn ExpandableListView::foreground_tint_blend_mode(
  self : ExpandableListView,
) -> @AndroidGraphics.BlendMode? raise @JniRuntime.JniError {
  self.as_view().foreground_tint_blend_mode()
}

///|
/// Draw any foreground content for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onDrawForeground(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] ExpandableListView::on_draw_foreground(
  self : ExpandableListView,
  canvas : T,
) -> Unit {
  self.as_view().on_draw_foreground(canvas)
}

///|
/// Sets the padding. The view may add on the space required to display the scrollbars, depending on the style and visibility of the scrollbars.
/// Docs: <https://developer.android.com/reference/android/view/View#setPadding(int,%20int,%20int,%20int)>
pub fn ExpandableListView::set_padding(
  self : ExpandableListView,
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
pub fn ExpandableListView::set_padding_relative(
  self : ExpandableListView,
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
pub fn ExpandableListView::source_layout_res_id(
  self : ExpandableListView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().source_layout_res_id()
}

///|
/// Returns the top padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingTop()>
pub fn ExpandableListView::padding_top(self : ExpandableListView) -> Int32 {
  self.as_view().padding_top()
}

///|
/// Returns the bottom padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingBottom()>
pub fn ExpandableListView::padding_bottom(self : ExpandableListView) -> Int32 {
  self.as_view().padding_bottom()
}

///|
/// Returns the left padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingLeft()>
pub fn ExpandableListView::padding_left(self : ExpandableListView) -> Int32 {
  self.as_view().padding_left()
}

///|
/// Returns the start padding of this view depending on its resolved layout direction.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingStart()>
pub fn ExpandableListView::padding_start(self : ExpandableListView) -> Int32 {
  self.as_view().padding_start()
}

///|
/// Returns the right padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingRight()>
pub fn ExpandableListView::padding_right(self : ExpandableListView) -> Int32 {
  self.as_view().padding_right()
}

///|
/// Returns the end padding of this view depending on its resolved layout direction.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingEnd()>
pub fn ExpandableListView::padding_end(self : ExpandableListView) -> Int32 {
  self.as_view().padding_end()
}

///|
/// Return if the padding has been set through relative values `#setPaddingRelative(int, int, int, int)` or through
/// Docs: <https://developer.android.com/reference/android/view/View#isPaddingRelative()>
pub fn ExpandableListView::is_padding_relative(
  self : ExpandableListView,
) -> Bool {
  self.as_view().is_padding_relative()
}

///|
/// Changes the selection state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setSelected(boolean)>
pub fn ExpandableListView::set_selected(
  self : ExpandableListView,
  selected : Bool,
) -> Unit {
  self.as_view().set_selected(selected)
}

///|
/// Indicates the selection state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isSelected()>
pub fn ExpandableListView::is_selected(self : ExpandableListView) -> Bool {
  self.as_view().is_selected()
}

///|
/// Changes the activated state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setActivated(boolean)>
pub fn ExpandableListView::set_activated(
  self : ExpandableListView,
  activated : Bool,
) -> Unit {
  self.as_view().set_activated(activated)
}

///|
/// Indicates the activation state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isActivated()>
pub fn ExpandableListView::is_activated(self : ExpandableListView) -> Bool {
  self.as_view().is_activated()
}

///|
/// Returns the ViewTreeObserver for this view's hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getViewTreeObserver()>
pub fn ExpandableListView::view_tree_observer(
  self : ExpandableListView,
) -> @AndroidView.ViewTreeObserver? {
  self.as_view().view_tree_observer()
}

///|
/// Finds the topmost view in the current view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getRootView()>
pub fn ExpandableListView::root_view(
  self : ExpandableListView,
) -> @AndroidView.View? {
  self.as_view().root_view()
}

///|
/// Modifies the input matrix such that it maps view-local coordinates to on-screen coordinates.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#transformMatrixToGlobal(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] ExpandableListView::transform_matrix_to_global(
  self : ExpandableListView,
  matrix : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().transform_matrix_to_global(matrix)
}

///|
/// Modifies the input matrix such that it maps on-screen coordinates to view-local coordinates.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#transformMatrixToLocal(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] ExpandableListView::transform_matrix_to_local(
  self : ExpandableListView,
  matrix : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().transform_matrix_to_local(matrix)
}

///|
/// Gets the coordinates of this view in the coordinate space of the device screen, irrespective of system decorations and whether the system is in multi-window mode.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationOnScreen(int[])>
pub fn ExpandableListView::get_location_on_screen(
  self : ExpandableListView,
  out_location : @JniRuntime.JIntArray,
) -> Unit {
  self.as_view().get_location_on_screen(out_location)
}

///|
/// Gets the coordinates of this view in the coordinate space of the window that contains the view, irrespective of system decorations.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationInWindow(int[])>
pub fn ExpandableListView::get_location_in_window(
  self : ExpandableListView,
  out_location : @JniRuntime.JIntArray,
) -> Unit {
  self.as_view().get_location_in_window(out_location)
}

///|
/// Finds the first descendant view with the given ID, the view itself if the ID matches `#getId()`, or `null` if the ID is invalid (< 0) or there is no matching view in the hierarchy.
/// signature: <T:Landroid/view/View;>(I)TT;
/// Docs: <https://developer.android.com/reference/android/view/View#findViewById(int)>
pub fn ExpandableListView::find_view_by_id(
  self : ExpandableListView,
  id : Int32,
) -> @AndroidView.View? {
  self.as_view().find_view_by_id(id)
}

///|
/// Finds the first descendant view with the given ID, the view itself if the ID matches `#getId()`, or throws an IllegalArgumentException if the ID is invalid or there is no matching view
/// signature: <T:Landroid/view/View;>(I)TT;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#requireViewById(int)>
pub fn ExpandableListView::require_view_by_id(
  self : ExpandableListView,
  id : Int32,
) -> @AndroidView.View raise @JniRuntime.JniError {
  self.as_view().require_view_by_id(id)
}

///|
/// Look for a child view with the given tag.
/// signature: <T:Landroid/view/View;>(Ljava/lang/Object;)TT;
/// Docs: <https://developer.android.com/reference/android/view/View#findViewWithTag(java.lang.Object)>
pub fn[W : @JavaLang.IsObject] ExpandableListView::find_view_with_tag(
  self : ExpandableListView,
  tag : W,
) -> @AndroidView.View? {
  self.as_view().find_view_with_tag(tag)
}

///|
/// Sets the identifier for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setId(int)>
pub fn ExpandableListView::set_id(
  self : ExpandableListView,
  id : Int32,
) -> Unit {
  self.as_view().set_id(id)
}

///|
/// Returns this view's identifier.
/// Docs: <https://developer.android.com/reference/android/view/View#getId()>
pub fn ExpandableListView::id(self : ExpandableListView) -> Int32 {
  self.as_view().id()
}

///|
/// Get the identifier used for this view by the drawing system.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getUniqueDrawingId()>
pub fn ExpandableListView::unique_drawing_id(
  self : ExpandableListView,
) -> Int64 raise @JniRuntime.JniError {
  self.as_view().unique_drawing_id()
}

///|
/// Returns this view's tag.
/// Docs: <https://developer.android.com/reference/android/view/View#getTag()>
pub fn ExpandableListView::tag(self : ExpandableListView) -> @JavaLang.Object? {
  self.as_view().tag()
}

///|
/// Sets the tag associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setTag(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ExpandableListView::set_tag(
  self : ExpandableListView,
  tag : T,
) -> Unit {
  self.as_view().set_tag(tag)
}

///|
/// Returns the tag associated with this view and the specified key.
/// Docs: <https://developer.android.com/reference/android/view/View#getTag(int)>
pub fn ExpandableListView::get_tag(
  self : ExpandableListView,
  key : Int32,
) -> @JavaLang.Object? {
  self.as_view().get_tag(key)
}

///|
/// Sets a tag associated with this view and a key.
/// Docs: <https://developer.android.com/reference/android/view/View#setTag(int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ExpandableListView::set_tag_int_object(
  self : ExpandableListView,
  key : Int32,
  tag : T,
) -> Unit {
  self.as_view().set_tag_int_object(key, tag)
}

///|
/// Return the offset of the widget's text baseline from the widget's top boundary.
/// Docs: <https://developer.android.com/reference/android/view/View#getBaseline()>
pub fn ExpandableListView::baseline(self : ExpandableListView) -> Int32 {
  self.as_view().baseline()
}

///|
/// Returns whether the view hierarchy is currently undergoing a layout pass.
/// Docs: <https://developer.android.com/reference/android/view/View#isInLayout()>
pub fn ExpandableListView::is_in_layout(self : ExpandableListView) -> Bool {
  self.as_view().is_in_layout()
}

///|
/// Forces this view to be laid out during the next layout pass.
/// Docs: <https://developer.android.com/reference/android/view/View#forceLayout()>
pub fn ExpandableListView::force_layout(self : ExpandableListView) -> Unit {
  self.as_view().force_layout()
}

///|
/// This is called to find out how big a view should be.
/// Docs: <https://developer.android.com/reference/android/view/View#measure(int,%20int)>
pub fn ExpandableListView::measure(
  self : ExpandableListView,
  width_measure_spec : Int32,
  height_measure_spec : Int32,
) -> Unit {
  self.as_view().measure(width_measure_spec, height_measure_spec)
}

///|
/// This method must be called by `#onMeasure(int, int)` to store the measured width and measured height.
/// Docs: <https://developer.android.com/reference/android/view/View#setMeasuredDimension(int,%20int)>
pub fn ExpandableListView::set_measured_dimension(
  self : ExpandableListView,
  measured_width : Int32,
  measured_height : Int32,
) -> Unit {
  self.as_view().set_measured_dimension(measured_width, measured_height)
}

///|
/// Returns the suggested minimum height that the view should use.
/// Docs: <https://developer.android.com/reference/android/view/View#getSuggestedMinimumHeight()>
pub fn ExpandableListView::suggested_minimum_height(
  self : ExpandableListView,
) -> Int32 {
  self.as_view().suggested_minimum_height()
}

///|
/// Returns the suggested minimum width that the view should use.
/// Docs: <https://developer.android.com/reference/android/view/View#getSuggestedMinimumWidth()>
pub fn ExpandableListView::suggested_minimum_width(
  self : ExpandableListView,
) -> Int32 {
  self.as_view().suggested_minimum_width()
}

///|
/// Returns the minimum height of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getMinimumHeight()>
pub fn ExpandableListView::minimum_height(self : ExpandableListView) -> Int32 {
  self.as_view().minimum_height()
}

///|
/// Sets the minimum height of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setMinimumHeight(int)>
pub fn ExpandableListView::set_minimum_height(
  self : ExpandableListView,
  min_height : Int32,
) -> Unit {
  self.as_view().set_minimum_height(min_height)
}

///|
/// Returns the minimum width of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getMinimumWidth()>
pub fn ExpandableListView::minimum_width(self : ExpandableListView) -> Int32 {
  self.as_view().minimum_width()
}

///|
/// Sets the minimum width of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setMinimumWidth(int)>
pub fn ExpandableListView::set_minimum_width(
  self : ExpandableListView,
  min_width : Int32,
) -> Unit {
  self.as_view().set_minimum_width(min_width)
}

///|
/// Cancels any animations for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#clearAnimation()>
pub fn ExpandableListView::clear_animation(self : ExpandableListView) -> Unit {
  self.as_view().clear_animation()
}

///|
/// Invoked by a parent ViewGroup to notify the start of the animation currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onAnimationStart()>
pub fn ExpandableListView::on_animation_start(
  self : ExpandableListView,
) -> Unit {
  self.as_view().on_animation_start()
}

///|
/// Invoked by a parent ViewGroup to notify the end of the animation currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onAnimationEnd()>
pub fn ExpandableListView::on_animation_end(self : ExpandableListView) -> Unit {
  self.as_view().on_animation_end()
}

///|
/// Invoked if there is a Transform that involves alpha.
/// Docs: <https://developer.android.com/reference/android/view/View#onSetAlpha(int)>
pub fn ExpandableListView::on_set_alpha(
  self : ExpandableListView,
  alpha : Int32,
) -> Bool {
  self.as_view().on_set_alpha(alpha)
}

///|
/// Play a sound effect for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#playSoundEffect(int)>
pub fn ExpandableListView::play_sound_effect(
  self : ExpandableListView,
  sound_constant : Int32,
) -> Unit {
  self.as_view().play_sound_effect(sound_constant)
}

///|
/// BZZZTT!!1!
/// Docs: <https://developer.android.com/reference/android/view/View#performHapticFeedback(int)>
pub fn ExpandableListView::perform_haptic_feedback(
  self : ExpandableListView,
  feedback_constant : Int32,
) -> Bool {
  self.as_view().perform_haptic_feedback(feedback_constant)
}

///|
/// BZZZTT!!1!
/// Docs: <https://developer.android.com/reference/android/view/View#performHapticFeedback(int,%20int)>
pub fn ExpandableListView::perform_haptic_feedback_int(
  self : ExpandableListView,
  feedback_constant : Int32,
  flags : Int32,
) -> Bool {
  self.as_view().perform_haptic_feedback_int(feedback_constant, flags)
}

///|
/// Request that the visibility of the status bar or other screen/window decorations be changed.
/// Docs: <https://developer.android.com/reference/android/view/View#setSystemUiVisibility(int)>
pub fn ExpandableListView::set_system_ui_visibility(
  self : ExpandableListView,
  visibility : Int32,
) -> Unit {
  self.as_view().set_system_ui_visibility(visibility)
}

///|
/// Returns the last `#setSystemUiVisibility(int)` that this view has requested.
/// Docs: <https://developer.android.com/reference/android/view/View#getSystemUiVisibility()>
pub fn ExpandableListView::system_ui_visibility(
  self : ExpandableListView,
) -> Int32 {
  self.as_view().system_ui_visibility()
}

///|
/// Returns the current system UI visibility that is currently set for the entire window.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowSystemUiVisibility()>
pub fn ExpandableListView::window_system_ui_visibility(
  self : ExpandableListView,
) -> Int32 {
  self.as_view().window_system_ui_visibility()
}

///|
/// Override to find out when the window's requested system UI visibility has changed, that is the value returned by `#getWindowSystemUiVisibility()`.
/// Docs: <https://developer.android.com/reference/android/view/View#onWindowSystemUiVisibilityChanged(int)>
pub fn ExpandableListView::on_window_system_ui_visibility_changed(
  self : ExpandableListView,
  visible : Int32,
) -> Unit {
  self.as_view().on_window_system_ui_visibility_changed(visible)
}

///|
/// Set a listener to receive callbacks when the visibility of the system bar changes.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnSystemUiVisibilityChangeListener(android.view.View.OnSystemUiVisibilityChangeListener)>
pub fn[T : @AndroidView.IsView_OnSystemUiVisibilityChangeListener] ExpandableListView::set_on_system_ui_visibility_change_listener(
  self : ExpandableListView,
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
] ExpandableListView::start_drag(
  self : ExpandableListView,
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
] ExpandableListView::start_drag_and_drop(
  self : ExpandableListView,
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
pub fn ExpandableListView::cancel_drag_and_drop(
  self : ExpandableListView,
) -> Unit {
  self.as_view().cancel_drag_and_drop()
}

///|
/// Updates the drag shadow for the ongoing drag and drop operation.
/// Docs: <https://developer.android.com/reference/android/view/View#updateDragShadow(android.view.View.DragShadowBuilder)>
pub fn[T : @AndroidView.IsView_DragShadowBuilder] ExpandableListView::update_drag_shadow(
  self : ExpandableListView,
  shadow_builder : T,
) -> Unit {
  self.as_view().update_drag_shadow(shadow_builder)
}

///|
/// Handles drag events sent by the system following a call to `android.view.View#startDragAndDrop(ClipData,DragShadowBuilder,Object,int)` startDragAndDrop()}.
/// Docs: <https://developer.android.com/reference/android/view/View#onDragEvent(android.view.DragEvent)>
pub fn[T : @AndroidView.IsDragEvent] ExpandableListView::on_drag_event(
  self : ExpandableListView,
  event : T,
) -> Bool {
  self.as_view().on_drag_event(event)
}

///|
/// Scroll the view with standard behavior for scrolling beyond the normal content boundaries.
/// Docs: <https://developer.android.com/reference/android/view/View#overScrollBy(int,%20int,%20int,%20int,%20int,%20int,%20int,%20int,%20boolean)>
pub fn ExpandableListView::over_scroll_by(
  self : ExpandableListView,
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
pub fn ExpandableListView::over_scroll_mode(self : ExpandableListView) -> Int32 {
  self.as_view().over_scroll_mode()
}

///|
/// Set the over-scroll mode for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOverScrollMode(int)>
pub fn ExpandableListView::set_over_scroll_mode(
  self : ExpandableListView,
  over_scroll_mode : Int32,
) -> Unit {
  self.as_view().set_over_scroll_mode(over_scroll_mode)
}

///|
/// Enable or disable nested scrolling for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setNestedScrollingEnabled(boolean)>
pub fn ExpandableListView::set_nested_scrolling_enabled(
  self : ExpandableListView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_nested_scrolling_enabled(enabled)
}

///|
/// Returns true if nested scrolling is enabled for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isNestedScrollingEnabled()>
pub fn ExpandableListView::is_nested_scrolling_enabled(
  self : ExpandableListView,
) -> Bool {
  self.as_view().is_nested_scrolling_enabled()
}

///|
/// Begin a nestable scroll operation along the given axes.
/// Docs: <https://developer.android.com/reference/android/view/View#startNestedScroll(int)>
pub fn ExpandableListView::start_nested_scroll(
  self : ExpandableListView,
  axes : Int32,
) -> Bool {
  self.as_view().start_nested_scroll(axes)
}

///|
/// Stop a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/android/view/View#stopNestedScroll()>
pub fn ExpandableListView::stop_nested_scroll(
  self : ExpandableListView,
) -> Unit {
  self.as_view().stop_nested_scroll()
}

///|
/// Returns true if this view has a nested scrolling parent.
/// Docs: <https://developer.android.com/reference/android/view/View#hasNestedScrollingParent()>
pub fn ExpandableListView::has_nested_scrolling_parent(
  self : ExpandableListView,
) -> Bool {
  self.as_view().has_nested_scrolling_parent()
}

///|
/// Dispatch one step of a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedScroll(int,%20int,%20int,%20int,%20int[])>
pub fn ExpandableListView::dispatch_nested_scroll(
  self : ExpandableListView,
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
pub fn ExpandableListView::dispatch_nested_pre_scroll(
  self : ExpandableListView,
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
pub fn ExpandableListView::dispatch_nested_fling(
  self : ExpandableListView,
  velocity_x : Float,
  velocity_y : Float,
  consumed : Bool,
) -> Bool {
  self.as_view().dispatch_nested_fling(velocity_x, velocity_y, consumed)
}

///|
/// Dispatch a fling to a nested scrolling parent before it is processed by this view.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedPreFling(float,%20float)>
pub fn ExpandableListView::dispatch_nested_pre_fling(
  self : ExpandableListView,
  velocity_x : Float,
  velocity_y : Float,
) -> Bool {
  self.as_view().dispatch_nested_pre_fling(velocity_x, velocity_y)
}

///|
/// Set the text direction.
/// Docs: <https://developer.android.com/reference/android/view/View#setTextDirection(int)>
pub fn ExpandableListView::set_text_direction(
  self : ExpandableListView,
  text_direction : Int32,
) -> Unit {
  self.as_view().set_text_direction(text_direction)
}

///|
/// Set the text alignment.
/// Docs: <https://developer.android.com/reference/android/view/View#setTextAlignment(int)>
pub fn ExpandableListView::set_text_alignment(
  self : ExpandableListView,
  text_alignment : Int32,
) -> Unit {
  self.as_view().set_text_alignment(text_alignment)
}

///|
/// Set the pointer icon to be used for a mouse pointer in the current view.
/// Docs: <https://developer.android.com/reference/android/view/View#setPointerIcon(android.view.PointerIcon)>
pub fn[T : @AndroidView.IsPointerIcon] ExpandableListView::set_pointer_icon(
  self : ExpandableListView,
  pointer_icon : T,
) -> Unit {
  self.as_view().set_pointer_icon(pointer_icon)
}

///|
/// Gets the mouse pointer icon for the current view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPointerIcon()>
pub fn ExpandableListView::pointer_icon(
  self : ExpandableListView,
) -> @AndroidView.PointerIcon? {
  self.as_view().pointer_icon()
}

///|
/// Checks pointer capture status.
/// Docs: <https://developer.android.com/reference/android/view/View#hasPointerCapture()>
pub fn ExpandableListView::has_pointer_capture(
  self : ExpandableListView,
) -> Bool {
  self.as_view().has_pointer_capture()
}

///|
/// Requests pointer capture mode.
/// Docs: <https://developer.android.com/reference/android/view/View#requestPointerCapture()>
pub fn ExpandableListView::request_pointer_capture(
  self : ExpandableListView,
) -> Unit {
  self.as_view().request_pointer_capture()
}

///|
/// Releases the pointer capture.
/// Docs: <https://developer.android.com/reference/android/view/View#releasePointerCapture()>
pub fn ExpandableListView::release_pointer_capture(
  self : ExpandableListView,
) -> Unit {
  self.as_view().release_pointer_capture()
}

///|
/// Called when the window has just acquired or lost pointer capture.
/// Docs: <https://developer.android.com/reference/android/view/View#onPointerCaptureChange(boolean)>
pub fn ExpandableListView::on_pointer_capture_change(
  self : ExpandableListView,
  has_capture : Bool,
) -> Unit {
  self.as_view().on_pointer_capture_change(has_capture)
}

///|
/// Implement this method to handle captured pointer events
/// Docs: <https://developer.android.com/reference/android/view/View#onCapturedPointerEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] ExpandableListView::on_captured_pointer_event(
  self : ExpandableListView,
  event : T,
) -> Bool {
  self.as_view().on_captured_pointer_event(event)
}

///|
/// Set a listener to receive callbacks when the pointer capture state of a view changes.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnCapturedPointerListener(android.view.View.OnCapturedPointerListener)>
pub fn[T : @AndroidView.IsView_OnCapturedPointerListener] ExpandableListView::set_on_captured_pointer_listener(
  self : ExpandableListView,
  l : T,
) -> Unit {
  self.as_view().set_on_captured_pointer_listener(l)
}

///|
/// This method returns a ViewPropertyAnimator object, which can be used to animate specific properties on this View.
/// Docs: <https://developer.android.com/reference/android/view/View#animate()>
pub fn ExpandableListView::animate(
  self : ExpandableListView,
) -> @AndroidView.ViewPropertyAnimator? {
  self.as_view().animate()
}

///|
/// Sets the name of the View to be used to identify Views in Transitions.
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionName(java.lang.String)>
pub fn ExpandableListView::set_transition_name(
  self : ExpandableListView,
  transition_name : String,
) -> Unit {
  self.as_view().set_transition_name(transition_name)
}

///|
/// Returns the name of the View to be used to identify Views in Transitions.
/// Docs: <https://developer.android.com/reference/android/view/View#getTransitionName()>
pub fn ExpandableListView::transition_name(
  self : ExpandableListView,
) -> String? {
  self.as_view().transition_name()
}

///|
/// Returns the current scroll capture hint for this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollCaptureHint()>
pub fn ExpandableListView::scroll_capture_hint(
  self : ExpandableListView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().scroll_capture_hint()
}

///|
/// Sets the scroll capture hint for this View.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollCaptureHint(int)>
pub fn ExpandableListView::set_scroll_capture_hint(
  self : ExpandableListView,
  hint : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_scroll_capture_hint(hint)
}

///|
/// Sets the callback to receive scroll capture requests.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollCaptureCallback(android.view.ScrollCaptureCallback)>
pub fn[T : @AndroidView.IsScrollCaptureCallback] ExpandableListView::set_scroll_capture_callback(
  self : ExpandableListView,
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
] ExpandableListView::on_scroll_capture_search(
  self : ExpandableListView,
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
pub fn[T : @JavaLang.ToCharSequence] ExpandableListView::set_tooltip_text(
  self : ExpandableListView,
  tooltip_text : T,
) -> Unit {
  self.as_view().set_tooltip_text(tooltip_text)
}

///|
/// Returns the view's tooltip text.
/// Docs: <https://developer.android.com/reference/android/view/View#getTooltipText()>
pub fn ExpandableListView::tooltip_text(
  self : ExpandableListView,
) -> @JavaLang.CharSequence? {
  self.as_view().tooltip_text()
}

///|
/// Adds a listener which will receive unhandled `KeyEvent`s.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#addOnUnhandledKeyEventListener(android.view.View.OnUnhandledKeyEventListener)>
pub fn[T : @AndroidView.IsView_OnUnhandledKeyEventListener] ExpandableListView::add_on_unhandled_key_event_listener(
  self : ExpandableListView,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().add_on_unhandled_key_event_listener(listener)
}

///|
/// Removes a listener which will receive unhandled `KeyEvent`s.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnUnhandledKeyEventListener(android.view.View.OnUnhandledKeyEventListener)>
pub fn[T : @AndroidView.IsView_OnUnhandledKeyEventListener] ExpandableListView::remove_on_unhandled_key_event_listener(
  self : ExpandableListView,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().remove_on_unhandled_key_event_listener(listener)
}

///|
/// Sets whether this view is a credential for Credential Manager purposes.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setIsCredential(boolean)>
pub fn ExpandableListView::set_is_credential(
  self : ExpandableListView,
  is_credential : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_is_credential(is_credential)
}

///|
/// Gets the mode for determining whether this view is a credential.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isCredential()>
pub fn ExpandableListView::is_credential(
  self : ExpandableListView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_credential()
}

///|
/// Set whether this view enables automatic handwriting initiation.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAutoHandwritingEnabled(boolean)>
pub fn ExpandableListView::set_auto_handwriting_enabled(
  self : ExpandableListView,
  enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_auto_handwriting_enabled(enabled)
}

///|
/// Return whether the View allows automatic handwriting initiation.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAutoHandwritingEnabled()>
pub fn ExpandableListView::is_auto_handwriting_enabled(
  self : ExpandableListView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_auto_handwriting_enabled()
}

///|
/// Collects a `ViewTranslationRequest` which represents the content to be translated in the view.
/// signature: ([ILjava/util/function/Consumer<Landroid/view/translation/ViewTranslationRequest;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onCreateViewTranslationRequest(int[],%20java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] ExpandableListView::on_create_view_translation_request(
  self : ExpandableListView,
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
pub fn[T : @JavaUtilFunction.IsConsumer] ExpandableListView::on_create_virtual_view_translation_requests(
  self : ExpandableListView,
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
pub fn[T : @AndroidViewTranslation.IsViewTranslationCallback] ExpandableListView::set_view_translation_callback(
  self : ExpandableListView,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_view_translation_callback(callback)
}

///|
/// Clear the `ViewTranslationCallback` from this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#clearViewTranslationCallback()>
pub fn ExpandableListView::clear_view_translation_callback(
  self : ExpandableListView,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().clear_view_translation_callback()
}

///|
/// Returns the `ViewTranslationResponse` associated with this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getViewTranslationResponse()>
pub fn ExpandableListView::view_translation_response(
  self : ExpandableListView,
) -> @AndroidViewTranslation.ViewTranslationResponse? raise @JniRuntime.JniError {
  self.as_view().view_translation_response()
}

///|
/// Called when the content from `View#onCreateViewTranslationRequest` had been translated by the TranslationService.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onViewTranslationResponse(android.view.translation.ViewTranslationResponse)>
pub fn[T : @AndroidViewTranslation.IsViewTranslationResponse] ExpandableListView::on_view_translation_response(
  self : ExpandableListView,
  response : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().on_view_translation_response(response)
}

///|
/// Called when the content from `View#onCreateVirtualViewTranslationRequests` had been translated by the TranslationService.
/// signature: (Landroid/util/LongSparseArray<Landroid/view/translation/ViewTranslationResponse;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onVirtualViewTranslationResponses(android.util.LongSparseArray)>
pub fn[T : @AndroidUtil.IsLongSparseArray] ExpandableListView::on_virtual_view_translation_responses(
  self : ExpandableListView,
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
] ExpandableListView::generate_display_hash(
  self : ExpandableListView,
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
pub fn ExpandableListView::root_surface_control(
  self : ExpandableListView,
) -> @AndroidView.AttachedSurfaceControl? raise @JniRuntime.JniError {
  self.as_view().root_surface_control()
}

///|
/// Set the current velocity of the View, we only track positive value.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setFrameContentVelocity(float)>
pub fn ExpandableListView::set_frame_content_velocity(
  self : ExpandableListView,
  pixels_per_second : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_frame_content_velocity(pixels_per_second)
}

///|
/// Get the current velocity of the View.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getFrameContentVelocity()>
pub fn ExpandableListView::frame_content_velocity(
  self : ExpandableListView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().frame_content_velocity()
}

///|
/// You can set the preferred frame rate for a View using a positive number or by specifying the preferred frame rate category using constants, including REQUESTED_FRAME_RATE_CATEGORY_NO_PREFERENCE,
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setRequestedFrameRate(float)>
pub fn ExpandableListView::set_requested_frame_rate(
  self : ExpandableListView,
  frame_rate : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_requested_frame_rate(frame_rate)
}

///|
/// Get the current preferred frame rate of the View.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getRequestedFrameRate()>
pub fn ExpandableListView::requested_frame_rate(
  self : ExpandableListView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().requested_frame_rate()
}
