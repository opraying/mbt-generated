///|
/// You can use this adapter to provide views for an `AdapterView`, Returns a view for each object in a collection of data objects you provide, and can be used with list-based user interface
/// signature: <T:Ljava/lang/Object;>Landroid/widget/BaseAdapter;Landroid/widget/Filterable;Landroid/widget/ThemedSpinnerAdapter;
/// Docs: <https://developer.android.com/reference/android/widget/ArrayAdapter>
/// java: android.widget.ArrayAdapter
pub struct ArrayAdapter[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for ArrayAdapter[T] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for ArrayAdapter[T] with fn from_jobject(obj) {
  ArrayAdapter(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for ArrayAdapter[T] with fn static_class_name() {
  Some(b"android/widget/ArrayAdapter")
}

///|
pub impl[T] Eq for ArrayAdapter[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for ArrayAdapter[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for ArrayAdapter[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ArrayAdapter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ArrayAdapter with Eq::{equal, not_equal}

///|
pub extend ArrayAdapter with Hash::{hash_combine, hash}

///|
pub extend ArrayAdapter with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for ArrayAdapter[T] with fn to_repr(self) {
  @debug.Repr::opaque_("ArrayAdapter", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ArrayAdapter with @debug.Debug::{to_repr}

///|
pub(open) trait IsArrayAdapter {
  fn as_array_adapter(Self) -> ArrayAdapter[@JniRuntime.JObject]
}

///|
pub impl[T] IsArrayAdapter for ArrayAdapter[T] with fn as_array_adapter(self) {
  ArrayAdapter::from_jobject(self.0)
}

///|
pub extend ArrayAdapter with IsArrayAdapter::{as_array_adapter}

///|
pub impl[T] IsAdapter for ArrayAdapter[T] with fn as_adapter(self) {
  Adapter::from_jobject(self.0)
}

///|
pub extend ArrayAdapter with IsAdapter::{as_adapter}

///|
pub impl[T] IsBaseAdapter for ArrayAdapter[T] with fn as_base_adapter(self) {
  BaseAdapter::from_jobject(self.0)
}

///|
pub extend ArrayAdapter with IsBaseAdapter::{as_base_adapter}

///|
pub impl[T] IsFilterable for ArrayAdapter[T] with fn as_filterable(self) {
  Filterable::from_jobject(self.0)
}

///|
pub extend ArrayAdapter with IsFilterable::{as_filterable}

///|
pub impl[T] IsListAdapter for ArrayAdapter[T] with fn as_list_adapter(self) {
  ListAdapter::from_jobject(self.0)
}

///|
pub extend ArrayAdapter with IsListAdapter::{as_list_adapter}

///|
pub impl[T] IsSpinnerAdapter for ArrayAdapter[T] with fn as_spinner_adapter(
  self,
) {
  SpinnerAdapter::from_jobject(self.0)
}

///|
pub extend ArrayAdapter with IsSpinnerAdapter::{as_spinner_adapter}

///|
pub impl[T] IsThemedSpinnerAdapter for ArrayAdapter[T] with fn as_themed_spinner_adapter(
  self,
) {
  ThemedSpinnerAdapter::from_jobject(self.0)
}

///|
pub extend ArrayAdapter with IsThemedSpinnerAdapter::{as_themed_spinner_adapter}

///|
pub impl[T] @JavaLang.IsObject for ArrayAdapter[T] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ArrayAdapter with @JavaLang.IsObject::{as_object}

///|
let m_array_adapter__add : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ArrayAdapter", b"add", b"(Ljava/lang/Object;)V", false,
)

///|
/// Adds the specified object at the end of the array.
/// signature: (TT;)V
/// Docs: <https://developer.android.com/reference/android/widget/ArrayAdapter#add(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] ArrayAdapter::add(
  self : ArrayAdapter[T],
  object : T?,
) -> Unit {
  let held0 = match object {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  m_array_adapter__add.invoke_void_obj(self.0, held0)
}

///|
let m_array_adapter__add_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ArrayAdapter", b"addAll", b"(Ljava/util/Collection;)V", false,
)

///|
/// Adds the specified Collection at the end of the array.
/// signature: (Ljava/util/Collection<+TT;>;)V
/// Docs: <https://developer.android.com/reference/android/widget/ArrayAdapter#addAll(java.util.Collection)>
pub fn[T, W : @JavaUtil.IsCollection] ArrayAdapter::add_all(
  self : ArrayAdapter[T],
  collection : W,
) -> Unit {
  m_array_adapter__add_all.invoke_void_obj(
    self.0,
    collection.as_collection().as_jobject(),
  )
}

///|
let m_array_adapter__add_all_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ArrayAdapter", b"addAll", b"([Ljava/lang/Object;)V", false,
)

///|
/// Adds the specified items at the end of the array.
/// signature: ([TT;)V
/// Docs: <https://developer.android.com/reference/android/widget/ArrayAdapter#addAll(java.lang.Object[])>
pub fn[T] ArrayAdapter::add_all_array_object(
  self : ArrayAdapter[T],
  items : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> Unit {
  m_array_adapter__add_all_array_object.invoke_void_obj(
    self.0,
    items.as_jobject(),
  )
}

///|
let m_array_adapter__autofill_options : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ArrayAdapter", b"getAutofillOptions", b"()[Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ArrayAdapter#getAutofillOptions()>
pub fn[T] ArrayAdapter::autofill_options(
  self : ArrayAdapter[T],
) -> @JniRuntime.JObjectArray[@JavaLang.CharSequence]? {
  let value = m_array_adapter__autofill_options.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_array_adapter__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ArrayAdapter", b"clear", b"()V", false,
)

///|
/// Remove all elements from the list.
/// Docs: <https://developer.android.com/reference/android/widget/ArrayAdapter#clear()>
pub fn[T] ArrayAdapter::clear(self : ArrayAdapter[T]) -> Unit {
  m_array_adapter__clear.invoke_void_0(self.0)
}

///|
let m_array_adapter__context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ArrayAdapter", b"getContext", b"()Landroid/content/Context;",
  false,
)

///|
/// Returns the context associated with this array adapter.
/// Docs: <https://developer.android.com/reference/android/widget/ArrayAdapter#getContext()>
pub fn[T] ArrayAdapter::context(
  self : ArrayAdapter[T],
) -> @AndroidContent.Context {
  let value = m_array_adapter__context.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.Context::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.Context::from_jobject(obj)
  }
}

///|
let m_array_adapter__count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ArrayAdapter", b"getCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ArrayAdapter#getCount()>
pub fn[T] ArrayAdapter::count(self : ArrayAdapter[T]) -> Int32 {
  let value = m_array_adapter__count.invoke_i32_0(self.0)
  value
}

///|
let m_array_adapter__create_from_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ArrayAdapter", b"createFromResource", b"(Landroid/content/Context;II)Landroid/widget/ArrayAdapter;",
  true,
)

///|
/// Creates a new ArrayAdapter from external resources.
/// signature: (Landroid/content/Context;II)Landroid/widget/ArrayAdapter<Ljava/lang/CharSequence;>;
/// Docs: <https://developer.android.com/reference/android/widget/ArrayAdapter#createFromResource(android.content.Context,%20int,%20int)>
pub fn[T : @AndroidContent.IsContext] ArrayAdapter::create_from_resource(
  context : T,
  text_array_res_id : Int32,
  text_view_res_id : Int32,
) -> ArrayAdapter[@JavaLang.CharSequence] {
  let args = m_array_adapter__create_from_resource.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, text_array_res_id)
  args.set_i32(2, text_view_res_id)
  let value = m_array_adapter__create_from_resource.invoke_static_obj(args)
  m_array_adapter__create_from_resource.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ArrayAdapter::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ArrayAdapter::from_jobject(obj)
  }
}

///|
let m_array_adapter__drop_down_view_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ArrayAdapter", b"getDropDownViewTheme", b"()Landroid/content/res/Resources$Theme;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ArrayAdapter#getDropDownViewTheme()>
pub fn[T] ArrayAdapter::drop_down_view_theme(
  self : ArrayAdapter[T],
) -> @AndroidContentRes.Resources_Theme? {
  let value = m_array_adapter__drop_down_view_theme.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.Resources_Theme::from_jobject(obj))
  }
}

///|
let m_array_adapter__filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ArrayAdapter", b"getFilter", b"()Landroid/widget/Filter;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ArrayAdapter#getFilter()>
pub fn[T] ArrayAdapter::filter(self : ArrayAdapter[T]) -> Filter {
  let value = m_array_adapter__filter.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Filter::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Filter::from_jobject(obj)
  }
}

