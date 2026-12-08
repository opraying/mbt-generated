///|
/// A fairly simple ExpandableListAdapter that creates views defined in an XML file.
/// Docs: <https://developer.android.com/reference/android/widget/ResourceCursorTreeAdapter>
/// java: android.widget.ResourceCursorTreeAdapter
pub struct ResourceCursorTreeAdapter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ResourceCursorTreeAdapter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ResourceCursorTreeAdapter with fn from_jobject(
  obj,
) {
  ResourceCursorTreeAdapter(obj)
}

///|
pub impl @JniRuntime.JavaObject for ResourceCursorTreeAdapter with fn static_class_name() {
  Some(b"android/widget/ResourceCursorTreeAdapter")
}

///|
pub impl Eq for ResourceCursorTreeAdapter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ResourceCursorTreeAdapter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ResourceCursorTreeAdapter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResourceCursorTreeAdapter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResourceCursorTreeAdapter with Eq::{equal, not_equal}

///|
pub extend ResourceCursorTreeAdapter with Hash::{hash_combine, hash}

///|
pub extend ResourceCursorTreeAdapter with Show::{output, to_string}

///|
pub impl @debug.Debug for ResourceCursorTreeAdapter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ResourceCursorTreeAdapter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ResourceCursorTreeAdapter with @debug.Debug::{to_repr}

///|
pub(open) trait IsResourceCursorTreeAdapter {
  fn as_resource_cursor_tree_adapter(Self) -> ResourceCursorTreeAdapter
}

///|
pub impl IsResourceCursorTreeAdapter for ResourceCursorTreeAdapter with fn as_resource_cursor_tree_adapter(
  self,
) {
  self
}

///|
pub extend ResourceCursorTreeAdapter with IsResourceCursorTreeAdapter::{
  as_resource_cursor_tree_adapter,
}

///|
pub impl IsBaseExpandableListAdapter for ResourceCursorTreeAdapter with fn as_base_expandable_list_adapter(
  self,
) {
  BaseExpandableListAdapter::from_jobject(self.0)
}

///|
pub extend ResourceCursorTreeAdapter with IsBaseExpandableListAdapter::{
  as_base_expandable_list_adapter,
}

///|
pub impl IsCursorTreeAdapter for ResourceCursorTreeAdapter with fn as_cursor_tree_adapter(
  self,
) {
  CursorTreeAdapter::from_jobject(self.0)
}

///|
pub extend ResourceCursorTreeAdapter with IsCursorTreeAdapter::{
  as_cursor_tree_adapter,
}

///|
pub impl IsExpandableListAdapter for ResourceCursorTreeAdapter with fn as_expandable_list_adapter(
  self,
) {
  ExpandableListAdapter::from_jobject(self.0)
}

///|
pub extend ResourceCursorTreeAdapter with IsExpandableListAdapter::{
  as_expandable_list_adapter,
}

///|
pub impl IsFilterable for ResourceCursorTreeAdapter with fn as_filterable(self) {
  Filterable::from_jobject(self.0)
}

///|
pub extend ResourceCursorTreeAdapter with IsFilterable::{as_filterable}

///|
pub impl IsHeterogeneousExpandableList for ResourceCursorTreeAdapter with fn as_heterogeneous_expandable_list(
  self,
) {
  HeterogeneousExpandableList::from_jobject(self.0)
}

///|
pub extend ResourceCursorTreeAdapter with IsHeterogeneousExpandableList::{
  as_heterogeneous_expandable_list,
}

///|
pub impl @JavaLang.IsObject for ResourceCursorTreeAdapter with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ResourceCursorTreeAdapter with @JavaLang.IsObject::{as_object}

///|
let m_resource_cursor_tree_adapter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ResourceCursorTreeAdapter", b"<init>", b"(Landroid/content/Context;Landroid/database/Cursor;II)V",
  false,
)

