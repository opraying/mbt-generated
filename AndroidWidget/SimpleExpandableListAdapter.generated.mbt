///|
/// An easy adapter to map static data to group and child views defined in an XML file.
/// Docs: <https://developer.android.com/reference/android/widget/SimpleExpandableListAdapter>
/// java: android.widget.SimpleExpandableListAdapter
pub struct SimpleExpandableListAdapter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SimpleExpandableListAdapter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SimpleExpandableListAdapter with fn from_jobject(
  obj,
) {
  SimpleExpandableListAdapter(obj)
}

///|
pub impl @JniRuntime.JavaObject for SimpleExpandableListAdapter with fn static_class_name() {
  Some(b"android/widget/SimpleExpandableListAdapter")
}

///|
pub impl Eq for SimpleExpandableListAdapter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SimpleExpandableListAdapter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SimpleExpandableListAdapter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SimpleExpandableListAdapter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SimpleExpandableListAdapter with Eq::{equal, not_equal}

///|
pub extend SimpleExpandableListAdapter with Hash::{hash_combine, hash}

///|
pub extend SimpleExpandableListAdapter with Show::{output, to_string}

///|
pub impl @debug.Debug for SimpleExpandableListAdapter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SimpleExpandableListAdapter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SimpleExpandableListAdapter with @debug.Debug::{to_repr}

///|
pub(open) trait IsSimpleExpandableListAdapter {
  fn as_simple_expandable_list_adapter(Self) -> SimpleExpandableListAdapter
}

///|
pub impl IsSimpleExpandableListAdapter for SimpleExpandableListAdapter with fn as_simple_expandable_list_adapter(
  self,
) {
  self
}

///|
pub extend SimpleExpandableListAdapter with IsSimpleExpandableListAdapter::{
  as_simple_expandable_list_adapter,
}

///|
pub impl IsBaseExpandableListAdapter for SimpleExpandableListAdapter with fn as_base_expandable_list_adapter(
  self,
) {
  BaseExpandableListAdapter::from_jobject(self.0)
}

///|
pub extend SimpleExpandableListAdapter with IsBaseExpandableListAdapter::{
  as_base_expandable_list_adapter,
}

///|
pub impl IsExpandableListAdapter for SimpleExpandableListAdapter with fn as_expandable_list_adapter(
  self,
) {
  ExpandableListAdapter::from_jobject(self.0)
}

///|
pub extend SimpleExpandableListAdapter with IsExpandableListAdapter::{
  as_expandable_list_adapter,
}

///|
pub impl IsHeterogeneousExpandableList for SimpleExpandableListAdapter with fn as_heterogeneous_expandable_list(
  self,
) {
  HeterogeneousExpandableList::from_jobject(self.0)
}

///|
pub extend SimpleExpandableListAdapter with IsHeterogeneousExpandableList::{
  as_heterogeneous_expandable_list,
}

///|
pub impl @JavaLang.IsObject for SimpleExpandableListAdapter with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SimpleExpandableListAdapter with @JavaLang.IsObject::{as_object}

