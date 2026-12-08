///|
/// An adapter that exposes data from a series of `Cursor`s to an `ExpandableListView` widget.
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter>
/// java: android.widget.CursorTreeAdapter
pub struct CursorTreeAdapter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CursorTreeAdapter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CursorTreeAdapter with fn from_jobject(obj) {
  CursorTreeAdapter(obj)
}

///|
pub impl @JniRuntime.JavaObject for CursorTreeAdapter with fn static_class_name() {
  Some(b"android/widget/CursorTreeAdapter")
}

///|
pub impl Eq for CursorTreeAdapter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CursorTreeAdapter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CursorTreeAdapter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CursorTreeAdapter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CursorTreeAdapter with Eq::{equal, not_equal}

///|
pub extend CursorTreeAdapter with Hash::{hash_combine, hash}

///|
pub extend CursorTreeAdapter with Show::{output, to_string}

///|
pub impl @debug.Debug for CursorTreeAdapter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CursorTreeAdapter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CursorTreeAdapter with @debug.Debug::{to_repr}

///|
pub(open) trait IsCursorTreeAdapter {
  fn as_cursor_tree_adapter(Self) -> CursorTreeAdapter
}

///|
pub impl IsCursorTreeAdapter for CursorTreeAdapter with fn as_cursor_tree_adapter(
  self,
) {
  self
}

///|
pub extend CursorTreeAdapter with IsCursorTreeAdapter::{as_cursor_tree_adapter}

///|
pub impl IsBaseExpandableListAdapter for CursorTreeAdapter with fn as_base_expandable_list_adapter(
  self,
) {
  BaseExpandableListAdapter::from_jobject(self.0)
}

///|
pub extend CursorTreeAdapter with IsBaseExpandableListAdapter::{
  as_base_expandable_list_adapter,
}

///|
pub impl IsExpandableListAdapter for CursorTreeAdapter with fn as_expandable_list_adapter(
  self,
) {
  ExpandableListAdapter::from_jobject(self.0)
}

///|
pub extend CursorTreeAdapter with IsExpandableListAdapter::{
  as_expandable_list_adapter,
}

///|
pub impl IsFilterable for CursorTreeAdapter with fn as_filterable(self) {
  Filterable::from_jobject(self.0)
}

///|
pub extend CursorTreeAdapter with IsFilterable::{as_filterable}

///|
pub impl IsHeterogeneousExpandableList for CursorTreeAdapter with fn as_heterogeneous_expandable_list(
  self,
) {
  HeterogeneousExpandableList::from_jobject(self.0)
}

///|
pub extend CursorTreeAdapter with IsHeterogeneousExpandableList::{
  as_heterogeneous_expandable_list,
}

///|
pub impl @JavaLang.IsObject for CursorTreeAdapter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CursorTreeAdapter with @JavaLang.IsObject::{as_object}

///|
let m_cursor_tree_adapter__bind_child_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorTreeAdapter", b"bindChildView", b"(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;Z)V",
  false,
)

///|
/// Bind an existing view to the child data pointed to by cursor
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#bindChildView(android.view.View,%20android.content.Context,%20android.database.Cursor,%20boolean)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidContent.IsContext,
  T2 : @AndroidDatabase.IsCursor,
] CursorTreeAdapter::bind_child_view(
  self : CursorTreeAdapter,
  view : T0,
  context : T1,
  cursor : T2,
  is_last_child : Bool,
) -> Unit {
  let args = m_cursor_tree_adapter__bind_child_view.borrow_args(4)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = context.as_context().as_jobject()
  args.set_obj(1, held1)
  let held2 = cursor.as_cursor().as_jobject()
  args.set_obj(2, held2)
  args.set_bool(3, is_last_child)
  m_cursor_tree_adapter__bind_child_view.invoke_void(self.0, args)
  m_cursor_tree_adapter__bind_child_view.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_cursor_tree_adapter__bind_group_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorTreeAdapter", b"bindGroupView", b"(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;Z)V",
  false,
)