///|
/// Constructor.
/// Docs: <https://developer.android.com/reference/android/widget/ResourceCursorTreeAdapter#ResourceCursorTreeAdapter(android.content.Context,%20android.database.Cursor,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidDatabase.IsCursor] ResourceCursorTreeAdapter::new(
  context : T0,
  cursor : T1,
  group_layout : Int32,
  child_layout : Int32,
) -> ResourceCursorTreeAdapter {
  let args = m_resource_cursor_tree_adapter__new.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = cursor.as_cursor().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, group_layout)
  args.set_i32(3, child_layout)
  let made = m_resource_cursor_tree_adapter__new.invoke_new(args)
  m_resource_cursor_tree_adapter__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ResourceCursorTreeAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ResourceCursorTreeAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_resource_cursor_tree_adapter__new_child_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ResourceCursorTreeAdapter", b"newChildView", b"(Landroid/content/Context;Landroid/database/Cursor;ZLandroid/view/ViewGroup;)Landroid/view/View;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ResourceCursorTreeAdapter#newChildView(android.content.Context,%20android.database.Cursor,%20boolean,%20android.view.ViewGroup)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidDatabase.IsCursor,
  T3 : @AndroidView.IsViewGroup,
] ResourceCursorTreeAdapter::new_child_view(
  self : ResourceCursorTreeAdapter,
  context : T0,
  cursor : T1,
  is_last_child : Bool,
  parent : T3,
) -> @AndroidView.View? {
  let args = m_resource_cursor_tree_adapter__new_child_view.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = cursor.as_cursor().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, is_last_child)
  let held3 = parent.as_view_group().as_jobject()
  args.set_obj(3, held3)
  let value = m_resource_cursor_tree_adapter__new_child_view.invoke_obj(
    self.0,
    args,
  )
  m_resource_cursor_tree_adapter__new_child_view.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_resource_cursor_tree_adapter__new_group_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ResourceCursorTreeAdapter", b"newGroupView", b"(Landroid/content/Context;Landroid/database/Cursor;ZLandroid/view/ViewGroup;)Landroid/view/View;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ResourceCursorTreeAdapter#newGroupView(android.content.Context,%20android.database.Cursor,%20boolean,%20android.view.ViewGroup)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidDatabase.IsCursor,
  T3 : @AndroidView.IsViewGroup,
] ResourceCursorTreeAdapter::new_group_view(
  self : ResourceCursorTreeAdapter,
  context : T0,
  cursor : T1,
  is_expanded : Bool,
  parent : T3,
) -> @AndroidView.View? {
  let args = m_resource_cursor_tree_adapter__new_group_view.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = cursor.as_cursor().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, is_expanded)
  let held3 = parent.as_view_group().as_jobject()
  args.set_obj(3, held3)
  let value = m_resource_cursor_tree_adapter__new_group_view.invoke_obj(
    self.0,
    args,
  )
  m_resource_cursor_tree_adapter__new_group_view.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_resource_cursor_tree_adapter__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ResourceCursorTreeAdapter", b"<init>", b"(Landroid/content/Context;Landroid/database/Cursor;III)V",
  false,
)

///|
/// Constructor.
/// Docs: <https://developer.android.com/reference/android/widget/ResourceCursorTreeAdapter#ResourceCursorTreeAdapter(android.content.Context,%20android.database.Cursor,%20int,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidDatabase.IsCursor] ResourceCursorTreeAdapter::new_int(
  context : T0,
  cursor : T1,
  collapsed_group_layout : Int32,
  expanded_group_layout : Int32,
  child_layout : Int32,
) -> ResourceCursorTreeAdapter {
  let args = m_resource_cursor_tree_adapter__new_int.borrow_args(5)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = cursor.as_cursor().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, collapsed_group_layout)
  args.set_i32(3, expanded_group_layout)
  args.set_i32(4, child_layout)
  let made = m_resource_cursor_tree_adapter__new_int.invoke_new(args)
  m_resource_cursor_tree_adapter__new_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ResourceCursorTreeAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ResourceCursorTreeAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_resource_cursor_tree_adapter__new_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ResourceCursorTreeAdapter", b"<init>", b"(Landroid/content/Context;Landroid/database/Cursor;IIII)V",
  false,
)