///|
let m_array_adapter__get_drop_down_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ArrayAdapter", b"getDropDownView", b"(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ArrayAdapter#getDropDownView(int,%20android.view.View,%20android.view.ViewGroup)>
pub fn[T, T1 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup] ArrayAdapter::get_drop_down_view(
  self : ArrayAdapter[T],
  position : Int32,
  convert_view : T1?,
  parent : T2,
) -> @AndroidView.View? {
  let args = m_array_adapter__get_drop_down_view.borrow_args(3)
  args.set_i32(0, position)
  let held1 = match convert_view {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = parent.as_view_group().as_jobject()
  args.set_obj(2, held2)
  let value = m_array_adapter__get_drop_down_view.invoke_obj(self.0, args)
  m_array_adapter__get_drop_down_view.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_array_adapter__get_item : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ArrayAdapter", b"getItem", b"(I)Ljava/lang/Object;", false,
)

///|
/// signature: (I)TT;
/// Docs: <https://developer.android.com/reference/android/widget/ArrayAdapter#getItem(int)>
pub fn[T : @JniRuntime.JavaObject] ArrayAdapter::get_item(
  self : ArrayAdapter[T],
  position : Int32,
) -> T? {
  let value = m_array_adapter__get_item.invoke_obj_i32(self.0, position)
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
let m_array_adapter__get_item_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ArrayAdapter", b"getItemId", b"(I)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ArrayAdapter#getItemId(int)>
pub fn[T] ArrayAdapter::get_item_id(
  self : ArrayAdapter[T],
  position : Int32,
) -> Int64 {
  let value = m_array_adapter__get_item_id.invoke_i64_i32(self.0, position)
  value
}

///|
let m_array_adapter__get_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ArrayAdapter", b"getPosition", b"(Ljava/lang/Object;)I", false,
)

///|
/// Returns the position of the specified item in the array.
/// signature: (TT;)I
/// Docs: <https://developer.android.com/reference/android/widget/ArrayAdapter#getPosition(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] ArrayAdapter::get_position(
  self : ArrayAdapter[T],
  item : T?,
) -> Int32 {
  let held0 = match item {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  let value = m_array_adapter__get_position.invoke_i32_obj(self.0, held0)
  value
}

///|
let m_array_adapter__get_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ArrayAdapter", b"getView", b"(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ArrayAdapter#getView(int,%20android.view.View,%20android.view.ViewGroup)>
pub fn[T, T1 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup] ArrayAdapter::get_view(
  self : ArrayAdapter[T],
  position : Int32,
  convert_view : T1?,
  parent : T2,
) -> @AndroidView.View {
  let args = m_array_adapter__get_view.borrow_args(3)
  args.set_i32(0, position)
  let held1 = match convert_view {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = parent.as_view_group().as_jobject()
  args.set_obj(2, held2)
  let value = m_array_adapter__get_view.invoke_obj(self.0, args)
  m_array_adapter__get_view.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidView.View::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidView.View::from_jobject(obj)
  }
}

///|
let m_array_adapter__insert : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ArrayAdapter", b"insert", b"(Ljava/lang/Object;I)V", false,
)

///|
/// Inserts the specified object at the specified index in the array.
/// signature: (TT;I)V
/// Docs: <https://developer.android.com/reference/android/widget/ArrayAdapter#insert(java.lang.Object,%20int)>
pub fn[T : @JniRuntime.JavaObject] ArrayAdapter::insert(
  self : ArrayAdapter[T],
  object : T?,
  index : Int32,
) -> Unit {
  let held0 = match object {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  m_array_adapter__insert.invoke_void_obj_i32(self.0, held0, index)
}

///|
let m_array_adapter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ArrayAdapter", b"<init>", b"(Landroid/content/Context;I)V", false,
)

///|
/// Constructor
/// Docs: <https://developer.android.com/reference/android/widget/ArrayAdapter#ArrayAdapter(android.content.Context,%20int)>
pub fn[T, W : @AndroidContent.IsContext] ArrayAdapter::new(
  context : W,
  resource : Int32,
) -> ArrayAdapter[T] {
  let args = m_array_adapter__new.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, resource)
  let made = m_array_adapter__new.invoke_new(args)
  m_array_adapter__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => ArrayAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ArrayAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_array_adapter__new_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ArrayAdapter", b"<init>", b"(Landroid/content/Context;I[Ljava/lang/Object;)V",
  false,
)

///|
/// Constructor. This constructor will result in the underlying data collection being immutable, so methods such as `#clear()` will throw an exception.
/// signature: (Landroid/content/Context;I[TT;)V
/// Docs: <https://developer.android.com/reference/android/widget/ArrayAdapter#ArrayAdapter(android.content.Context,%20int,%20java.lang.Object[])>
pub fn[T, W : @AndroidContent.IsContext] ArrayAdapter::new_array_object(
  context : W,
  resource : Int32,
  objects : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> ArrayAdapter[T] {
  let args = m_array_adapter__new_array_object.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, resource)
  let held2 = objects.as_jobject()
  args.set_obj(2, held2)
  let made = m_array_adapter__new_array_object.invoke_new(args)
  m_array_adapter__new_array_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => ArrayAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ArrayAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_array_adapter__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ArrayAdapter", b"<init>", b"(Landroid/content/Context;II)V", false,
)

///|
/// Constructor
/// Docs: <https://developer.android.com/reference/android/widget/ArrayAdapter#ArrayAdapter(android.content.Context,%20int,%20int)>
pub fn[T, W : @AndroidContent.IsContext] ArrayAdapter::new_int(
  context : W,
  resource : Int32,
  text_view_resource_id : Int32,
) -> ArrayAdapter[T] {
  let args = m_array_adapter__new_int.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, resource)
  args.set_i32(2, text_view_resource_id)
  let made = m_array_adapter__new_int.invoke_new(args)
  m_array_adapter__new_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => ArrayAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ArrayAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_array_adapter__new_int_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ArrayAdapter", b"<init>", b"(Landroid/content/Context;II[Ljava/lang/Object;)V",
  false,
)

///|
/// Constructor. This constructor will result in the underlying data collection being immutable, so methods such as `#clear()` will throw an exception.
/// signature: (Landroid/content/Context;II[TT;)V
/// Docs: <https://developer.android.com/reference/android/widget/ArrayAdapter#ArrayAdapter(android.content.Context,%20int,%20int,%20java.lang.Object[])>
pub fn[T, W : @AndroidContent.IsContext] ArrayAdapter::new_int_array_object(
  context : W,
  resource : Int32,
  text_view_resource_id : Int32,
  objects : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> ArrayAdapter[T] {
  let args = m_array_adapter__new_int_array_object.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, resource)
  args.set_i32(2, text_view_resource_id)
  let held3 = objects.as_jobject()
  args.set_obj(3, held3)
  let made = m_array_adapter__new_int_array_object.invoke_new(args)
  m_array_adapter__new_int_array_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => ArrayAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ArrayAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_array_adapter__new_int_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ArrayAdapter", b"<init>", b"(Landroid/content/Context;IILjava/util/List;)V",
  false,
)

///|
/// Constructor
/// signature: (Landroid/content/Context;IILjava/util/List<TT;>;)V
/// Docs: <https://developer.android.com/reference/android/widget/ArrayAdapter#ArrayAdapter(android.content.Context,%20int,%20int,%20java.util.List)>
pub fn[T, T0 : @AndroidContent.IsContext, T3 : @JavaUtil.IsList] ArrayAdapter::new_int_list(
  context : T0,
  resource : Int32,
  text_view_resource_id : Int32,
  objects : T3,
) -> ArrayAdapter[T] {
  let args = m_array_adapter__new_int_list.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, resource)
  args.set_i32(2, text_view_resource_id)
  let held3 = objects.as_list().as_jobject()
  args.set_obj(3, held3)
  let made = m_array_adapter__new_int_list.invoke_new(args)
  m_array_adapter__new_int_list.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => ArrayAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ArrayAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_array_adapter__new_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ArrayAdapter", b"<init>", b"(Landroid/content/Context;ILjava/util/List;)V",
  false,
)

///|
/// Constructor
/// signature: (Landroid/content/Context;ILjava/util/List<TT;>;)V
/// Docs: <https://developer.android.com/reference/android/widget/ArrayAdapter#ArrayAdapter(android.content.Context,%20int,%20java.util.List)>
pub fn[T, T0 : @AndroidContent.IsContext, T2 : @JavaUtil.IsList] ArrayAdapter::new_list(
  context : T0,
  resource : Int32,
  objects : T2,
) -> ArrayAdapter[T] {
  let args = m_array_adapter__new_list.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, resource)
  let held2 = objects.as_list().as_jobject()
  args.set_obj(2, held2)
  let made = m_array_adapter__new_list.invoke_new(args)
  m_array_adapter__new_list.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => ArrayAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ArrayAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_array_adapter__notify_data_set_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ArrayAdapter", b"notifyDataSetChanged", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/ArrayAdapter#notifyDataSetChanged()>
pub fn[T] ArrayAdapter::notify_data_set_changed(self : ArrayAdapter[T]) -> Unit {
  m_array_adapter__notify_data_set_changed.invoke_void_0(self.0)
}

///|
let m_array_adapter__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ArrayAdapter", b"remove", b"(Ljava/lang/Object;)V", false,
)

