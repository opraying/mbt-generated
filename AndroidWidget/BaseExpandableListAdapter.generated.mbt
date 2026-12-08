///|
/// Base class for a `ExpandableListAdapter` used to provide data and Views from some data to an expandable list view.
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter>
/// java: android.widget.BaseExpandableListAdapter
pub struct BaseExpandableListAdapter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BaseExpandableListAdapter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BaseExpandableListAdapter with fn from_jobject(
  obj,
) {
  BaseExpandableListAdapter(obj)
}

///|
pub impl @JniRuntime.JavaObject for BaseExpandableListAdapter with fn static_class_name() {
  Some(b"android/widget/BaseExpandableListAdapter")
}

///|
pub impl Eq for BaseExpandableListAdapter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BaseExpandableListAdapter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BaseExpandableListAdapter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BaseExpandableListAdapter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BaseExpandableListAdapter with Eq::{equal, not_equal}

///|
pub extend BaseExpandableListAdapter with Hash::{hash_combine, hash}

///|
pub extend BaseExpandableListAdapter with Show::{output, to_string}

///|
pub impl @debug.Debug for BaseExpandableListAdapter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BaseExpandableListAdapter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BaseExpandableListAdapter with @debug.Debug::{to_repr}

///|
pub(open) trait IsBaseExpandableListAdapter {
  fn as_base_expandable_list_adapter(Self) -> BaseExpandableListAdapter
}

///|
pub impl IsBaseExpandableListAdapter for BaseExpandableListAdapter with fn as_base_expandable_list_adapter(
  self,
) {
  self
}

///|
pub extend BaseExpandableListAdapter with IsBaseExpandableListAdapter::{
  as_base_expandable_list_adapter,
}

///|
pub impl IsExpandableListAdapter for BaseExpandableListAdapter with fn as_expandable_list_adapter(
  self,
) {
  ExpandableListAdapter::from_jobject(self.0)
}

///|
pub extend BaseExpandableListAdapter with IsExpandableListAdapter::{
  as_expandable_list_adapter,
}

///|
pub impl IsHeterogeneousExpandableList for BaseExpandableListAdapter with fn as_heterogeneous_expandable_list(
  self,
) {
  HeterogeneousExpandableList::from_jobject(self.0)
}

///|
pub extend BaseExpandableListAdapter with IsHeterogeneousExpandableList::{
  as_heterogeneous_expandable_list,
}

///|
pub impl @JavaLang.IsObject for BaseExpandableListAdapter with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BaseExpandableListAdapter with @JavaLang.IsObject::{as_object}

///|
let m_base_expandable_list_adapter__are_all_items_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/BaseExpandableListAdapter", b"areAllItemsEnabled", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#areAllItemsEnabled()>
pub fn BaseExpandableListAdapter::are_all_items_enabled(
  self : BaseExpandableListAdapter,
) -> Bool {
  let value = m_base_expandable_list_adapter__are_all_items_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_base_expandable_list_adapter__child_type_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/BaseExpandableListAdapter", b"getChildTypeCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#getChildTypeCount()>
pub fn BaseExpandableListAdapter::child_type_count(
  self : BaseExpandableListAdapter,
) -> Int32 {
  let value = m_base_expandable_list_adapter__child_type_count.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_base_expandable_list_adapter__get_child_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/BaseExpandableListAdapter", b"getChildType", b"(II)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#getChildType(int,%20int)>
pub fn BaseExpandableListAdapter::get_child_type(
  self : BaseExpandableListAdapter,
  group_position : Int32,
  child_position : Int32,
) -> Int32 {
  let value = m_base_expandable_list_adapter__get_child_type.invoke_i32_i32_i32(
    self.0,
    group_position,
    child_position,
  )
  value
}

///|
let m_base_expandable_list_adapter__get_combined_child_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/BaseExpandableListAdapter", b"getCombinedChildId", b"(JJ)J", false,
)

///|
/// Override this method if you foresee a clash in IDs based on this scheme:
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#getCombinedChildId(long,%20long)>
pub fn BaseExpandableListAdapter::get_combined_child_id(
  self : BaseExpandableListAdapter,
  group_id : Int64,
  child_id : Int64,
) -> Int64 {
  let args = m_base_expandable_list_adapter__get_combined_child_id.borrow_args(
    2,
  )
  args.set_i64(0, group_id)
  args.set_i64(1, child_id)
  let value = m_base_expandable_list_adapter__get_combined_child_id.invoke_i64(
    self.0,
    args,
  )
  m_base_expandable_list_adapter__get_combined_child_id.release_args()
  value
}

///|
let m_base_expandable_list_adapter__get_combined_group_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/BaseExpandableListAdapter", b"getCombinedGroupId", b"(J)J", false,
)

