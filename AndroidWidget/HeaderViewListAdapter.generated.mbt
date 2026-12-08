///|
/// ListAdapter used when a ListView has header views.
/// Docs: <https://developer.android.com/reference/android/widget/HeaderViewListAdapter>
/// java: android.widget.HeaderViewListAdapter
pub struct HeaderViewListAdapter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for HeaderViewListAdapter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for HeaderViewListAdapter with fn from_jobject(
  obj,
) {
  HeaderViewListAdapter(obj)
}

///|
pub impl @JniRuntime.JavaObject for HeaderViewListAdapter with fn static_class_name() {
  Some(b"android/widget/HeaderViewListAdapter")
}

///|
pub impl Eq for HeaderViewListAdapter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for HeaderViewListAdapter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for HeaderViewListAdapter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend HeaderViewListAdapter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend HeaderViewListAdapter with Eq::{equal, not_equal}

///|
pub extend HeaderViewListAdapter with Hash::{hash_combine, hash}

///|
pub extend HeaderViewListAdapter with Show::{output, to_string}

///|
pub impl @debug.Debug for HeaderViewListAdapter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "HeaderViewListAdapter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend HeaderViewListAdapter with @debug.Debug::{to_repr}

///|
pub(open) trait IsHeaderViewListAdapter {
  fn as_header_view_list_adapter(Self) -> HeaderViewListAdapter
}

///|
pub impl IsHeaderViewListAdapter for HeaderViewListAdapter with fn as_header_view_list_adapter(
  self,
) {
  self
}

///|
pub extend HeaderViewListAdapter with IsHeaderViewListAdapter::{
  as_header_view_list_adapter,
}

///|
pub impl IsAdapter for HeaderViewListAdapter with fn as_adapter(self) {
  Adapter::from_jobject(self.0)
}

///|
pub extend HeaderViewListAdapter with IsAdapter::{as_adapter}

///|
pub impl IsFilterable for HeaderViewListAdapter with fn as_filterable(self) {
  Filterable::from_jobject(self.0)
}

///|
pub extend HeaderViewListAdapter with IsFilterable::{as_filterable}

///|
pub impl IsListAdapter for HeaderViewListAdapter with fn as_list_adapter(self) {
  ListAdapter::from_jobject(self.0)
}

///|
pub extend HeaderViewListAdapter with IsListAdapter::{as_list_adapter}

///|
pub impl IsWrapperListAdapter for HeaderViewListAdapter with fn as_wrapper_list_adapter(
  self,
) {
  WrapperListAdapter::from_jobject(self.0)
}

///|
pub extend HeaderViewListAdapter with IsWrapperListAdapter::{
  as_wrapper_list_adapter,
}

///|
pub impl @JavaLang.IsObject for HeaderViewListAdapter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend HeaderViewListAdapter with @JavaLang.IsObject::{as_object}

///|
let m_header_view_list_adapter__are_all_items_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/HeaderViewListAdapter", b"areAllItemsEnabled", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/HeaderViewListAdapter#areAllItemsEnabled()>
pub fn HeaderViewListAdapter::are_all_items_enabled(
  self : HeaderViewListAdapter,
) -> Bool {
  let value = m_header_view_list_adapter__are_all_items_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_header_view_list_adapter__count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/HeaderViewListAdapter", b"getCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/HeaderViewListAdapter#getCount()>
pub fn HeaderViewListAdapter::count(self : HeaderViewListAdapter) -> Int32 {
  let value = m_header_view_list_adapter__count.invoke_i32_0(self.0)
  value
}

///|
let m_header_view_list_adapter__filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/HeaderViewListAdapter", b"getFilter", b"()Landroid/widget/Filter;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/HeaderViewListAdapter#getFilter()>
pub fn HeaderViewListAdapter::filter(self : HeaderViewListAdapter) -> Filter? {
  let value = m_header_view_list_adapter__filter.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Filter::from_jobject(obj))
  }
}

///|
let m_header_view_list_adapter__footers_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/HeaderViewListAdapter", b"getFootersCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/HeaderViewListAdapter#getFootersCount()>
pub fn HeaderViewListAdapter::footers_count(
  self : HeaderViewListAdapter,
) -> Int32 {
  let value = m_header_view_list_adapter__footers_count.invoke_i32_0(self.0)
  value
}