///|
let m_simple_expandable_list_adapter__get_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleExpandableListAdapter", b"getChild", b"(II)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/SimpleExpandableListAdapter#getChild(int,%20int)>
pub fn SimpleExpandableListAdapter::get_child(
  self : SimpleExpandableListAdapter,
  group_position : Int32,
  child_position : Int32,
) -> @JavaLang.Object? {
  let value = m_simple_expandable_list_adapter__get_child.invoke_obj_i32_i32(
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
let m_simple_expandable_list_adapter__get_child_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleExpandableListAdapter", b"getChildId", b"(II)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/SimpleExpandableListAdapter#getChildId(int,%20int)>
pub fn SimpleExpandableListAdapter::get_child_id(
  self : SimpleExpandableListAdapter,
  group_position : Int32,
  child_position : Int32,
) -> Int64 {
  let args = m_simple_expandable_list_adapter__get_child_id.borrow_args(2)
  args.set_i32(0, group_position)
  args.set_i32(1, child_position)
  let value = m_simple_expandable_list_adapter__get_child_id.invoke_i64(
    self.0,
    args,
  )
  m_simple_expandable_list_adapter__get_child_id.release_args()
  value
}

///|
let m_simple_expandable_list_adapter__get_child_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleExpandableListAdapter", b"getChildView", b"(IIZLandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/SimpleExpandableListAdapter#getChildView(int,%20int,%20boolean,%20android.view.View,%20android.view.ViewGroup)>
pub fn[T3 : @AndroidView.IsView, T4 : @AndroidView.IsViewGroup] SimpleExpandableListAdapter::get_child_view(
  self : SimpleExpandableListAdapter,
  group_position : Int32,
  child_position : Int32,
  is_last_child : Bool,
  convert_view : T3,
  parent : T4,
) -> @AndroidView.View? {
  let args = m_simple_expandable_list_adapter__get_child_view.borrow_args(5)
  args.set_i32(0, group_position)
  args.set_i32(1, child_position)
  args.set_bool(2, is_last_child)
  let held3 = convert_view.as_view().as_jobject()
  args.set_obj(3, held3)
  let held4 = parent.as_view_group().as_jobject()
  args.set_obj(4, held4)
  let value = m_simple_expandable_list_adapter__get_child_view.invoke_obj(
    self.0,
    args,
  )
  m_simple_expandable_list_adapter__get_child_view.release_args()
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_simple_expandable_list_adapter__get_children_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleExpandableListAdapter", b"getChildrenCount", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/SimpleExpandableListAdapter#getChildrenCount(int)>
pub fn SimpleExpandableListAdapter::get_children_count(
  self : SimpleExpandableListAdapter,
  group_position : Int32,
) -> Int32 {
  let value = m_simple_expandable_list_adapter__get_children_count.invoke_i32_i32(
    self.0,
    group_position,
  )
  value
}

///|
let m_simple_expandable_list_adapter__get_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleExpandableListAdapter", b"getGroup", b"(I)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/SimpleExpandableListAdapter#getGroup(int)>
pub fn SimpleExpandableListAdapter::get_group(
  self : SimpleExpandableListAdapter,
  group_position : Int32,
) -> @JavaLang.Object? {
  let value = m_simple_expandable_list_adapter__get_group.invoke_obj_i32(
    self.0,
    group_position,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_simple_expandable_list_adapter__get_group_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleExpandableListAdapter", b"getGroupId", b"(I)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/SimpleExpandableListAdapter#getGroupId(int)>
pub fn SimpleExpandableListAdapter::get_group_id(
  self : SimpleExpandableListAdapter,
  group_position : Int32,
) -> Int64 {
  let value = m_simple_expandable_list_adapter__get_group_id.invoke_i64_i32(
    self.0,
    group_position,
  )
  value
}

///|
let m_simple_expandable_list_adapter__get_group_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleExpandableListAdapter", b"getGroupView", b"(IZLandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/SimpleExpandableListAdapter#getGroupView(int,%20boolean,%20android.view.View,%20android.view.ViewGroup)>
pub fn[T2 : @AndroidView.IsView, T3 : @AndroidView.IsViewGroup] SimpleExpandableListAdapter::get_group_view(
  self : SimpleExpandableListAdapter,
  group_position : Int32,
  is_expanded : Bool,
  convert_view : T2,
  parent : T3,
) -> @AndroidView.View? {
  let args = m_simple_expandable_list_adapter__get_group_view.borrow_args(4)
  args.set_i32(0, group_position)
  args.set_bool(1, is_expanded)
  let held2 = convert_view.as_view().as_jobject()
  args.set_obj(2, held2)
  let held3 = parent.as_view_group().as_jobject()
  args.set_obj(3, held3)
  let value = m_simple_expandable_list_adapter__get_group_view.invoke_obj(
    self.0,
    args,
  )
  m_simple_expandable_list_adapter__get_group_view.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_simple_expandable_list_adapter__group_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleExpandableListAdapter", b"getGroupCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/SimpleExpandableListAdapter#getGroupCount()>
pub fn SimpleExpandableListAdapter::group_count(
  self : SimpleExpandableListAdapter,
) -> Int32 {
  let value = m_simple_expandable_list_adapter__group_count.invoke_i32_0(self.0)
  value
}

///|
let m_simple_expandable_list_adapter__has_stable_ids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleExpandableListAdapter", b"hasStableIds", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/SimpleExpandableListAdapter#hasStableIds()>
pub fn SimpleExpandableListAdapter::has_stable_ids(
  self : SimpleExpandableListAdapter,
) -> Bool {
  let value = m_simple_expandable_list_adapter__has_stable_ids.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_simple_expandable_list_adapter__is_child_selectable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleExpandableListAdapter", b"isChildSelectable", b"(II)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/SimpleExpandableListAdapter#isChildSelectable(int,%20int)>
pub fn SimpleExpandableListAdapter::is_child_selectable(
  self : SimpleExpandableListAdapter,
  group_position : Int32,
  child_position : Int32,
) -> Bool {
  let args = m_simple_expandable_list_adapter__is_child_selectable.borrow_args(
    2,
  )
  args.set_i32(0, group_position)
  args.set_i32(1, child_position)
  let value = m_simple_expandable_list_adapter__is_child_selectable.invoke_bool(
    self.0,
    args,
  )
  m_simple_expandable_list_adapter__is_child_selectable.release_args()
  value
}

///|
let m_simple_expandable_list_adapter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleExpandableListAdapter", b"<init>", b"(Landroid/content/Context;Ljava/util/List;I[Ljava/lang/String;[ILjava/util/List;I[Ljava/lang/String;[I)V",
  false,
)

///|
/// Constructor
/// signature: (Landroid/content/Context;Ljava/util/List<+Ljava/util/Map<Ljava/lang/String;*>;>;I[Ljava/lang/String;[ILjava/util/List<+Ljava/util/List<+Ljava/util/Map<Ljava/lang/String;*>;>;>;I[Ljava/lang/String;[I)V
/// Docs: <https://developer.android.com/reference/android/widget/SimpleExpandableListAdapter#SimpleExpandableListAdapter(android.content.Context,%20java.util.List,%20int,%20java.lang.String[],%20int[],%20java.util.List,%20int,%20java.lang.String[],%20int[])>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @JavaUtil.IsList,
  T5 : @JavaUtil.IsList,
] SimpleExpandableListAdapter::new(
  context : T0,
  group_data : T1,
  group_layout : Int32,
  group_from : @JniRuntime.JObjectArray[@JavaLang.JString],
  group_to : @JniRuntime.JIntArray,
  child_data : T5,
  child_layout : Int32,
  child_from : @JniRuntime.JObjectArray[@JavaLang.JString],
  child_to : @JniRuntime.JIntArray,
) -> SimpleExpandableListAdapter {
  let args = m_simple_expandable_list_adapter__new.borrow_args(9)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = group_data.as_list().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, group_layout)
  let held3 = group_from.as_jobject()
  args.set_obj(3, held3)
  let held4 = group_to.as_jobject()
  args.set_obj(4, held4)
  let held5 = child_data.as_list().as_jobject()
  args.set_obj(5, held5)
  args.set_i32(6, child_layout)
  let held7 = child_from.as_jobject()
  args.set_obj(7, held7)
  let held8 = child_to.as_jobject()
  args.set_obj(8, held8)
  let made = m_simple_expandable_list_adapter__new.invoke_new(args)
  m_simple_expandable_list_adapter__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held7)
  @JniRuntime.keepalive(held8)
  match made {
    Some(obj) => SimpleExpandableListAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SimpleExpandableListAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_simple_expandable_list_adapter__new_child_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleExpandableListAdapter", b"newChildView", b"(ZLandroid/view/ViewGroup;)Landroid/view/View;",
  false,
)

///|
/// Instantiates a new View for a child.
/// Docs: <https://developer.android.com/reference/android/widget/SimpleExpandableListAdapter#newChildView(boolean,%20android.view.ViewGroup)>
pub fn[T : @AndroidView.IsViewGroup] SimpleExpandableListAdapter::new_child_view(
  self : SimpleExpandableListAdapter,
  is_last_child : Bool,
  parent : T,
) -> @AndroidView.View? {
  let args = m_simple_expandable_list_adapter__new_child_view.borrow_args(2)
  args.set_bool(0, is_last_child)
  let held1 = parent.as_view_group().as_jobject()
  args.set_obj(1, held1)
  let value = m_simple_expandable_list_adapter__new_child_view.invoke_obj(
    self.0,
    args,
  )
  m_simple_expandable_list_adapter__new_child_view.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_simple_expandable_list_adapter__new_group_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleExpandableListAdapter", b"newGroupView", b"(ZLandroid/view/ViewGroup;)Landroid/view/View;",
  false,
)

///|
/// Instantiates a new View for a group.
/// Docs: <https://developer.android.com/reference/android/widget/SimpleExpandableListAdapter#newGroupView(boolean,%20android.view.ViewGroup)>
pub fn[T : @AndroidView.IsViewGroup] SimpleExpandableListAdapter::new_group_view(
  self : SimpleExpandableListAdapter,
  is_expanded : Bool,
  parent : T,
) -> @AndroidView.View? {
  let args = m_simple_expandable_list_adapter__new_group_view.borrow_args(2)
  args.set_bool(0, is_expanded)
  let held1 = parent.as_view_group().as_jobject()
  args.set_obj(1, held1)
  let value = m_simple_expandable_list_adapter__new_group_view.invoke_obj(
    self.0,
    args,
  )
  m_simple_expandable_list_adapter__new_group_view.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_simple_expandable_list_adapter__new_int_array_string_array_int_list_int_array_string_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleExpandableListAdapter", b"<init>", b"(Landroid/content/Context;Ljava/util/List;II[Ljava/lang/String;[ILjava/util/List;I[Ljava/lang/String;[I)V",
  false,
)

///|
/// Constructor
/// signature: (Landroid/content/Context;Ljava/util/List<+Ljava/util/Map<Ljava/lang/String;*>;>;II[Ljava/lang/String;[ILjava/util/List<+Ljava/util/List<+Ljava/util/Map<Ljava/lang/String;*>;>;>;I[Ljava/lang/String;[I)V
/// Docs: <https://developer.android.com/reference/android/widget/SimpleExpandableListAdapter#SimpleExpandableListAdapter(android.content.Context,%20java.util.List,%20int,%20int,%20java.lang.String[],%20int[],%20java.util.List,%20int,%20java.lang.String[],%20int[])>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @JavaUtil.IsList,
  T6 : @JavaUtil.IsList,
] SimpleExpandableListAdapter::new_int_array_string_array_int_list_int_array_string_array_int(
  context : T0,
  group_data : T1,
  expanded_group_layout : Int32,
  collapsed_group_layout : Int32,
  group_from : @JniRuntime.JObjectArray[@JavaLang.JString],
  group_to : @JniRuntime.JIntArray,
  child_data : T6,
  child_layout : Int32,
  child_from : @JniRuntime.JObjectArray[@JavaLang.JString],
  child_to : @JniRuntime.JIntArray,
) -> SimpleExpandableListAdapter {
  let args = m_simple_expandable_list_adapter__new_int_array_string_array_int_list_int_array_string_array_int.borrow_args(
    10,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = group_data.as_list().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, expanded_group_layout)
  args.set_i32(3, collapsed_group_layout)
  let held4 = group_from.as_jobject()
  args.set_obj(4, held4)
  let held5 = group_to.as_jobject()
  args.set_obj(5, held5)
  let held6 = child_data.as_list().as_jobject()
  args.set_obj(6, held6)
  args.set_i32(7, child_layout)
  let held8 = child_from.as_jobject()
  args.set_obj(8, held8)
  let held9 = child_to.as_jobject()
  args.set_obj(9, held9)
  let made = m_simple_expandable_list_adapter__new_int_array_string_array_int_list_int_array_string_array_int.invoke_new(
    args,
  )
  m_simple_expandable_list_adapter__new_int_array_string_array_int_list_int_array_string_array_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
  @JniRuntime.keepalive(held8)
  @JniRuntime.keepalive(held9)
  match made {
    Some(obj) => SimpleExpandableListAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SimpleExpandableListAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_simple_expandable_list_adapter__new_int_array_string_array_int_list_int_int_array_string_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SimpleExpandableListAdapter", b"<init>", b"(Landroid/content/Context;Ljava/util/List;II[Ljava/lang/String;[ILjava/util/List;II[Ljava/lang/String;[I)V",
  false,
)

///|
/// Constructor
/// signature: (Landroid/content/Context;Ljava/util/List<+Ljava/util/Map<Ljava/lang/String;*>;>;II[Ljava/lang/String;[ILjava/util/List<+Ljava/util/List<+Ljava/util/Map<Ljava/lang/String;*>;>;>;II[Ljava/lang/String;[I)V
/// Docs: <https://developer.android.com/reference/android/widget/SimpleExpandableListAdapter#SimpleExpandableListAdapter(android.content.Context,%20java.util.List,%20int,%20int,%20java.lang.String[],%20int[],%20java.util.List,%20int,%20int,%20java.lang.String[],%20int[])>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @JavaUtil.IsList,
  T6 : @JavaUtil.IsList,
] SimpleExpandableListAdapter::new_int_array_string_array_int_list_int_int_array_string_array_int(
  context : T0,
  group_data : T1,
  expanded_group_layout : Int32,
  collapsed_group_layout : Int32,
  group_from : @JniRuntime.JObjectArray[@JavaLang.JString],
  group_to : @JniRuntime.JIntArray,
  child_data : T6,
  child_layout : Int32,
  last_child_layout : Int32,
  child_from : @JniRuntime.JObjectArray[@JavaLang.JString],
  child_to : @JniRuntime.JIntArray,
) -> SimpleExpandableListAdapter {
  let args = m_simple_expandable_list_adapter__new_int_array_string_array_int_list_int_int_array_string_array_int.borrow_args(
    11,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = group_data.as_list().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, expanded_group_layout)
  args.set_i32(3, collapsed_group_layout)
  let held4 = group_from.as_jobject()
  args.set_obj(4, held4)
  let held5 = group_to.as_jobject()
  args.set_obj(5, held5)
  let held6 = child_data.as_list().as_jobject()
  args.set_obj(6, held6)
  args.set_i32(7, child_layout)
  args.set_i32(8, last_child_layout)
  let held9 = child_from.as_jobject()
  args.set_obj(9, held9)
  let held10 = child_to.as_jobject()
  args.set_obj(10, held10)
  let made = m_simple_expandable_list_adapter__new_int_array_string_array_int_list_int_int_array_string_array_int.invoke_new(
    args,
  )
  m_simple_expandable_list_adapter__new_int_array_string_array_int_list_int_int_array_string_array_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
  @JniRuntime.keepalive(held9)
  @JniRuntime.keepalive(held10)
  match made {
    Some(obj) => SimpleExpandableListAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SimpleExpandableListAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SimpleExpandableListAdapter::cast(
  obj : T,
) -> SimpleExpandableListAdapter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#registerDataSetObserver(android.database.DataSetObserver)>
pub fn[T : @AndroidDatabase.IsDataSetObserver] SimpleExpandableListAdapter::register_data_set_observer(
  self : SimpleExpandableListAdapter,
  observer : T,
) -> Unit {
  self.as_base_expandable_list_adapter().register_data_set_observer(observer)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#unregisterDataSetObserver(android.database.DataSetObserver)>
pub fn[T : @AndroidDatabase.IsDataSetObserver] SimpleExpandableListAdapter::unregister_data_set_observer(
  self : SimpleExpandableListAdapter,
  observer : T,
) -> Unit {
  self.as_base_expandable_list_adapter().unregister_data_set_observer(observer)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#notifyDataSetInvalidated()>
pub fn SimpleExpandableListAdapter::notify_data_set_invalidated(
  self : SimpleExpandableListAdapter,
) -> Unit {
  self.as_base_expandable_list_adapter().notify_data_set_invalidated()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#notifyDataSetChanged()>
pub fn SimpleExpandableListAdapter::notify_data_set_changed(
  self : SimpleExpandableListAdapter,
) -> Unit {
  self.as_base_expandable_list_adapter().notify_data_set_changed()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#areAllItemsEnabled()>
pub fn SimpleExpandableListAdapter::are_all_items_enabled(
  self : SimpleExpandableListAdapter,
) -> Bool {
  self.as_base_expandable_list_adapter().are_all_items_enabled()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#onGroupCollapsed(int)>
pub fn SimpleExpandableListAdapter::on_group_collapsed(
  self : SimpleExpandableListAdapter,
  group_position : Int32,
) -> Unit {
  self.as_base_expandable_list_adapter().on_group_collapsed(group_position)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#onGroupExpanded(int)>
pub fn SimpleExpandableListAdapter::on_group_expanded(
  self : SimpleExpandableListAdapter,
  group_position : Int32,
) -> Unit {
  self.as_base_expandable_list_adapter().on_group_expanded(group_position)
}

///|
/// Override this method if you foresee a clash in IDs based on this scheme:
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#getCombinedChildId(long,%20long)>
pub fn SimpleExpandableListAdapter::get_combined_child_id(
  self : SimpleExpandableListAdapter,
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
pub fn SimpleExpandableListAdapter::get_combined_group_id(
  self : SimpleExpandableListAdapter,
  group_id : Int64,
) -> Int64 {
  self.as_base_expandable_list_adapter().get_combined_group_id(group_id)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#isEmpty()>
pub fn SimpleExpandableListAdapter::is_empty(
  self : SimpleExpandableListAdapter,
) -> Bool {
  self.as_base_expandable_list_adapter().is_empty()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#getChildType(int,%20int)>
pub fn SimpleExpandableListAdapter::get_child_type(
  self : SimpleExpandableListAdapter,
  group_position : Int32,
  child_position : Int32,
) -> Int32 {
  self
  .as_base_expandable_list_adapter()
  .get_child_type(group_position, child_position)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#getChildTypeCount()>
pub fn SimpleExpandableListAdapter::child_type_count(
  self : SimpleExpandableListAdapter,
) -> Int32 {
  self.as_base_expandable_list_adapter().child_type_count()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#getGroupType(int)>
pub fn SimpleExpandableListAdapter::get_group_type(
  self : SimpleExpandableListAdapter,
  group_position : Int32,
) -> Int32 {
  self.as_base_expandable_list_adapter().get_group_type(group_position)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseExpandableListAdapter#getGroupTypeCount()>
pub fn SimpleExpandableListAdapter::group_type_count(
  self : SimpleExpandableListAdapter,
) -> Int32 {
  self.as_base_expandable_list_adapter().group_type_count()
}
