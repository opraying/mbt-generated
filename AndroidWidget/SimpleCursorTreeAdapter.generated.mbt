///|
/// An easy adapter to map columns from a cursor to TextViews or ImageViews defined in an XML file.
/// Docs: <https://developer.android.com/reference/android/widget/SimpleCursorTreeAdapter>
/// java: android.widget.SimpleCursorTreeAdapter
pub struct SimpleCursorTreeAdapter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SimpleCursorTreeAdapter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SimpleCursorTreeAdapter with fn from_jobject(
  obj,
) {
  SimpleCursorTreeAdapter(obj)
}

///|
pub impl @JniRuntime.JavaObject for SimpleCursorTreeAdapter with fn static_class_name() {
  Some(b"android/widget/SimpleCursorTreeAdapter")
}

///|
pub impl Eq for SimpleCursorTreeAdapter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SimpleCursorTreeAdapter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SimpleCursorTreeAdapter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SimpleCursorTreeAdapter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SimpleCursorTreeAdapter with Eq::{equal, not_equal}

///|
pub extend SimpleCursorTreeAdapter with Hash::{hash_combine, hash}

///|
pub extend SimpleCursorTreeAdapter with Show::{output, to_string}

///|
pub impl @debug.Debug for SimpleCursorTreeAdapter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SimpleCursorTreeAdapter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SimpleCursorTreeAdapter with @debug.Debug::{to_repr}

///|
pub(open) trait IsSimpleCursorTreeAdapter {
  fn as_simple_cursor_tree_adapter(Self) -> SimpleCursorTreeAdapter
}

///|
pub impl IsSimpleCursorTreeAdapter for SimpleCursorTreeAdapter with fn as_simple_cursor_tree_adapter(
  self,
) {
  self
}

///|
pub extend SimpleCursorTreeAdapter with IsSimpleCursorTreeAdapter::{
  as_simple_cursor_tree_adapter,
}

///|
pub impl IsBaseExpandableListAdapter for SimpleCursorTreeAdapter with fn as_base_expandable_list_adapter(
  self,
) {
  BaseExpandableListAdapter::from_jobject(self.0)
}

///|
pub extend SimpleCursorTreeAdapter with IsBaseExpandableListAdapter::{
  as_base_expandable_list_adapter,
}

///|
pub impl IsCursorTreeAdapter for SimpleCursorTreeAdapter with fn as_cursor_tree_adapter(
  self,
) {
  CursorTreeAdapter::from_jobject(self.0)
}

///|
pub extend SimpleCursorTreeAdapter with IsCursorTreeAdapter::{
  as_cursor_tree_adapter,
}

///|
pub impl IsExpandableListAdapter for SimpleCursorTreeAdapter with fn as_expandable_list_adapter(
  self,
) {
  ExpandableListAdapter::from_jobject(self.0)
}

///|
pub extend SimpleCursorTreeAdapter with IsExpandableListAdapter::{
  as_expandable_list_adapter,
}

///|
pub impl IsFilterable for SimpleCursorTreeAdapter with fn as_filterable(self) {
  Filterable::from_jobject(self.0)
}

///|
pub extend SimpleCursorTreeAdapter with IsFilterable::{as_filterable}

///|
pub impl IsHeterogeneousExpandableList for SimpleCursorTreeAdapter with fn as_heterogeneous_expandable_list(
  self,
) {
  HeterogeneousExpandableList::from_jobject(self.0)
}

///|
pub extend SimpleCursorTreeAdapter with IsHeterogeneousExpandableList::{
  as_heterogeneous_expandable_list,
}

///|
pub impl IsResourceCursorTreeAdapter for SimpleCursorTreeAdapter with fn as_resource_cursor_tree_adapter(
  self,
) {
  ResourceCursorTreeAdapter::from_jobject(self.0)
}

///|
pub extend SimpleCursorTreeAdapter with IsResourceCursorTreeAdapter::{
  as_resource_cursor_tree_adapter,
}