///|
/// Override this method if you foresee a clash in IDs based on this scheme:
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#getCombinedGroupId(long)>
pub fn BaseExpandableListAdapter::get_combined_group_id(
  self : BaseExpandableListAdapter,
  group_id : Int64,
) -> Int64 {
  let args = m_base_expandable_list_adapter__get_combined_group_id.borrow_args(
    1,
  )
  args.set_i64(0, group_id)
  let value = m_base_expandable_list_adapter__get_combined_group_id.invoke_i64(
    self.0,
    args,
  )
  m_base_expandable_list_adapter__get_combined_group_id.release_args()
  value
}

///|
let m_base_expandable_list_adapter__get_group_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/BaseExpandableListAdapter", b"getGroupType", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#getGroupType(int)>
pub fn BaseExpandableListAdapter::get_group_type(
  self : BaseExpandableListAdapter,
  group_position : Int32,
) -> Int32 {
  let value = m_base_expandable_list_adapter__get_group_type.invoke_i32_i32(
    self.0,
    group_position,
  )
  value
}

///|
let m_base_expandable_list_adapter__group_type_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/BaseExpandableListAdapter", b"getGroupTypeCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#getGroupTypeCount()>
pub fn BaseExpandableListAdapter::group_type_count(
  self : BaseExpandableListAdapter,
) -> Int32 {
  let value = m_base_expandable_list_adapter__group_type_count.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_base_expandable_list_adapter__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/BaseExpandableListAdapter", b"isEmpty", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#isEmpty()>
pub fn BaseExpandableListAdapter::is_empty(
  self : BaseExpandableListAdapter,
) -> Bool {
  let value = m_base_expandable_list_adapter__is_empty.invoke_bool_0(self.0)
  value
}

///|
let m_base_expandable_list_adapter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/BaseExpandableListAdapter", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#BaseExpandableListAdapter()>
pub fn BaseExpandableListAdapter::new() -> BaseExpandableListAdapter {
  let made = m_base_expandable_list_adapter__new.invoke_new_0()
  match made {
    Some(obj) => BaseExpandableListAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BaseExpandableListAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_base_expandable_list_adapter__notify_data_set_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/BaseExpandableListAdapter", b"notifyDataSetChanged", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#notifyDataSetChanged()>
pub fn BaseExpandableListAdapter::notify_data_set_changed(
  self : BaseExpandableListAdapter,
) -> Unit {
  m_base_expandable_list_adapter__notify_data_set_changed.invoke_void_0(self.0)
}

///|
let m_base_expandable_list_adapter__notify_data_set_invalidated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/BaseExpandableListAdapter", b"notifyDataSetInvalidated", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#notifyDataSetInvalidated()>
pub fn BaseExpandableListAdapter::notify_data_set_invalidated(
  self : BaseExpandableListAdapter,
) -> Unit {
  m_base_expandable_list_adapter__notify_data_set_invalidated.invoke_void_0(
    self.0,
  )
}

///|
let m_base_expandable_list_adapter__on_group_collapsed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/BaseExpandableListAdapter", b"onGroupCollapsed", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#onGroupCollapsed(int)>
pub fn BaseExpandableListAdapter::on_group_collapsed(
  self : BaseExpandableListAdapter,
  group_position : Int32,
) -> Unit {
  m_base_expandable_list_adapter__on_group_collapsed.invoke_void_i32(
    self.0,
    group_position,
  )
}

///|
let m_base_expandable_list_adapter__on_group_expanded : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/BaseExpandableListAdapter", b"onGroupExpanded", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#onGroupExpanded(int)>
pub fn BaseExpandableListAdapter::on_group_expanded(
  self : BaseExpandableListAdapter,
  group_position : Int32,
) -> Unit {
  m_base_expandable_list_adapter__on_group_expanded.invoke_void_i32(
    self.0,
    group_position,
  )
}

///|
let m_base_expandable_list_adapter__register_data_set_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/BaseExpandableListAdapter", b"registerDataSetObserver", b"(Landroid/database/DataSetObserver;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#registerDataSetObserver(android.database.DataSetObserver)>
pub fn[T : @AndroidDatabase.IsDataSetObserver] BaseExpandableListAdapter::register_data_set_observer(
  self : BaseExpandableListAdapter,
  observer : T,
) -> Unit {
  m_base_expandable_list_adapter__register_data_set_observer.invoke_void_obj(
    self.0,
    observer.as_data_set_observer().as_jobject(),
  )
}

///|
let m_base_expandable_list_adapter__unregister_data_set_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/BaseExpandableListAdapter", b"unregisterDataSetObserver", b"(Landroid/database/DataSetObserver;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#unregisterDataSetObserver(android.database.DataSetObserver)>
pub fn[T : @AndroidDatabase.IsDataSetObserver] BaseExpandableListAdapter::unregister_data_set_observer(
  self : BaseExpandableListAdapter,
  observer : T,
) -> Unit {
  m_base_expandable_list_adapter__unregister_data_set_observer.invoke_void_obj(
    self.0,
    observer.as_data_set_observer().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] BaseExpandableListAdapter::cast(
  obj : T,
) -> BaseExpandableListAdapter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Gets the number of groups.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListAdapter#getGroupCount()>
pub fn BaseExpandableListAdapter::group_count(
  self : BaseExpandableListAdapter,
) -> Int32 {
  self.as_expandable_list_adapter().group_count()
}

///|
/// Gets the number of children in a specified group.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListAdapter#getChildrenCount(int)>
pub fn BaseExpandableListAdapter::get_children_count(
  self : BaseExpandableListAdapter,
  group_position : Int32,
) -> Int32 {
  self.as_expandable_list_adapter().get_children_count(group_position)
}

///|
/// Gets the data associated with the given group.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListAdapter#getGroup(int)>
pub fn BaseExpandableListAdapter::get_group(
  self : BaseExpandableListAdapter,
  group_position : Int32,
) -> @JavaLang.Object? {
  self.as_expandable_list_adapter().get_group(group_position)
}

///|
/// Gets the data associated with the given child within the given group.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListAdapter#getChild(int,%20int)>
pub fn BaseExpandableListAdapter::get_child(
  self : BaseExpandableListAdapter,
  group_position : Int32,
  child_position : Int32,
) -> @JavaLang.Object? {
  self.as_expandable_list_adapter().get_child(group_position, child_position)
}

///|
/// Gets the ID for the group at the given position.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListAdapter#getGroupId(int)>
pub fn BaseExpandableListAdapter::get_group_id(
  self : BaseExpandableListAdapter,
  group_position : Int32,
) -> Int64 {
  self.as_expandable_list_adapter().get_group_id(group_position)
}

///|
/// Gets the ID for the given child within the given group.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListAdapter#getChildId(int,%20int)>
pub fn BaseExpandableListAdapter::get_child_id(
  self : BaseExpandableListAdapter,
  group_position : Int32,
  child_position : Int32,
) -> Int64 {
  self.as_expandable_list_adapter().get_child_id(group_position, child_position)
}

///|
/// Indicates whether the child and group IDs are stable across changes to the underlying data.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListAdapter#hasStableIds()>
pub fn BaseExpandableListAdapter::has_stable_ids(
  self : BaseExpandableListAdapter,
) -> Bool {
  self.as_expandable_list_adapter().has_stable_ids()
}

///|
/// Gets a View that displays the given group.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListAdapter#getGroupView(int,%20boolean,%20android.view.View,%20android.view.ViewGroup)>
pub fn[T2 : @AndroidView.IsView, T3 : @AndroidView.IsViewGroup] BaseExpandableListAdapter::get_group_view(
  self : BaseExpandableListAdapter,
  group_position : Int32,
  is_expanded : Bool,
  convert_view : T2,
  parent : T3,
) -> @AndroidView.View? {
  self
  .as_expandable_list_adapter()
  .get_group_view(group_position, is_expanded, convert_view, parent)
}

///|
/// Gets a View that displays the data for the given child within the given group.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListAdapter#getChildView(int,%20int,%20boolean,%20android.view.View,%20android.view.ViewGroup)>
pub fn[T3 : @AndroidView.IsView, T4 : @AndroidView.IsViewGroup] BaseExpandableListAdapter::get_child_view(
  self : BaseExpandableListAdapter,
  group_position : Int32,
  child_position : Int32,
  is_last_child : Bool,
  convert_view : T3,
  parent : T4,
) -> @AndroidView.View? {
  self
  .as_expandable_list_adapter()
  .get_child_view(
    group_position, child_position, is_last_child, convert_view, parent,
  )
}

///|
/// Whether the child at the specified position is selectable.
/// Docs: <https://developer.android.com/reference/android/widget/ExpandableListAdapter#isChildSelectable(int,%20int)>
pub fn BaseExpandableListAdapter::is_child_selectable(
  self : BaseExpandableListAdapter,
  group_position : Int32,
  child_position : Int32,
) -> Bool {
  self
  .as_expandable_list_adapter()
  .is_child_selectable(group_position, child_position)
}
