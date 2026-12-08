///|
/// An adapter that links a `ExpandableListView` with the underlying data.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListAdapter>
/// java: android.widget.ExpandableListAdapter
pub struct ExpandableListAdapter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ExpandableListAdapter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ExpandableListAdapter with fn from_jobject(
  obj,
) {
  ExpandableListAdapter(obj)
}

///|
pub impl @JniRuntime.JavaObject for ExpandableListAdapter with fn static_class_name() {
  Some(b"android/widget/ExpandableListAdapter")
}

///|
pub impl Eq for ExpandableListAdapter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ExpandableListAdapter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ExpandableListAdapter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ExpandableListAdapter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ExpandableListAdapter with Eq::{equal, not_equal}

///|
pub extend ExpandableListAdapter with Hash::{hash_combine, hash}

///|
pub extend ExpandableListAdapter with Show::{output, to_string}

///|
pub impl @debug.Debug for ExpandableListAdapter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ExpandableListAdapter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ExpandableListAdapter with @debug.Debug::{to_repr}

///|
pub(open) trait IsExpandableListAdapter {
  fn as_expandable_list_adapter(Self) -> ExpandableListAdapter
}

///|
pub impl IsExpandableListAdapter for ExpandableListAdapter with fn as_expandable_list_adapter(
  self,
) {
  self
}

///|
pub extend ExpandableListAdapter with IsExpandableListAdapter::{
  as_expandable_list_adapter,
}

///|
pub impl @JavaLang.IsObject for ExpandableListAdapter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ExpandableListAdapter with @JavaLang.IsObject::{as_object}

///|
let m_expandable_list_adapter__are_all_items_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListAdapter", b"areAllItemsEnabled", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListAdapter#areAllItemsEnabled()>
pub fn ExpandableListAdapter::are_all_items_enabled(
  self : ExpandableListAdapter,
) -> Bool {
  let value = m_expandable_list_adapter__are_all_items_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_expandable_list_adapter__get_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListAdapter", b"getChild", b"(II)Ljava/lang/Object;",
  false,
)

///|
/// Gets the data associated with the given child within the given group.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListAdapter#getChild(int,%20int)>
pub fn ExpandableListAdapter::get_child(
  self : ExpandableListAdapter,
  group_position : Int32,
  child_position : Int32,
) -> @JavaLang.Object? {
  let value = m_expandable_list_adapter__get_child.invoke_obj_i32_i32(
    self.0,
    group_position,
    child_position,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_expandable_list_adapter__get_child_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListAdapter", b"getChildId", b"(II)J", false,
)

///|
/// Gets the ID for the given child within the given group.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListAdapter#getChildId(int,%20int)>
pub fn ExpandableListAdapter::get_child_id(
  self : ExpandableListAdapter,
  group_position : Int32,
  child_position : Int32,
) -> Int64 {
  let args = m_expandable_list_adapter__get_child_id.borrow_args(2)
  args.set_i32(0, group_position)
  args.set_i32(1, child_position)
  let value = m_expandable_list_adapter__get_child_id.invoke_i64(self.0, args)
  m_expandable_list_adapter__get_child_id.release_args()
  value
}

///|
let m_expandable_list_adapter__get_child_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListAdapter", b"getChildView", b"(IIZLandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;",
  false,
)

///|
/// Gets a View that displays the data for the given child within the given group.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListAdapter#getChildView(int,%20int,%20boolean,%20android.view.View,%20android.view.ViewGroup)>
pub fn[T3 : @AndroidView.IsView, T4 : @AndroidView.IsViewGroup] ExpandableListAdapter::get_child_view(
  self : ExpandableListAdapter,
  group_position : Int32,
  child_position : Int32,
  is_last_child : Bool,
  convert_view : T3,
  parent : T4,
) -> @AndroidView.View? {
  let args = m_expandable_list_adapter__get_child_view.borrow_args(5)
  args.set_i32(0, group_position)
  args.set_i32(1, child_position)
  args.set_bool(2, is_last_child)
  let held3 = convert_view.as_view().as_jobject()
  args.set_obj(3, held3)
  let held4 = parent.as_view_group().as_jobject()
  args.set_obj(4, held4)
  let value = m_expandable_list_adapter__get_child_view.invoke_obj(self.0, args)
  m_expandable_list_adapter__get_child_view.release_args()
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_expandable_list_adapter__get_children_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListAdapter", b"getChildrenCount", b"(I)I", false,
)

///|
/// Gets the number of children in a specified group.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListAdapter#getChildrenCount(int)>
pub fn ExpandableListAdapter::get_children_count(
  self : ExpandableListAdapter,
  group_position : Int32,
) -> Int32 {
  let value = m_expandable_list_adapter__get_children_count.invoke_i32_i32(
    self.0,
    group_position,
  )
  value
}

///|
let m_expandable_list_adapter__get_combined_child_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListAdapter", b"getCombinedChildId", b"(JJ)J", false,
)