///|
pub impl @JavaLang.IsObject for SimpleCursorTreeAdapter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SimpleCursorTreeAdapter with @JavaLang.IsObject::{as_object}

///|
let m_simple_cursor_tree_adapter__bind_child_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleCursorTreeAdapter", b"bindChildView", b"(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/SimpleCursorTreeAdapter#bindChildView(android.view.View,%20android.content.Context,%20android.database.Cursor,%20boolean)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidContent.IsContext,
  T2 : @AndroidDatabase.IsCursor,
] SimpleCursorTreeAdapter::bind_child_view(
  self : SimpleCursorTreeAdapter,
  view : T0,
  context : T1,
  cursor : T2,
  is_last_child : Bool,
) -> Unit {
  let args = m_simple_cursor_tree_adapter__bind_child_view.borrow_args(4)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = context.as_context().as_jobject()
  args.set_obj(1, held1)
  let held2 = cursor.as_cursor().as_jobject()
  args.set_obj(2, held2)
  args.set_bool(3, is_last_child)
  m_simple_cursor_tree_adapter__bind_child_view.invoke_void(self.0, args)
  m_simple_cursor_tree_adapter__bind_child_view.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_simple_cursor_tree_adapter__bind_group_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleCursorTreeAdapter", b"bindGroupView", b"(Landroid/view/View;Landroid/content/Context;Landroid/database/Cursor;Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/SimpleCursorTreeAdapter#bindGroupView(android.view.View,%20android.content.Context,%20android.database.Cursor,%20boolean)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidContent.IsContext,
  T2 : @AndroidDatabase.IsCursor,
] SimpleCursorTreeAdapter::bind_group_view(
  self : SimpleCursorTreeAdapter,
  view : T0,
  context : T1,
  cursor : T2,
  is_expanded : Bool,
) -> Unit {
  let args = m_simple_cursor_tree_adapter__bind_group_view.borrow_args(4)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = context.as_context().as_jobject()
  args.set_obj(1, held1)
  let held2 = cursor.as_cursor().as_jobject()
  args.set_obj(2, held2)
  args.set_bool(3, is_expanded)
  m_simple_cursor_tree_adapter__bind_group_view.invoke_void(self.0, args)
  m_simple_cursor_tree_adapter__bind_group_view.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_simple_cursor_tree_adapter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleCursorTreeAdapter", b"<init>", b"(Landroid/content/Context;Landroid/database/Cursor;I[Ljava/lang/String;[II[Ljava/lang/String;[I)V",
  false,
)

///|
/// Constructor.
/// Docs: <https://developer.android.com/reference/android/widget/SimpleCursorTreeAdapter#SimpleCursorTreeAdapter(android.content.Context,%20android.database.Cursor,%20int,%20java.lang.String[],%20int[],%20int,%20java.lang.String[],%20int[])>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidDatabase.IsCursor] SimpleCursorTreeAdapter::new(
  context : T0,
  cursor : T1,
  group_layout : Int32,
  group_from : @JniRuntime.JObjectArray[@JavaLang.JString],
  group_to : @JniRuntime.JIntArray,
  child_layout : Int32,
  child_from : @JniRuntime.JObjectArray[@JavaLang.JString],
  child_to : @JniRuntime.JIntArray,
) -> SimpleCursorTreeAdapter {
  let args = m_simple_cursor_tree_adapter__new.borrow_args(8)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = cursor.as_cursor().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, group_layout)
  let held3 = group_from.as_jobject()
  args.set_obj(3, held3)
  let held4 = group_to.as_jobject()
  args.set_obj(4, held4)
  args.set_i32(5, child_layout)
  let held6 = child_from.as_jobject()
  args.set_obj(6, held6)
  let held7 = child_to.as_jobject()
  args.set_obj(7, held7)
  let made = m_simple_cursor_tree_adapter__new.invoke_new(args)
  m_simple_cursor_tree_adapter__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held6)
  @JniRuntime.keepalive(held7)
  match made {
    Some(obj) => SimpleCursorTreeAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SimpleCursorTreeAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_simple_cursor_tree_adapter__new_int_array_string_array_int_int_array_string_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleCursorTreeAdapter", b"<init>", b"(Landroid/content/Context;Landroid/database/Cursor;II[Ljava/lang/String;[II[Ljava/lang/String;[I)V",
  false,
)

///|
/// Constructor.
/// Docs: <https://developer.android.com/reference/android/widget/SimpleCursorTreeAdapter#SimpleCursorTreeAdapter(android.content.Context,%20android.database.Cursor,%20int,%20int,%20java.lang.String[],%20int[],%20int,%20java.lang.String[],%20int[])>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidDatabase.IsCursor] SimpleCursorTreeAdapter::new_int_array_string_array_int_int_array_string_array_int(
  context : T0,
  cursor : T1,
  collapsed_group_layout : Int32,
  expanded_group_layout : Int32,
  group_from : @JniRuntime.JObjectArray[@JavaLang.JString],
  group_to : @JniRuntime.JIntArray,
  child_layout : Int32,
  child_from : @JniRuntime.JObjectArray[@JavaLang.JString],
  child_to : @JniRuntime.JIntArray,
) -> SimpleCursorTreeAdapter {
  let args = m_simple_cursor_tree_adapter__new_int_array_string_array_int_int_array_string_array_int.borrow_args(
    9,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = cursor.as_cursor().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, collapsed_group_layout)
  args.set_i32(3, expanded_group_layout)
  let held4 = group_from.as_jobject()
  args.set_obj(4, held4)
  let held5 = group_to.as_jobject()
  args.set_obj(5, held5)
  args.set_i32(6, child_layout)
  let held7 = child_from.as_jobject()
  args.set_obj(7, held7)
  let held8 = child_to.as_jobject()
  args.set_obj(8, held8)
  let made = m_simple_cursor_tree_adapter__new_int_array_string_array_int_int_array_string_array_int.invoke_new(
    args,
  )
  m_simple_cursor_tree_adapter__new_int_array_string_array_int_int_array_string_array_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held7)
  @JniRuntime.keepalive(held8)
  match made {
    Some(obj) => SimpleCursorTreeAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SimpleCursorTreeAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_simple_cursor_tree_adapter__new_int_array_string_array_int_int_int_array_string_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleCursorTreeAdapter", b"<init>", b"(Landroid/content/Context;Landroid/database/Cursor;II[Ljava/lang/String;[III[Ljava/lang/String;[I)V",
  false,
)

///|
/// Constructor.
/// Docs: <https://developer.android.com/reference/android/widget/SimpleCursorTreeAdapter#SimpleCursorTreeAdapter(android.content.Context,%20android.database.Cursor,%20int,%20int,%20java.lang.String[],%20int[],%20int,%20int,%20java.lang.String[],%20int[])>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidDatabase.IsCursor] SimpleCursorTreeAdapter::new_int_array_string_array_int_int_int_array_string_array_int(
  context : T0,
  cursor : T1,
  collapsed_group_layout : Int32,
  expanded_group_layout : Int32,
  group_from : @JniRuntime.JObjectArray[@JavaLang.JString],
  group_to : @JniRuntime.JIntArray,
  child_layout : Int32,
  last_child_layout : Int32,
  child_from : @JniRuntime.JObjectArray[@JavaLang.JString],
  child_to : @JniRuntime.JIntArray,
) -> SimpleCursorTreeAdapter {
  let args = m_simple_cursor_tree_adapter__new_int_array_string_array_int_int_int_array_string_array_int.borrow_args(
    10,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = cursor.as_cursor().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, collapsed_group_layout)
  args.set_i32(3, expanded_group_layout)
  let held4 = group_from.as_jobject()
  args.set_obj(4, held4)
  let held5 = group_to.as_jobject()
  args.set_obj(5, held5)
  args.set_i32(6, child_layout)
  args.set_i32(7, last_child_layout)
  let held8 = child_from.as_jobject()
  args.set_obj(8, held8)
  let held9 = child_to.as_jobject()
  args.set_obj(9, held9)
  let made = m_simple_cursor_tree_adapter__new_int_array_string_array_int_int_int_array_string_array_int.invoke_new(
    args,
  )
  m_simple_cursor_tree_adapter__new_int_array_string_array_int_int_int_array_string_array_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held8)
  @JniRuntime.keepalive(held9)
  match made {
    Some(obj) => SimpleCursorTreeAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SimpleCursorTreeAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_simple_cursor_tree_adapter__set_view_binder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleCursorTreeAdapter", b"setViewBinder", b"(Landroid/widget/SimpleCursorTreeAdapter$ViewBinder;)V",
  false,
)

///|
/// Sets the binder used to bind data to views.
/// Docs: <https://developer.android.com/reference/android/widget/SimpleCursorTreeAdapter#setViewBinder(android.widget.SimpleCursorTreeAdapter.ViewBinder)>
pub fn[T : IsSimpleCursorTreeAdapter_ViewBinder] SimpleCursorTreeAdapter::set_view_binder(
  self : SimpleCursorTreeAdapter,
  view_binder : T,
) -> Unit {
  m_simple_cursor_tree_adapter__set_view_binder.invoke_void_obj(
    self.0,
    view_binder.as_simple_cursor_tree_adapter_view_binder().as_jobject(),
  )
}

///|
let m_simple_cursor_tree_adapter__set_view_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleCursorTreeAdapter", b"setViewImage", b"(Landroid/widget/ImageView;Ljava/lang/String;)V",
  false,
)

///|
/// Called by bindView() to set the image for an ImageView.
/// Docs: <https://developer.android.com/reference/android/widget/SimpleCursorTreeAdapter#setViewImage(android.widget.ImageView,%20java.lang.String)>
pub fn[T : IsImageView] SimpleCursorTreeAdapter::set_view_image(
  self : SimpleCursorTreeAdapter,
  v : T,
  value : String,
) -> Unit {
  let args = m_simple_cursor_tree_adapter__set_view_image.borrow_args(2)
  let held0 = v.as_image_view().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, value)
  m_simple_cursor_tree_adapter__set_view_image.invoke_void(self.0, args)
  args.drop_locals()
  m_simple_cursor_tree_adapter__set_view_image.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_simple_cursor_tree_adapter__set_view_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleCursorTreeAdapter", b"setViewText", b"(Landroid/widget/TextView;Ljava/lang/String;)V",
  false,
)

///|
/// Called by bindView() to set the text for a TextView but only if there is no existing ViewBinder or if the existing ViewBinder cannot handle binding to a TextView.
/// Docs: <https://developer.android.com/reference/android/widget/SimpleCursorTreeAdapter#setViewText(android.widget.TextView,%20java.lang.String)>
pub fn[T : IsTextView] SimpleCursorTreeAdapter::set_view_text(
  self : SimpleCursorTreeAdapter,
  v : T,
  text : String,
) -> Unit {
  let args = m_simple_cursor_tree_adapter__set_view_text.borrow_args(2)
  let held0 = v.as_text_view().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, text)
  m_simple_cursor_tree_adapter__set_view_text.invoke_void(self.0, args)
  args.drop_locals()
  m_simple_cursor_tree_adapter__set_view_text.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_simple_cursor_tree_adapter__view_binder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleCursorTreeAdapter", b"getViewBinder", b"()Landroid/widget/SimpleCursorTreeAdapter$ViewBinder;",
  false,
)

///|
/// Returns the `ViewBinder` used to bind data to views.
/// Docs: <https://developer.android.com/reference/android/widget/SimpleCursorTreeAdapter#getViewBinder()>
pub fn SimpleCursorTreeAdapter::view_binder(
  self : SimpleCursorTreeAdapter,
) -> SimpleCursorTreeAdapter_ViewBinder? {
  let value = m_simple_cursor_tree_adapter__view_binder.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SimpleCursorTreeAdapter_ViewBinder::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SimpleCursorTreeAdapter::cast(
  obj : T,
) -> SimpleCursorTreeAdapter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ResourceCursorTreeAdapter#newChildView(android.content.Context,%20android.database.Cursor,%20boolean,%20android.view.ViewGroup)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidDatabase.IsCursor,
  T3 : @AndroidView.IsViewGroup,
] SimpleCursorTreeAdapter::new_child_view(
  self : SimpleCursorTreeAdapter,
  context : T0,
  cursor : T1,
  is_last_child : Bool,
  parent : T3,
) -> @AndroidView.View? {
  self
  .as_resource_cursor_tree_adapter()
  .new_child_view(context, cursor, is_last_child, parent)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ResourceCursorTreeAdapter#newGroupView(android.content.Context,%20android.database.Cursor,%20boolean,%20android.view.ViewGroup)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidDatabase.IsCursor,
  T3 : @AndroidView.IsViewGroup,
] SimpleCursorTreeAdapter::new_group_view(
  self : SimpleCursorTreeAdapter,
  context : T0,
  cursor : T1,
  is_expanded : Bool,
  parent : T3,
) -> @AndroidView.View? {
  self
  .as_resource_cursor_tree_adapter()
  .new_group_view(context, cursor, is_expanded, parent)
}

///|
/// Gets the Cursor for the children at the given group.
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#getChildrenCursor(android.database.Cursor)>
pub fn[T : @AndroidDatabase.IsCursor] SimpleCursorTreeAdapter::get_children_cursor(
  self : SimpleCursorTreeAdapter,
  group_cursor : T,
) -> @AndroidDatabase.Cursor? {
  self.as_cursor_tree_adapter().get_children_cursor(group_cursor)
}

///|
/// Sets the group Cursor.
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#setGroupCursor(android.database.Cursor)>
pub fn[T : @AndroidDatabase.IsCursor] SimpleCursorTreeAdapter::set_group_cursor(
  self : SimpleCursorTreeAdapter,
  cursor : T,
) -> Unit {
  self.as_cursor_tree_adapter().set_group_cursor(cursor)
}

///|
/// Sets the children Cursor for a particular group.
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#setChildrenCursor(int,%20android.database.Cursor)>
pub fn[T : @AndroidDatabase.IsCursor] SimpleCursorTreeAdapter::set_children_cursor(
  self : SimpleCursorTreeAdapter,
  group_position : Int32,
  children_cursor : T,
) -> Unit {
  self
  .as_cursor_tree_adapter()
  .set_children_cursor(group_position, children_cursor)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#getChild(int,%20int)>
pub fn SimpleCursorTreeAdapter::get_child(
  self : SimpleCursorTreeAdapter,
  group_position : Int32,
  child_position : Int32,
) -> @AndroidDatabase.Cursor? {
  self.as_cursor_tree_adapter().get_child(group_position, child_position)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#getChildId(int,%20int)>
pub fn SimpleCursorTreeAdapter::get_child_id(
  self : SimpleCursorTreeAdapter,
  group_position : Int32,
  child_position : Int32,
) -> Int64 {
  self.as_cursor_tree_adapter().get_child_id(group_position, child_position)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#getChildrenCount(int)>
pub fn SimpleCursorTreeAdapter::get_children_count(
  self : SimpleCursorTreeAdapter,
  group_position : Int32,
) -> Int32 {
  self.as_cursor_tree_adapter().get_children_count(group_position)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#getGroup(int)>
pub fn SimpleCursorTreeAdapter::get_group(
  self : SimpleCursorTreeAdapter,
  group_position : Int32,
) -> @AndroidDatabase.Cursor? {
  self.as_cursor_tree_adapter().get_group(group_position)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#getGroupCount()>
pub fn SimpleCursorTreeAdapter::group_count(
  self : SimpleCursorTreeAdapter,
) -> Int32 {
  self.as_cursor_tree_adapter().group_count()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#getGroupId(int)>
pub fn SimpleCursorTreeAdapter::get_group_id(
  self : SimpleCursorTreeAdapter,
  group_position : Int32,
) -> Int64 {
  self.as_cursor_tree_adapter().get_group_id(group_position)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#getGroupView(int,%20boolean,%20android.view.View,%20android.view.ViewGroup)>
pub fn[T2 : @AndroidView.IsView, T3 : @AndroidView.IsViewGroup] SimpleCursorTreeAdapter::get_group_view(
  self : SimpleCursorTreeAdapter,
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
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#getChildView(int,%20int,%20boolean,%20android.view.View,%20android.view.ViewGroup)>
pub fn[T3 : @AndroidView.IsView, T4 : @AndroidView.IsViewGroup] SimpleCursorTreeAdapter::get_child_view(
  self : SimpleCursorTreeAdapter,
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
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#isChildSelectable(int,%20int)>
pub fn SimpleCursorTreeAdapter::is_child_selectable(
  self : SimpleCursorTreeAdapter,
  group_position : Int32,
  child_position : Int32,
) -> Bool {
  self
  .as_cursor_tree_adapter()
  .is_child_selectable(group_position, child_position)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#hasStableIds()>
pub fn SimpleCursorTreeAdapter::has_stable_ids(
  self : SimpleCursorTreeAdapter,
) -> Bool {
  self.as_cursor_tree_adapter().has_stable_ids()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#notifyDataSetChanged()>
pub fn SimpleCursorTreeAdapter::notify_data_set_changed(
  self : SimpleCursorTreeAdapter,
) -> Unit {
  self.as_cursor_tree_adapter().notify_data_set_changed()
}

///|
/// Notifies a data set change, but with the option of not releasing any cached cursors.
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#notifyDataSetChanged(boolean)>
pub fn SimpleCursorTreeAdapter::notify_data_set_changed_bool(
  self : SimpleCursorTreeAdapter,
  release_cursors : Bool,
) -> Unit {
  self.as_cursor_tree_adapter().notify_data_set_changed_bool(release_cursors)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#notifyDataSetInvalidated()>
pub fn SimpleCursorTreeAdapter::notify_data_set_invalidated(
  self : SimpleCursorTreeAdapter,
) -> Unit {
  self.as_cursor_tree_adapter().notify_data_set_invalidated()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#onGroupCollapsed(int)>
pub fn SimpleCursorTreeAdapter::on_group_collapsed(
  self : SimpleCursorTreeAdapter,
  group_position : Int32,
) -> Unit {
  self.as_cursor_tree_adapter().on_group_collapsed(group_position)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#convertToString(android.database.Cursor)>
pub fn[T : @AndroidDatabase.IsCursor] SimpleCursorTreeAdapter::convert_to_string(
  self : SimpleCursorTreeAdapter,
  cursor : T,
) -> String? {
  self.as_cursor_tree_adapter().convert_to_string(cursor)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#runQueryOnBackgroundThread(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SimpleCursorTreeAdapter::run_query_on_background_thread(
  self : SimpleCursorTreeAdapter,
  constraint : T,
) -> @AndroidDatabase.Cursor? {
  self.as_cursor_tree_adapter().run_query_on_background_thread(constraint)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#getFilter()>
pub fn SimpleCursorTreeAdapter::filter(
  self : SimpleCursorTreeAdapter,
) -> Filter? {
  self.as_cursor_tree_adapter().filter()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#getFilterQueryProvider()>
pub fn SimpleCursorTreeAdapter::filter_query_provider(
  self : SimpleCursorTreeAdapter,
) -> FilterQueryProvider? {
  self.as_cursor_tree_adapter().filter_query_provider()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#setFilterQueryProvider(android.widget.FilterQueryProvider)>
pub fn[T : IsFilterQueryProvider] SimpleCursorTreeAdapter::set_filter_query_provider(
  self : SimpleCursorTreeAdapter,
  filter_query_provider : T,
) -> Unit {
  self.as_cursor_tree_adapter().set_filter_query_provider(filter_query_provider)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#changeCursor(android.database.Cursor)>
pub fn[T : @AndroidDatabase.IsCursor] SimpleCursorTreeAdapter::change_cursor(
  self : SimpleCursorTreeAdapter,
  cursor : T,
) -> Unit {
  self.as_cursor_tree_adapter().change_cursor(cursor)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/CursorTreeAdapter#getCursor()>
pub fn SimpleCursorTreeAdapter::cursor(
  self : SimpleCursorTreeAdapter,
) -> @AndroidDatabase.Cursor? {
  self.as_cursor_tree_adapter().cursor()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#registerDataSetObserver(android.database.DataSetObserver)>
pub fn[T : @AndroidDatabase.IsDataSetObserver] SimpleCursorTreeAdapter::register_data_set_observer(
  self : SimpleCursorTreeAdapter,
  observer : T,
) -> Unit {
  self.as_base_expandable_list_adapter().register_data_set_observer(observer)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#unregisterDataSetObserver(android.database.DataSetObserver)>
pub fn[T : @AndroidDatabase.IsDataSetObserver] SimpleCursorTreeAdapter::unregister_data_set_observer(
  self : SimpleCursorTreeAdapter,
  observer : T,
) -> Unit {
  self.as_base_expandable_list_adapter().unregister_data_set_observer(observer)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#areAllItemsEnabled()>
pub fn SimpleCursorTreeAdapter::are_all_items_enabled(
  self : SimpleCursorTreeAdapter,
) -> Bool {
  self.as_base_expandable_list_adapter().are_all_items_enabled()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#onGroupExpanded(int)>
pub fn SimpleCursorTreeAdapter::on_group_expanded(
  self : SimpleCursorTreeAdapter,
  group_position : Int32,
) -> Unit {
  self.as_base_expandable_list_adapter().on_group_expanded(group_position)
}

///|
/// Override this method if you foresee a clash in IDs based on this scheme:
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#getCombinedChildId(long,%20long)>
pub fn SimpleCursorTreeAdapter::get_combined_child_id(
  self : SimpleCursorTreeAdapter,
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
pub fn SimpleCursorTreeAdapter::get_combined_group_id(
  self : SimpleCursorTreeAdapter,
  group_id : Int64,
) -> Int64 {
  self.as_base_expandable_list_adapter().get_combined_group_id(group_id)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#isEmpty()>
pub fn SimpleCursorTreeAdapter::is_empty(
  self : SimpleCursorTreeAdapter,
) -> Bool {
  self.as_base_expandable_list_adapter().is_empty()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#getChildType(int,%20int)>
pub fn SimpleCursorTreeAdapter::get_child_type(
  self : SimpleCursorTreeAdapter,
  group_position : Int32,
  child_position : Int32,
) -> Int32 {
  self
  .as_base_expandable_list_adapter()
  .get_child_type(group_position, child_position)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#getChildTypeCount()>
pub fn SimpleCursorTreeAdapter::child_type_count(
  self : SimpleCursorTreeAdapter,
) -> Int32 {
  self.as_base_expandable_list_adapter().child_type_count()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#getGroupType(int)>
pub fn SimpleCursorTreeAdapter::get_group_type(
  self : SimpleCursorTreeAdapter,
  group_position : Int32,
) -> Int32 {
  self.as_base_expandable_list_adapter().get_group_type(group_position)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#getGroupTypeCount()>
pub fn SimpleCursorTreeAdapter::group_type_count(
  self : SimpleCursorTreeAdapter,
) -> Int32 {
  self.as_base_expandable_list_adapter().group_type_count()
}