///|
/// Constructor.
/// Docs: <https://developer.android.com/reference/android/widget/ResourceCursorTreeAdapter#ResourceCursorTreeAdapter(android.content.Context,%20android.database.Cursor,%20int,%20int,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidDatabase.IsCursor] ResourceCursorTreeAdapter::new_int_int(
  context : T0,
  cursor : T1,
  collapsed_group_layout : Int32,
  expanded_group_layout : Int32,
  child_layout : Int32,
  last_child_layout : Int32,
) -> ResourceCursorTreeAdapter {
  let args = m_resource_cursor_tree_adapter__new_int_int.borrow_args(6)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = cursor.as_cursor().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, collapsed_group_layout)
  args.set_i32(3, expanded_group_layout)
  args.set_i32(4, child_layout)
  args.set_i32(5, last_child_layout)
  let made = m_resource_cursor_tree_adapter__new_int_int.invoke_new(args)
  m_resource_cursor_tree_adapter__new_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ResourceCursorTreeAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ResourceCursorTreeAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ResourceCursorTreeAdapter::cast(
  obj : T,
) -> ResourceCursorTreeAdapter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Gets the Cursor for the children at the given group.
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#getChildrenCursor(android.database.Cursor)>
pub fn[T : @AndroidDatabase.IsCursor] ResourceCursorTreeAdapter::get_children_cursor(
  self : ResourceCursorTreeAdapter,
  group_cursor : T,
) -> @AndroidDatabase.Cursor? {
  self.as_cursor_tree_adapter().get_children_cursor(group_cursor)
}

///|
/// Sets the group Cursor.
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#setGroupCursor(android.database.Cursor)>
pub fn[T : @AndroidDatabase.IsCursor] ResourceCursorTreeAdapter::set_group_cursor(
  self : ResourceCursorTreeAdapter,
  cursor : T,
) -> Unit {
  self.as_cursor_tree_adapter().set_group_cursor(cursor)
}