///|
/// Bind an existing view to the group data pointed to by cursor.
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#bindGroupView(android.view.View,%20android.content.Context,%20android.database.Cursor,%20boolean)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidContent.IsContext,
  T2 : @AndroidDatabase.IsCursor,
] CursorTreeAdapter::bind_group_view(
  self : CursorTreeAdapter,
  view : T0,
  context : T1,
  cursor : T2,
  is_expanded : Bool,
) -> Unit {
  let args = m_cursor_tree_adapter__bind_group_view.borrow_args(4)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = context.as_context().as_jobject()
  args.set_obj(1, held1)
  let held2 = cursor.as_cursor().as_jobject()
  args.set_obj(2, held2)
  args.set_bool(3, is_expanded)
  m_cursor_tree_adapter__bind_group_view.invoke_void(self.0, args)
  m_cursor_tree_adapter__bind_group_view.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_cursor_tree_adapter__change_cursor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorTreeAdapter", b"changeCursor", b"(Landroid/database/Cursor;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#changeCursor(android.database.Cursor)>
pub fn[T : @AndroidDatabase.IsCursor] CursorTreeAdapter::change_cursor(
  self : CursorTreeAdapter,
  cursor : T,
) -> Unit {
  m_cursor_tree_adapter__change_cursor.invoke_void_obj(
    self.0,
    cursor.as_cursor().as_jobject(),
  )
}

///|
let m_cursor_tree_adapter__convert_to_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorTreeAdapter", b"convertToString", b"(Landroid/database/Cursor;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#convertToString(android.database.Cursor)>
pub fn[T : @AndroidDatabase.IsCursor] CursorTreeAdapter::convert_to_string(
  self : CursorTreeAdapter,
  cursor : T,
) -> String? {
  let value = m_cursor_tree_adapter__convert_to_string.invoke_string_obj(
    self.0,
    cursor.as_cursor().as_jobject(),
  )
  value
}

///|
let m_cursor_tree_adapter__cursor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorTreeAdapter", b"getCursor", b"()Landroid/database/Cursor;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#getCursor()>
pub fn CursorTreeAdapter::cursor(
  self : CursorTreeAdapter,
) -> @AndroidDatabase.Cursor? {
  let value = m_cursor_tree_adapter__cursor.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
let m_cursor_tree_adapter__filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorTreeAdapter", b"getFilter", b"()Landroid/widget/Filter;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#getFilter()>
pub fn CursorTreeAdapter::filter(self : CursorTreeAdapter) -> Filter? {
  let value = m_cursor_tree_adapter__filter.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Filter::from_jobject(obj))
  }
}

///|
let m_cursor_tree_adapter__filter_query_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorTreeAdapter", b"getFilterQueryProvider", b"()Landroid/widget/FilterQueryProvider;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#getFilterQueryProvider()>
pub fn CursorTreeAdapter::filter_query_provider(
  self : CursorTreeAdapter,
) -> FilterQueryProvider? {
  let value = m_cursor_tree_adapter__filter_query_provider.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(FilterQueryProvider::from_jobject(obj))
  }
}

///|
let m_cursor_tree_adapter__get_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorTreeAdapter", b"getChild", b"(II)Landroid/database/Cursor;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#getChild(int,%20int)>
pub fn CursorTreeAdapter::get_child(
  self : CursorTreeAdapter,
  group_position : Int32,
  child_position : Int32,
) -> @AndroidDatabase.Cursor? {
  let value = m_cursor_tree_adapter__get_child.invoke_obj_i32_i32(
    self.0,
    group_position,
    child_position,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
let m_cursor_tree_adapter__get_child_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorTreeAdapter", b"getChildId", b"(II)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#getChildId(int,%20int)>
pub fn CursorTreeAdapter::get_child_id(
  self : CursorTreeAdapter,
  group_position : Int32,
  child_position : Int32,
) -> Int64 {
  let args = m_cursor_tree_adapter__get_child_id.borrow_args(2)
  args.set_i32(0, group_position)
  args.set_i32(1, child_position)
  let value = m_cursor_tree_adapter__get_child_id.invoke_i64(self.0, args)
  m_cursor_tree_adapter__get_child_id.release_args()
  value
}

///|
let m_cursor_tree_adapter__get_child_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorTreeAdapter", b"getChildView", b"(IIZLandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#getChildView(int,%20int,%20boolean,%20android.view.View,%20android.view.ViewGroup)>
pub fn[T3 : @AndroidView.IsView, T4 : @AndroidView.IsViewGroup] CursorTreeAdapter::get_child_view(
  self : CursorTreeAdapter,
  group_position : Int32,
  child_position : Int32,
  is_last_child : Bool,
  convert_view : T3,
  parent : T4,
) -> @AndroidView.View? {
  let args = m_cursor_tree_adapter__get_child_view.borrow_args(5)
  args.set_i32(0, group_position)
  args.set_i32(1, child_position)
  args.set_bool(2, is_last_child)
  let held3 = convert_view.as_view().as_jobject()
  args.set_obj(3, held3)
  let held4 = parent.as_view_group().as_jobject()
  args.set_obj(4, held4)
  let value = m_cursor_tree_adapter__get_child_view.invoke_obj(self.0, args)
  m_cursor_tree_adapter__get_child_view.release_args()
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_cursor_tree_adapter__get_children_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorTreeAdapter", b"getChildrenCount", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#getChildrenCount(int)>
pub fn CursorTreeAdapter::get_children_count(
  self : CursorTreeAdapter,
  group_position : Int32,
) -> Int32 {
  let value = m_cursor_tree_adapter__get_children_count.invoke_i32_i32(
    self.0,
    group_position,
  )
  value
}

///|
let m_cursor_tree_adapter__get_children_cursor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorTreeAdapter", b"getChildrenCursor", b"(Landroid/database/Cursor;)Landroid/database/Cursor;",
  false,
)

///|
/// Gets the Cursor for the children at the given group.
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#getChildrenCursor(android.database.Cursor)>
pub fn[T : @AndroidDatabase.IsCursor] CursorTreeAdapter::get_children_cursor(
  self : CursorTreeAdapter,
  group_cursor : T,
) -> @AndroidDatabase.Cursor? {
  let value = m_cursor_tree_adapter__get_children_cursor.invoke_obj_obj(
    self.0,
    group_cursor.as_cursor().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
let m_cursor_tree_adapter__get_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorTreeAdapter", b"getGroup", b"(I)Landroid/database/Cursor;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#getGroup(int)>
pub fn CursorTreeAdapter::get_group(
  self : CursorTreeAdapter,
  group_position : Int32,
) -> @AndroidDatabase.Cursor? {
  let value = m_cursor_tree_adapter__get_group.invoke_obj_i32(
    self.0,
    group_position,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
let m_cursor_tree_adapter__get_group_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorTreeAdapter", b"getGroupId", b"(I)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#getGroupId(int)>
pub fn CursorTreeAdapter::get_group_id(
  self : CursorTreeAdapter,
  group_position : Int32,
) -> Int64 {
  let value = m_cursor_tree_adapter__get_group_id.invoke_i64_i32(
    self.0,
    group_position,
  )
  value
}

///|
let m_cursor_tree_adapter__get_group_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorTreeAdapter", b"getGroupView", b"(IZLandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#getGroupView(int,%20boolean,%20android.view.View,%20android.view.ViewGroup)>
pub fn[T2 : @AndroidView.IsView, T3 : @AndroidView.IsViewGroup] CursorTreeAdapter::get_group_view(
  self : CursorTreeAdapter,
  group_position : Int32,
  is_expanded : Bool,
  convert_view : T2,
  parent : T3,
) -> @AndroidView.View? {
  let args = m_cursor_tree_adapter__get_group_view.borrow_args(4)
  args.set_i32(0, group_position)
  args.set_bool(1, is_expanded)
  let held2 = convert_view.as_view().as_jobject()
  args.set_obj(2, held2)
  let held3 = parent.as_view_group().as_jobject()
  args.set_obj(3, held3)
  let value = m_cursor_tree_adapter__get_group_view.invoke_obj(self.0, args)
  m_cursor_tree_adapter__get_group_view.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_cursor_tree_adapter__group_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorTreeAdapter", b"getGroupCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#getGroupCount()>
pub fn CursorTreeAdapter::group_count(self : CursorTreeAdapter) -> Int32 {
  let value = m_cursor_tree_adapter__group_count.invoke_i32_0(self.0)
  value
}

///|
let m_cursor_tree_adapter__has_stable_ids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorTreeAdapter", b"hasStableIds", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#hasStableIds()>
pub fn CursorTreeAdapter::has_stable_ids(self : CursorTreeAdapter) -> Bool {
  let value = m_cursor_tree_adapter__has_stable_ids.invoke_bool_0(self.0)
  value
}

///|
let m_cursor_tree_adapter__is_child_selectable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorTreeAdapter", b"isChildSelectable", b"(II)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#isChildSelectable(int,%20int)>
pub fn CursorTreeAdapter::is_child_selectable(
  self : CursorTreeAdapter,
  group_position : Int32,
  child_position : Int32,
) -> Bool {
  let args = m_cursor_tree_adapter__is_child_selectable.borrow_args(2)
  args.set_i32(0, group_position)
  args.set_i32(1, child_position)
  let value = m_cursor_tree_adapter__is_child_selectable.invoke_bool(
    self.0,
    args,
  )
  m_cursor_tree_adapter__is_child_selectable.release_args()
  value
}

///|
let m_cursor_tree_adapter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorTreeAdapter", b"<init>", b"(Landroid/database/Cursor;Landroid/content/Context;)V",
  false,
)

///|
/// Constructor. The adapter will call `Cursor#requery()` on the cursor whenever it changes so that the most recent data is always displayed.
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#CursorTreeAdapter(android.database.Cursor,%20android.content.Context)>
pub fn[T0 : @AndroidDatabase.IsCursor, T1 : @AndroidContent.IsContext] CursorTreeAdapter::new(
  cursor : T0,
  context : T1,
) -> CursorTreeAdapter {
  let args = m_cursor_tree_adapter__new.borrow_args(2)
  let held0 = cursor.as_cursor().as_jobject()
  args.set_obj(0, held0)
  let held1 = context.as_context().as_jobject()
  args.set_obj(1, held1)
  let made = m_cursor_tree_adapter__new.invoke_new(args)
  m_cursor_tree_adapter__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => CursorTreeAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CursorTreeAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_cursor_tree_adapter__new_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorTreeAdapter", b"<init>", b"(Landroid/database/Cursor;Landroid/content/Context;Z)V",
  false,
)

///|
/// Constructor.
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#CursorTreeAdapter(android.database.Cursor,%20android.content.Context,%20boolean)>
pub fn[T0 : @AndroidDatabase.IsCursor, T1 : @AndroidContent.IsContext] CursorTreeAdapter::new_bool(
  cursor : T0,
  context : T1,
  auto_requery : Bool,
) -> CursorTreeAdapter {
  let args = m_cursor_tree_adapter__new_bool.borrow_args(3)
  let held0 = cursor.as_cursor().as_jobject()
  args.set_obj(0, held0)
  let held1 = context.as_context().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, auto_requery)
  let made = m_cursor_tree_adapter__new_bool.invoke_new(args)
  m_cursor_tree_adapter__new_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => CursorTreeAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CursorTreeAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_cursor_tree_adapter__new_child_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorTreeAdapter", b"newChildView", b"(Landroid/content/Context;Landroid/database/Cursor;ZLandroid/view/ViewGroup;)Landroid/view/View;",
  false,
)

///|
/// Makes a new child view to hold the data pointed to by cursor.
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#newChildView(android.content.Context,%20android.database.Cursor,%20boolean,%20android.view.ViewGroup)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidDatabase.IsCursor,
  T3 : @AndroidView.IsViewGroup,
] CursorTreeAdapter::new_child_view(
  self : CursorTreeAdapter,
  context : T0,
  cursor : T1,
  is_last_child : Bool,
  parent : T3,
) -> @AndroidView.View? {
  let args = m_cursor_tree_adapter__new_child_view.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = cursor.as_cursor().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, is_last_child)
  let held3 = parent.as_view_group().as_jobject()
  args.set_obj(3, held3)
  let value = m_cursor_tree_adapter__new_child_view.invoke_obj(self.0, args)
  m_cursor_tree_adapter__new_child_view.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_cursor_tree_adapter__new_group_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorTreeAdapter", b"newGroupView", b"(Landroid/content/Context;Landroid/database/Cursor;ZLandroid/view/ViewGroup;)Landroid/view/View;",
  false,
)

///|
/// Makes a new group view to hold the group data pointed to by cursor.
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#newGroupView(android.content.Context,%20android.database.Cursor,%20boolean,%20android.view.ViewGroup)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidDatabase.IsCursor,
  T3 : @AndroidView.IsViewGroup,
] CursorTreeAdapter::new_group_view(
  self : CursorTreeAdapter,
  context : T0,
  cursor : T1,
  is_expanded : Bool,
  parent : T3,
) -> @AndroidView.View? {
  let args = m_cursor_tree_adapter__new_group_view.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = cursor.as_cursor().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, is_expanded)
  let held3 = parent.as_view_group().as_jobject()
  args.set_obj(3, held3)
  let value = m_cursor_tree_adapter__new_group_view.invoke_obj(self.0, args)
  m_cursor_tree_adapter__new_group_view.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_cursor_tree_adapter__notify_data_set_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorTreeAdapter", b"notifyDataSetChanged", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#notifyDataSetChanged()>
pub fn CursorTreeAdapter::notify_data_set_changed(
  self : CursorTreeAdapter,
) -> Unit {
  m_cursor_tree_adapter__notify_data_set_changed.invoke_void_0(self.0)
}

///|
let m_cursor_tree_adapter__notify_data_set_changed_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorTreeAdapter", b"notifyDataSetChanged", b"(Z)V", false,
)

///|
/// Notifies a data set change, but with the option of not releasing any cached cursors.
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#notifyDataSetChanged(boolean)>
pub fn CursorTreeAdapter::notify_data_set_changed_bool(
  self : CursorTreeAdapter,
  release_cursors : Bool,
) -> Unit {
  m_cursor_tree_adapter__notify_data_set_changed_bool.invoke_void_bool(
    self.0,
    release_cursors,
  )
}

///|
let m_cursor_tree_adapter__notify_data_set_invalidated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorTreeAdapter", b"notifyDataSetInvalidated", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#notifyDataSetInvalidated()>
pub fn CursorTreeAdapter::notify_data_set_invalidated(
  self : CursorTreeAdapter,
) -> Unit {
  m_cursor_tree_adapter__notify_data_set_invalidated.invoke_void_0(self.0)
}

///|
let m_cursor_tree_adapter__on_group_collapsed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorTreeAdapter", b"onGroupCollapsed", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#onGroupCollapsed(int)>
pub fn CursorTreeAdapter::on_group_collapsed(
  self : CursorTreeAdapter,
  group_position : Int32,
) -> Unit {
  m_cursor_tree_adapter__on_group_collapsed.invoke_void_i32(
    self.0,
    group_position,
  )
}

///|
let m_cursor_tree_adapter__run_query_on_background_thread : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorTreeAdapter", b"runQueryOnBackgroundThread", b"(Ljava/lang/CharSequence;)Landroid/database/Cursor;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#runQueryOnBackgroundThread(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] CursorTreeAdapter::run_query_on_background_thread(
  self : CursorTreeAdapter,
  constraint : T,
) -> @AndroidDatabase.Cursor? {
  let value = m_cursor_tree_adapter__run_query_on_background_thread.invoke_obj_obj(
    self.0,
    constraint.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
let m_cursor_tree_adapter__set_children_cursor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorTreeAdapter", b"setChildrenCursor", b"(ILandroid/database/Cursor;)V",
  false,
)

///|
/// Sets the children Cursor for a particular group.
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#setChildrenCursor(int,%20android.database.Cursor)>
pub fn[T : @AndroidDatabase.IsCursor] CursorTreeAdapter::set_children_cursor(
  self : CursorTreeAdapter,
  group_position : Int32,
  children_cursor : T,
) -> Unit {
  m_cursor_tree_adapter__set_children_cursor.invoke_void_i32_obj(
    self.0,
    group_position,
    children_cursor.as_cursor().as_jobject(),
  )
}

///|
let m_cursor_tree_adapter__set_filter_query_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorTreeAdapter", b"setFilterQueryProvider", b"(Landroid/widget/FilterQueryProvider;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#setFilterQueryProvider(android.widget.FilterQueryProvider)>
pub fn[T : IsFilterQueryProvider] CursorTreeAdapter::set_filter_query_provider(
  self : CursorTreeAdapter,
  filter_query_provider : T,
) -> Unit {
  m_cursor_tree_adapter__set_filter_query_provider.invoke_void_obj(
    self.0,
    filter_query_provider.as_filter_query_provider().as_jobject(),
  )
}

///|
let m_cursor_tree_adapter__set_group_cursor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/CursorTreeAdapter", b"setGroupCursor", b"(Landroid/database/Cursor;)V",
  false,
)

///|
/// Sets the group Cursor.
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#setGroupCursor(android.database.Cursor)>
pub fn[T : @AndroidDatabase.IsCursor] CursorTreeAdapter::set_group_cursor(
  self : CursorTreeAdapter,
  cursor : T,
) -> Unit {
  m_cursor_tree_adapter__set_group_cursor.invoke_void_obj(
    self.0,
    cursor.as_cursor().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] CursorTreeAdapter::cast(
  obj : T,
) -> CursorTreeAdapter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#registerDataSetObserver(android.database.DataSetObserver)>
pub fn[T : @AndroidDatabase.IsDataSetObserver] CursorTreeAdapter::register_data_set_observer(
  self : CursorTreeAdapter,
  observer : T,
) -> Unit {
  self.as_base_expandable_list_adapter().register_data_set_observer(observer)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#unregisterDataSetObserver(android.database.DataSetObserver)>
pub fn[T : @AndroidDatabase.IsDataSetObserver] CursorTreeAdapter::unregister_data_set_observer(
  self : CursorTreeAdapter,
  observer : T,
) -> Unit {
  self.as_base_expandable_list_adapter().unregister_data_set_observer(observer)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#areAllItemsEnabled()>
pub fn CursorTreeAdapter::are_all_items_enabled(
  self : CursorTreeAdapter,
) -> Bool {
  self.as_base_expandable_list_adapter().are_all_items_enabled()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#onGroupExpanded(int)>
pub fn CursorTreeAdapter::on_group_expanded(
  self : CursorTreeAdapter,
  group_position : Int32,
) -> Unit {
  self.as_base_expandable_list_adapter().on_group_expanded(group_position)
}

///|
/// Override this method if you foresee a clash in IDs based on this scheme:
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#getCombinedChildId(long,%20long)>
pub fn CursorTreeAdapter::get_combined_child_id(
  self : CursorTreeAdapter,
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
pub fn CursorTreeAdapter::get_combined_group_id(
  self : CursorTreeAdapter,
  group_id : Int64,
) -> Int64 {
  self.as_base_expandable_list_adapter().get_combined_group_id(group_id)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#isEmpty()>
pub fn CursorTreeAdapter::is_empty(self : CursorTreeAdapter) -> Bool {
  self.as_base_expandable_list_adapter().is_empty()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#getChildType(int,%20int)>
pub fn CursorTreeAdapter::get_child_type(
  self : CursorTreeAdapter,
  group_position : Int32,
  child_position : Int32,
) -> Int32 {
  self
  .as_base_expandable_list_adapter()
  .get_child_type(group_position, child_position)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#getChildTypeCount()>
pub fn CursorTreeAdapter::child_type_count(self : CursorTreeAdapter) -> Int32 {
  self.as_base_expandable_list_adapter().child_type_count()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#getGroupType(int)>
pub fn CursorTreeAdapter::get_group_type(
  self : CursorTreeAdapter,
  group_position : Int32,
) -> Int32 {
  self.as_base_expandable_list_adapter().get_group_type(group_position)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#getGroupTypeCount()>
pub fn CursorTreeAdapter::group_type_count(self : CursorTreeAdapter) -> Int32 {
  self.as_base_expandable_list_adapter().group_type_count()
}