///|
/// Gets an ID for a child that is unique across any item (either group or child) that is in this list.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListAdapter#getCombinedChildId(long,%20long)>
pub fn ExpandableListAdapter::get_combined_child_id(
  self : ExpandableListAdapter,
  group_id : Int64,
  child_id : Int64,
) -> Int64 {
  let args = m_expandable_list_adapter__get_combined_child_id.borrow_args(2)
  args.set_i64(0, group_id)
  args.set_i64(1, child_id)
  let value = m_expandable_list_adapter__get_combined_child_id.invoke_i64(
    self.0,
    args,
  )
  m_expandable_list_adapter__get_combined_child_id.release_args()
  value
}

///|
let m_expandable_list_adapter__get_combined_group_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListAdapter", b"getCombinedGroupId", b"(J)J", false,
)

///|
/// Gets an ID for a group that is unique across any item (either group or child) that is in this list.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListAdapter#getCombinedGroupId(long)>
pub fn ExpandableListAdapter::get_combined_group_id(
  self : ExpandableListAdapter,
  group_id : Int64,
) -> Int64 {
  let args = m_expandable_list_adapter__get_combined_group_id.borrow_args(1)
  args.set_i64(0, group_id)
  let value = m_expandable_list_adapter__get_combined_group_id.invoke_i64(
    self.0,
    args,
  )
  m_expandable_list_adapter__get_combined_group_id.release_args()
  value
}

///|
let m_expandable_list_adapter__get_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListAdapter", b"getGroup", b"(I)Ljava/lang/Object;",
  false,
)

///|
/// Gets the data associated with the given group.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListAdapter#getGroup(int)>
pub fn ExpandableListAdapter::get_group(
  self : ExpandableListAdapter,
  group_position : Int32,
) -> @JavaLang.Object? {
  let value = m_expandable_list_adapter__get_group.invoke_obj_i32(
    self.0,
    group_position,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_expandable_list_adapter__get_group_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListAdapter", b"getGroupId", b"(I)J", false,
)

///|
/// Gets the ID for the group at the given position.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListAdapter#getGroupId(int)>
pub fn ExpandableListAdapter::get_group_id(
  self : ExpandableListAdapter,
  group_position : Int32,
) -> Int64 {
  let value = m_expandable_list_adapter__get_group_id.invoke_i64_i32(
    self.0,
    group_position,
  )
  value
}

///|
let m_expandable_list_adapter__get_group_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListAdapter", b"getGroupView", b"(IZLandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;",
  false,
)

///|
/// Gets a View that displays the given group.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListAdapter#getGroupView(int,%20boolean,%20android.view.View,%20android.view.ViewGroup)>
pub fn[T2 : @AndroidView.IsView, T3 : @AndroidView.IsViewGroup] ExpandableListAdapter::get_group_view(
  self : ExpandableListAdapter,
  group_position : Int32,
  is_expanded : Bool,
  convert_view : T2,
  parent : T3,
) -> @AndroidView.View? {
  let args = m_expandable_list_adapter__get_group_view.borrow_args(4)
  args.set_i32(0, group_position)
  args.set_bool(1, is_expanded)
  let held2 = convert_view.as_view().as_jobject()
  args.set_obj(2, held2)
  let held3 = parent.as_view_group().as_jobject()
  args.set_obj(3, held3)
  let value = m_expandable_list_adapter__get_group_view.invoke_obj(self.0, args)
  m_expandable_list_adapter__get_group_view.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_expandable_list_adapter__group_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListAdapter", b"getGroupCount", b"()I", false,
)

///|
/// Gets the number of groups.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListAdapter#getGroupCount()>
pub fn ExpandableListAdapter::group_count(
  self : ExpandableListAdapter,
) -> Int32 {
  let value = m_expandable_list_adapter__group_count.invoke_i32_0(self.0)
  value
}

///|
let m_expandable_list_adapter__has_stable_ids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListAdapter", b"hasStableIds", b"()Z", false,
)