///|
/// Removes the specified object from the array.
/// signature: (TT;)V
/// Docs: <https://developer.android.com/reference/android/widget/ArrayAdapter#remove(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] ArrayAdapter::remove(
  self : ArrayAdapter[T],
  object : T?,
) -> Unit {
  let held0 = match object {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  m_array_adapter__remove.invoke_void_obj(self.0, held0)
}

///|
let m_array_adapter__set_drop_down_view_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ArrayAdapter", b"setDropDownViewResource", b"(I)V", false,
)

///|
/// Sets the layout resource to create the drop down views.
/// Docs: <https://developer.android.com/reference/android/widget/ArrayAdapter#setDropDownViewResource(int)>
pub fn[T] ArrayAdapter::set_drop_down_view_resource(
  self : ArrayAdapter[T],
  resource : Int32,
) -> Unit {
  m_array_adapter__set_drop_down_view_resource.invoke_void_i32(self.0, resource)
}

///|
let m_array_adapter__set_drop_down_view_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ArrayAdapter", b"setDropDownViewTheme", b"(Landroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Sets the `Resources.Theme` against which drop-down views are inflated.
/// Docs: <https://developer.android.com/reference/android/widget/ArrayAdapter#setDropDownViewTheme(android.content.res.Resources.Theme)>
pub fn[T, W : @AndroidContentRes.IsResources_Theme] ArrayAdapter::set_drop_down_view_theme(
  self : ArrayAdapter[T],
  theme : W?,
) -> Unit {
  let held0 = match theme {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_resources_theme().as_jobject()
  }
  m_array_adapter__set_drop_down_view_theme.invoke_void_obj(self.0, held0)
}

///|
let m_array_adapter__set_notify_on_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ArrayAdapter", b"setNotifyOnChange", b"(Z)V", false,
)