///|
/// Sets the children Cursor for a particular group.
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#setChildrenCursor(int,%20android.database.Cursor)>
pub fn[T : @AndroidDatabase.IsCursor] ResourceCursorTreeAdapter::set_children_cursor(
  self : ResourceCursorTreeAdapter,
  group_position : Int32,
  children_cursor : T,
) -> Unit {
  self
  .as_cursor_tree_adapter()
  .set_children_cursor(group_position, children_cursor)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#getChild(int,%20int)>
pub fn ResourceCursorTreeAdapter::get_child(
  self : ResourceCursorTreeAdapter,
  group_position : Int32,
  child_position : Int32,
) -> @AndroidDatabase.Cursor? {
  self.as_cursor_tree_adapter().get_child(group_position, child_position)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#getChildId(int,%20int)>
pub fn ResourceCursorTreeAdapter::get_child_id(
  self : ResourceCursorTreeAdapter,
  group_position : Int32,
  child_position : Int32,
) -> Int64 {
  self.as_cursor_tree_adapter().get_child_id(group_position, child_position)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#getChildrenCount(int)>
pub fn ResourceCursorTreeAdapter::get_children_count(
  self : ResourceCursorTreeAdapter,
  group_position : Int32,
) -> Int32 {
  self.as_cursor_tree_adapter().get_children_count(group_position)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#getGroup(int)>
pub fn ResourceCursorTreeAdapter::get_group(
  self : ResourceCursorTreeAdapter,
  group_position : Int32,
) -> @AndroidDatabase.Cursor? {
  self.as_cursor_tree_adapter().get_group(group_position)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#getGroupCount()>
pub fn ResourceCursorTreeAdapter::group_count(
  self : ResourceCursorTreeAdapter,
) -> Int32 {
  self.as_cursor_tree_adapter().group_count()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#getGroupId(int)>
pub fn ResourceCursorTreeAdapter::get_group_id(
  self : ResourceCursorTreeAdapter,
  group_position : Int32,
) -> Int64 {
  self.as_cursor_tree_adapter().get_group_id(group_position)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#getGroupView(int,%20boolean,%20android.view.View,%20android.view.ViewGroup)>
pub fn[T2 : @AndroidView.IsView, T3 : @AndroidView.IsViewGroup] ResourceCursorTreeAdapter::get_group_view(
  self : ResourceCursorTreeAdapter,
  group_position : Int32,
  is_expanded : Bool,
  convert_view : T2,
  parent : T3,
) -> @AndroidView.View? {
  self
  .as_cursor_tree_adapter()
  .get_group_view(group_position, is_expanded, convert_view, parent)
}

///|
/// Bind an existing view to the group data pointed to by cursor.
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#bindGroupView(android.view.View,%20android.content.Context,%20android.database.Cursor,%20boolean)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidContent.IsContext,
  T2 : @AndroidDatabase.IsCursor,
] ResourceCursorTreeAdapter::bind_group_view(
  self : ResourceCursorTreeAdapter,
  view : T0,
  context : T1,
  cursor : T2,
  is_expanded : Bool,
) -> Unit {
  self
  .as_cursor_tree_adapter()
  .bind_group_view(view, context, cursor, is_expanded)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#getChildView(int,%20int,%20boolean,%20android.view.View,%20android.view.ViewGroup)>
pub fn[T3 : @AndroidView.IsView, T4 : @AndroidView.IsViewGroup] ResourceCursorTreeAdapter::get_child_view(
  self : ResourceCursorTreeAdapter,
  group_position : Int32,
  child_position : Int32,
  is_last_child : Bool,
  convert_view : T3,
  parent : T4,
) -> @AndroidView.View? {
  self
  .as_cursor_tree_adapter()
  .get_child_view(
    group_position, child_position, is_last_child, convert_view, parent,
  )
}

///|
/// Bind an existing view to the child data pointed to by cursor
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#bindChildView(android.view.View,%20android.content.Context,%20android.database.Cursor,%20boolean)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidContent.IsContext,
  T2 : @AndroidDatabase.IsCursor,
] ResourceCursorTreeAdapter::bind_child_view(
  self : ResourceCursorTreeAdapter,
  view : T0,
  context : T1,
  cursor : T2,
  is_last_child : Bool,
) -> Unit {
  self
  .as_cursor_tree_adapter()
  .bind_child_view(view, context, cursor, is_last_child)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#isChildSelectable(int,%20int)>
pub fn ResourceCursorTreeAdapter::is_child_selectable(
  self : ResourceCursorTreeAdapter,
  group_position : Int32,
  child_position : Int32,
) -> Bool {
  self
  .as_cursor_tree_adapter()
  .is_child_selectable(group_position, child_position)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#hasStableIds()>
pub fn ResourceCursorTreeAdapter::has_stable_ids(
  self : ResourceCursorTreeAdapter,
) -> Bool {
  self.as_cursor_tree_adapter().has_stable_ids()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#notifyDataSetChanged()>
pub fn ResourceCursorTreeAdapter::notify_data_set_changed(
  self : ResourceCursorTreeAdapter,
) -> Unit {
  self.as_cursor_tree_adapter().notify_data_set_changed()
}

///|
/// Notifies a data set change, but with the option of not releasing any cached cursors.
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#notifyDataSetChanged(boolean)>
pub fn ResourceCursorTreeAdapter::notify_data_set_changed_bool(
  self : ResourceCursorTreeAdapter,
  release_cursors : Bool,
) -> Unit {
  self.as_cursor_tree_adapter().notify_data_set_changed_bool(release_cursors)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#notifyDataSetInvalidated()>
pub fn ResourceCursorTreeAdapter::notify_data_set_invalidated(
  self : ResourceCursorTreeAdapter,
) -> Unit {
  self.as_cursor_tree_adapter().notify_data_set_invalidated()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#onGroupCollapsed(int)>
pub fn ResourceCursorTreeAdapter::on_group_collapsed(
  self : ResourceCursorTreeAdapter,
  group_position : Int32,
) -> Unit {
  self.as_cursor_tree_adapter().on_group_collapsed(group_position)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#convertToString(android.database.Cursor)>
pub fn[T : @AndroidDatabase.IsCursor] ResourceCursorTreeAdapter::convert_to_string(
  self : ResourceCursorTreeAdapter,
  cursor : T,
) -> String? {
  self.as_cursor_tree_adapter().convert_to_string(cursor)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#runQueryOnBackgroundThread(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] ResourceCursorTreeAdapter::run_query_on_background_thread(
  self : ResourceCursorTreeAdapter,
  constraint : T,
) -> @AndroidDatabase.Cursor? {
  self.as_cursor_tree_adapter().run_query_on_background_thread(constraint)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#getFilter()>
pub fn ResourceCursorTreeAdapter::filter(
  self : ResourceCursorTreeAdapter,
) -> Filter? {
  self.as_cursor_tree_adapter().filter()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#getFilterQueryProvider()>
pub fn ResourceCursorTreeAdapter::filter_query_provider(
  self : ResourceCursorTreeAdapter,
) -> FilterQueryProvider? {
  self.as_cursor_tree_adapter().filter_query_provider()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#setFilterQueryProvider(android.widget.FilterQueryProvider)>
pub fn[T : IsFilterQueryProvider] ResourceCursorTreeAdapter::set_filter_query_provider(
  self : ResourceCursorTreeAdapter,
  filter_query_provider : T,
) -> Unit {
  self.as_cursor_tree_adapter().set_filter_query_provider(filter_query_provider)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#changeCursor(android.database.Cursor)>
pub fn[T : @AndroidDatabase.IsCursor] ResourceCursorTreeAdapter::change_cursor(
  self : ResourceCursorTreeAdapter,
  cursor : T,
) -> Unit {
  self.as_cursor_tree_adapter().change_cursor(cursor)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#getCursor()>
pub fn ResourceCursorTreeAdapter::cursor(
  self : ResourceCursorTreeAdapter,
) -> @AndroidDatabase.Cursor? {
  self.as_cursor_tree_adapter().cursor()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#registerDataSetObserver(android.database.DataSetObserver)>
pub fn[T : @AndroidDatabase.IsDataSetObserver] ResourceCursorTreeAdapter::register_data_set_observer(
  self : ResourceCursorTreeAdapter,
  observer : T,
) -> Unit {
  self.as_base_expandable_list_adapter().register_data_set_observer(observer)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#unregisterDataSetObserver(android.database.DataSetObserver)>
pub fn[T : @AndroidDatabase.IsDataSetObserver] ResourceCursorTreeAdapter::unregister_data_set_observer(
  self : ResourceCursorTreeAdapter,
  observer : T,
) -> Unit {
  self.as_base_expandable_list_adapter().unregister_data_set_observer(observer)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#areAllItemsEnabled()>
pub fn ResourceCursorTreeAdapter::are_all_items_enabled(
  self : ResourceCursorTreeAdapter,
) -> Bool {
  self.as_base_expandable_list_adapter().are_all_items_enabled()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#onGroupExpanded(int)>
pub fn ResourceCursorTreeAdapter::on_group_expanded(
  self : ResourceCursorTreeAdapter,
  group_position : Int32,
) -> Unit {
  self.as_base_expandable_list_adapter().on_group_expanded(group_position)
}

///|
/// Override this method if you foresee a clash in IDs based on this scheme:
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#getCombinedChildId(long,%20long)>
pub fn ResourceCursorTreeAdapter::get_combined_child_id(
  self : ResourceCursorTreeAdapter,
  group_id : Int64,
  child_id : Int64,
) -> Int64 {
  self
  .as_base_expandable_list_adapter()
  .get_combined_child_id(group_id, child_id)
}

///|
/// Override this method if you foresee a clash in IDs based on this scheme:
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#getCombinedGroupId(long)>
pub fn ResourceCursorTreeAdapter::get_combined_group_id(
  self : ResourceCursorTreeAdapter,
  group_id : Int64,
) -> Int64 {
  self.as_base_expandable_list_adapter().get_combined_group_id(group_id)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#isEmpty()>
pub fn ResourceCursorTreeAdapter::is_empty(
  self : ResourceCursorTreeAdapter,
) -> Bool {
  self.as_base_expandable_list_adapter().is_empty()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#getChildType(int,%20int)>
pub fn ResourceCursorTreeAdapter::get_child_type(
  self : ResourceCursorTreeAdapter,
  group_position : Int32,
  child_position : Int32,
) -> Int32 {
  self
  .as_base_expandable_list_adapter()
  .get_child_type(group_position, child_position)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#getChildTypeCount()>
pub fn ResourceCursorTreeAdapter::child_type_count(
  self : ResourceCursorTreeAdapter,
) -> Int32 {
  self.as_base_expandable_list_adapter().child_type_count()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#getGroupType(int)>
pub fn ResourceCursorTreeAdapter::get_group_type(
  self : ResourceCursorTreeAdapter,
  group_position : Int32,
) -> Int32 {
  self.as_base_expandable_list_adapter().get_group_type(group_position)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#getGroupTypeCount()>
pub fn ResourceCursorTreeAdapter::group_type_count(
  self : ResourceCursorTreeAdapter,
) -> Int32 {
  self.as_base_expandable_list_adapter().group_type_count()
}