///|
/// Indicates whether the child and group IDs are stable across changes to the underlying data.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListAdapter#hasStableIds()>
pub fn ExpandableListAdapter::has_stable_ids(
  self : ExpandableListAdapter,
) -> Bool {
  let value = m_expandable_list_adapter__has_stable_ids.invoke_bool_0(self.0)
  value
}

///|
let m_expandable_list_adapter__is_child_selectable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListAdapter", b"isChildSelectable", b"(II)Z", false,
)

///|
/// Whether the child at the specified position is selectable.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListAdapter#isChildSelectable(int,%20int)>
pub fn ExpandableListAdapter::is_child_selectable(
  self : ExpandableListAdapter,
  group_position : Int32,
  child_position : Int32,
) -> Bool {
  let args = m_expandable_list_adapter__is_child_selectable.borrow_args(2)
  args.set_i32(0, group_position)
  args.set_i32(1, child_position)
  let value = m_expandable_list_adapter__is_child_selectable.invoke_bool(
    self.0,
    args,
  )
  m_expandable_list_adapter__is_child_selectable.release_args()
  value
}

///|
let m_expandable_list_adapter__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListAdapter", b"isEmpty", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListAdapter#isEmpty()>
pub fn ExpandableListAdapter::is_empty(self : ExpandableListAdapter) -> Bool {
  let value = m_expandable_list_adapter__is_empty.invoke_bool_0(self.0)
  value
}

///|
let m_expandable_list_adapter__on_group_collapsed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListAdapter", b"onGroupCollapsed", b"(I)V", false,
)

///|
/// Called when a group is collapsed.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListAdapter#onGroupCollapsed(int)>
pub fn ExpandableListAdapter::on_group_collapsed(
  self : ExpandableListAdapter,
  group_position : Int32,
) -> Unit {
  m_expandable_list_adapter__on_group_collapsed.invoke_void_i32(
    self.0,
    group_position,
  )
}

///|
let m_expandable_list_adapter__on_group_expanded : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListAdapter", b"onGroupExpanded", b"(I)V", false,
)

///|
/// Called when a group is expanded.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListAdapter#onGroupExpanded(int)>
pub fn ExpandableListAdapter::on_group_expanded(
  self : ExpandableListAdapter,
  group_position : Int32,
) -> Unit {
  m_expandable_list_adapter__on_group_expanded.invoke_void_i32(
    self.0,
    group_position,
  )
}

///|
let m_expandable_list_adapter__register_data_set_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListAdapter", b"registerDataSetObserver", b"(Landroid/database/DataSetObserver;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListAdapter#registerDataSetObserver(android.database.DataSetObserver)>
pub fn[T : @AndroidDatabase.IsDataSetObserver] ExpandableListAdapter::register_data_set_observer(
  self : ExpandableListAdapter,
  observer : T,
) -> Unit {
  m_expandable_list_adapter__register_data_set_observer.invoke_void_obj(
    self.0,
    observer.as_data_set_observer().as_jobject(),
  )
}

///|
let m_expandable_list_adapter__unregister_data_set_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ExpandableListAdapter", b"unregisterDataSetObserver", b"(Landroid/database/DataSetObserver;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListAdapter#unregisterDataSetObserver(android.database.DataSetObserver)>
pub fn[T : @AndroidDatabase.IsDataSetObserver] ExpandableListAdapter::unregister_data_set_observer(
  self : ExpandableListAdapter,
  observer : T,
) -> Unit {
  m_expandable_list_adapter__unregister_data_set_observer.invoke_void_obj(
    self.0,
    observer.as_data_set_observer().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ExpandableListAdapter::cast(
  obj : T,
) -> ExpandableListAdapter? {
  @JniRuntime.cast(obj.as_jobject())
}