///|
/// Control whether methods that change the list (`#add`, `#addAll(Collection)`, `#addAll(Object[])`, `#insert`, `#remove`, `#clear`, `#sort(Comparator)`) automatically call `#notifyDataSetChanged`.
/// Docs: <https://developer.android.com/reference/android/widget/ArrayAdapter#setNotifyOnChange(boolean)>
pub fn[T] ArrayAdapter::set_notify_on_change(
  self : ArrayAdapter[T],
  notify_on_change : Bool,
) -> Unit {
  m_array_adapter__set_notify_on_change.invoke_void_bool(
    self.0,
    notify_on_change,
  )
}

///|
let m_array_adapter__sort : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ArrayAdapter", b"sort", b"(Ljava/util/Comparator;)V", false,
)

///|
/// Sorts the content of this adapter using the specified comparator.
/// signature: (Ljava/util/Comparator<-TT;>;)V
/// Docs: <https://developer.android.com/reference/android/widget/ArrayAdapter#sort(java.util.Comparator)>
pub fn[T, W : @JavaUtil.IsComparator] ArrayAdapter::sort(
  self : ArrayAdapter[T],
  comparator : W,
) -> Unit {
  m_array_adapter__sort.invoke_void_obj(
    self.0,
    comparator.as_comparator().as_jobject(),
  )
}