///|
let m_header_view_list_adapter__get_item : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/HeaderViewListAdapter", b"getItem", b"(I)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/HeaderViewListAdapter#getItem(int)>
pub fn HeaderViewListAdapter::get_item(
  self : HeaderViewListAdapter,
  position : Int32,
) -> @JavaLang.Object? {
  let value = m_header_view_list_adapter__get_item.invoke_obj_i32(
    self.0,
    position,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_header_view_list_adapter__get_item_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/HeaderViewListAdapter", b"getItemId", b"(I)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/HeaderViewListAdapter#getItemId(int)>
pub fn HeaderViewListAdapter::get_item_id(
  self : HeaderViewListAdapter,
  position : Int32,
) -> Int64 {
  let value = m_header_view_list_adapter__get_item_id.invoke_i64_i32(
    self.0,
    position,
  )
  value
}

///|
let m_header_view_list_adapter__get_item_view_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/HeaderViewListAdapter", b"getItemViewType", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/HeaderViewListAdapter#getItemViewType(int)>
pub fn HeaderViewListAdapter::get_item_view_type(
  self : HeaderViewListAdapter,
  position : Int32,
) -> Int32 {
  let value = m_header_view_list_adapter__get_item_view_type.invoke_i32_i32(
    self.0,
    position,
  )
  value
}

///|
let m_header_view_list_adapter__get_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/HeaderViewListAdapter", b"getView", b"(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/HeaderViewListAdapter#getView(int,%20android.view.View,%20android.view.ViewGroup)>
pub fn[T1 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup] HeaderViewListAdapter::get_view(
  self : HeaderViewListAdapter,
  position : Int32,
  convert_view : T1,
  parent : T2,
) -> @AndroidView.View? {
  let args = m_header_view_list_adapter__get_view.borrow_args(3)
  args.set_i32(0, position)
  let held1 = convert_view.as_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = parent.as_view_group().as_jobject()
  args.set_obj(2, held2)
  let value = m_header_view_list_adapter__get_view.invoke_obj(self.0, args)
  m_header_view_list_adapter__get_view.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_header_view_list_adapter__has_stable_ids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/HeaderViewListAdapter", b"hasStableIds", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/HeaderViewListAdapter#hasStableIds()>
pub fn HeaderViewListAdapter::has_stable_ids(
  self : HeaderViewListAdapter,
) -> Bool {
  let value = m_header_view_list_adapter__has_stable_ids.invoke_bool_0(self.0)
  value
}

///|
let m_header_view_list_adapter__headers_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/HeaderViewListAdapter", b"getHeadersCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/HeaderViewListAdapter#getHeadersCount()>
pub fn HeaderViewListAdapter::headers_count(
  self : HeaderViewListAdapter,
) -> Int32 {
  let value = m_header_view_list_adapter__headers_count.invoke_i32_0(self.0)
  value
}

///|
let m_header_view_list_adapter__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/HeaderViewListAdapter", b"isEmpty", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/HeaderViewListAdapter#isEmpty()>
pub fn HeaderViewListAdapter::is_empty(self : HeaderViewListAdapter) -> Bool {
  let value = m_header_view_list_adapter__is_empty.invoke_bool_0(self.0)
  value
}

///|
let m_header_view_list_adapter__is_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/HeaderViewListAdapter", b"isEnabled", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/HeaderViewListAdapter#isEnabled(int)>
pub fn HeaderViewListAdapter::is_enabled(
  self : HeaderViewListAdapter,
  position : Int32,
) -> Bool {
  let value = m_header_view_list_adapter__is_enabled.invoke_bool_i32(
    self.0,
    position,
  )
  value
}

///|
let m_header_view_list_adapter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/HeaderViewListAdapter", b"<init>", b"(Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/widget/ListAdapter;)V",
  false,
)

///|
/// signature: (Ljava/util/ArrayList<Landroid/widget/ListView$FixedViewInfo;>;Ljava/util/ArrayList<Landroid/widget/ListView$FixedViewInfo;>;Landroid/widget/ListAdapter;)V
/// Docs: <https://developer.android.com/reference/android/widget/HeaderViewListAdapter#HeaderViewListAdapter(java.util.ArrayList,%20java.util.ArrayList,%20android.widget.ListAdapter)>
pub fn[
  T0 : @JavaUtil.IsArrayList,
  T1 : @JavaUtil.IsArrayList,
  T2 : IsListAdapter,
] HeaderViewListAdapter::new(
  header_view_infos : T0,
  footer_view_infos : T1,
  adapter : T2,
) -> HeaderViewListAdapter {
  let args = m_header_view_list_adapter__new.borrow_args(3)
  let held0 = header_view_infos.as_array_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = footer_view_infos.as_array_list().as_jobject()
  args.set_obj(1, held1)
  let held2 = adapter.as_list_adapter().as_jobject()
  args.set_obj(2, held2)
  let made = m_header_view_list_adapter__new.invoke_new(args)
  m_header_view_list_adapter__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => HeaderViewListAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      HeaderViewListAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_header_view_list_adapter__register_data_set_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/HeaderViewListAdapter", b"registerDataSetObserver", b"(Landroid/database/DataSetObserver;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/HeaderViewListAdapter#registerDataSetObserver(android.database.DataSetObserver)>
pub fn[T : @AndroidDatabase.IsDataSetObserver] HeaderViewListAdapter::register_data_set_observer(
  self : HeaderViewListAdapter,
  observer : T,
) -> Unit {
  m_header_view_list_adapter__register_data_set_observer.invoke_void_obj(
    self.0,
    observer.as_data_set_observer().as_jobject(),
  )
}

///|
let m_header_view_list_adapter__remove_footer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/HeaderViewListAdapter", b"removeFooter", b"(Landroid/view/View;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/HeaderViewListAdapter#removeFooter(android.view.View)>
pub fn[T : @AndroidView.IsView] HeaderViewListAdapter::remove_footer(
  self : HeaderViewListAdapter,
  v : T,
) -> Bool {
  let value = m_header_view_list_adapter__remove_footer.invoke_bool_obj(
    self.0,
    v.as_view().as_jobject(),
  )
  value
}

///|
let m_header_view_list_adapter__remove_header : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/HeaderViewListAdapter", b"removeHeader", b"(Landroid/view/View;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/HeaderViewListAdapter#removeHeader(android.view.View)>
pub fn[T : @AndroidView.IsView] HeaderViewListAdapter::remove_header(
  self : HeaderViewListAdapter,
  v : T,
) -> Bool {
  let value = m_header_view_list_adapter__remove_header.invoke_bool_obj(
    self.0,
    v.as_view().as_jobject(),
  )
  value
}

///|
let m_header_view_list_adapter__unregister_data_set_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/HeaderViewListAdapter", b"unregisterDataSetObserver", b"(Landroid/database/DataSetObserver;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/HeaderViewListAdapter#unregisterDataSetObserver(android.database.DataSetObserver)>
pub fn[T : @AndroidDatabase.IsDataSetObserver] HeaderViewListAdapter::unregister_data_set_observer(
  self : HeaderViewListAdapter,
  observer : T,
) -> Unit {
  m_header_view_list_adapter__unregister_data_set_observer.invoke_void_obj(
    self.0,
    observer.as_data_set_observer().as_jobject(),
  )
}

///|
let m_header_view_list_adapter__view_type_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/HeaderViewListAdapter", b"getViewTypeCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/HeaderViewListAdapter#getViewTypeCount()>
pub fn HeaderViewListAdapter::view_type_count(
  self : HeaderViewListAdapter,
) -> Int32 {
  let value = m_header_view_list_adapter__view_type_count.invoke_i32_0(self.0)
  value
}

///|
let m_header_view_list_adapter__wrapped_adapter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/HeaderViewListAdapter", b"getWrappedAdapter", b"()Landroid/widget/ListAdapter;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/HeaderViewListAdapter#getWrappedAdapter()>
pub fn HeaderViewListAdapter::wrapped_adapter(
  self : HeaderViewListAdapter,
) -> ListAdapter? {
  let value = m_header_view_list_adapter__wrapped_adapter.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ListAdapter::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] HeaderViewListAdapter::cast(
  obj : T,
) -> HeaderViewListAdapter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Gets a string representation of the adapter data that can help `android.service.autofill.AutofillService` autofill the view backed by the adapter.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getAutofillOptions()>
pub fn HeaderViewListAdapter::autofill_options(
  self : HeaderViewListAdapter,
) -> @JniRuntime.JObjectArray[@JavaLang.CharSequence]? {
  self.as_adapter().autofill_options()
}