///|
pub fn[W : @JniRuntime.JavaObject, T] ArrayAdapter::cast(
  obj : W,
) -> ArrayAdapter[T]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#hasStableIds()>
pub fn[T] ArrayAdapter::has_stable_ids(self : ArrayAdapter[T]) -> Bool {
  self.as_base_adapter().has_stable_ids()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#registerDataSetObserver(android.database.DataSetObserver)>
pub fn[T, W : @AndroidDatabase.IsDataSetObserver] ArrayAdapter::register_data_set_observer(
  self : ArrayAdapter[T],
  observer : W,
) -> Unit {
  self.as_base_adapter().register_data_set_observer(observer)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#unregisterDataSetObserver(android.database.DataSetObserver)>
pub fn[T, W : @AndroidDatabase.IsDataSetObserver] ArrayAdapter::unregister_data_set_observer(
  self : ArrayAdapter[T],
  observer : W,
) -> Unit {
  self.as_base_adapter().unregister_data_set_observer(observer)
}

///|
/// Notifies the attached observers that the underlying data is no longer valid or available.
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#notifyDataSetInvalidated()>
pub fn[T] ArrayAdapter::notify_data_set_invalidated(
  self : ArrayAdapter[T],
) -> Unit {
  self.as_base_adapter().notify_data_set_invalidated()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#areAllItemsEnabled()>
pub fn[T] ArrayAdapter::are_all_items_enabled(self : ArrayAdapter[T]) -> Bool {
  self.as_base_adapter().are_all_items_enabled()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#isEnabled(int)>
pub fn[T] ArrayAdapter::is_enabled(
  self : ArrayAdapter[T],
  position : Int32,
) -> Bool {
  self.as_base_adapter().is_enabled(position)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#getItemViewType(int)>
pub fn[T] ArrayAdapter::get_item_view_type(
  self : ArrayAdapter[T],
  position : Int32,
) -> Int32 {
  self.as_base_adapter().get_item_view_type(position)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#getViewTypeCount()>
pub fn[T] ArrayAdapter::view_type_count(self : ArrayAdapter[T]) -> Int32 {
  self.as_base_adapter().view_type_count()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#isEmpty()>
pub fn[T] ArrayAdapter::is_empty(self : ArrayAdapter[T]) -> Bool {
  self.as_base_adapter().is_empty()
}

///|
/// Sets the value returned by `#getAutofillOptions()`
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#setAutofillOptions(java.lang.CharSequence[])>
pub fn[T] ArrayAdapter::set_autofill_options(
  self : ArrayAdapter[T],
  options : @JniRuntime.JObjectArray[@JavaLang.CharSequence]?,
) -> Unit raise @JniRuntime.JniError {
  self.as_base_adapter().set_autofill_options(options)
}
