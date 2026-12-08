///|
/// Common base class of common implementation for an `Adapter` that can be used in both `ListView` (by implementing the specialized `ListAdapter` interface) and `Spinner` (by implementing
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter>
/// java: android.widget.BaseAdapter
pub struct BaseAdapter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BaseAdapter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BaseAdapter with fn from_jobject(obj) {
  BaseAdapter(obj)
}

///|
pub impl @JniRuntime.JavaObject for BaseAdapter with fn static_class_name() {
  Some(b"android/widget/BaseAdapter")
}

///|
pub impl Eq for BaseAdapter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BaseAdapter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BaseAdapter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BaseAdapter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BaseAdapter with Eq::{equal, not_equal}

///|
pub extend BaseAdapter with Hash::{hash_combine, hash}

///|
pub extend BaseAdapter with Show::{output, to_string}

///|
pub impl @debug.Debug for BaseAdapter with fn to_repr(self) {
  @debug.Repr::opaque_("BaseAdapter", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend BaseAdapter with @debug.Debug::{to_repr}

///|
pub(open) trait IsBaseAdapter {
  fn as_base_adapter(Self) -> BaseAdapter
}

///|
pub impl IsBaseAdapter for BaseAdapter with fn as_base_adapter(self) {
  self
}

///|
pub extend BaseAdapter with IsBaseAdapter::{as_base_adapter}

///|
pub impl IsAdapter for BaseAdapter with fn as_adapter(self) {
  Adapter::from_jobject(self.0)
}

///|
pub extend BaseAdapter with IsAdapter::{as_adapter}

///|
pub impl IsListAdapter for BaseAdapter with fn as_list_adapter(self) {
  ListAdapter::from_jobject(self.0)
}

///|
pub extend BaseAdapter with IsListAdapter::{as_list_adapter}

///|
pub impl IsSpinnerAdapter for BaseAdapter with fn as_spinner_adapter(self) {
  SpinnerAdapter::from_jobject(self.0)
}

///|
pub extend BaseAdapter with IsSpinnerAdapter::{as_spinner_adapter}

///|
pub impl @JavaLang.IsObject for BaseAdapter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BaseAdapter with @JavaLang.IsObject::{as_object}

///|
let m_base_adapter__are_all_items_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/BaseAdapter", b"areAllItemsEnabled", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#areAllItemsEnabled()>
pub fn BaseAdapter::are_all_items_enabled(self : BaseAdapter) -> Bool {
  let value = m_base_adapter__are_all_items_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_base_adapter__autofill_options : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/BaseAdapter", b"getAutofillOptions", b"()[Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#getAutofillOptions()>
pub fn BaseAdapter::autofill_options(
  self : BaseAdapter,
) -> @JniRuntime.JObjectArray[@JavaLang.CharSequence]? {
  let value = m_base_adapter__autofill_options.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_base_adapter__get_drop_down_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/BaseAdapter", b"getDropDownView", b"(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#getDropDownView(int,%20android.view.View,%20android.view.ViewGroup)>
pub fn[T1 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup] BaseAdapter::get_drop_down_view(
  self : BaseAdapter,
  position : Int32,
  convert_view : T1,
  parent : T2,
) -> @AndroidView.View? {
  let args = m_base_adapter__get_drop_down_view.borrow_args(3)
  args.set_i32(0, position)
  let held1 = convert_view.as_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = parent.as_view_group().as_jobject()
  args.set_obj(2, held2)
  let value = m_base_adapter__get_drop_down_view.invoke_obj(self.0, args)
  m_base_adapter__get_drop_down_view.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_base_adapter__get_item_view_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/BaseAdapter", b"getItemViewType", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#getItemViewType(int)>
pub fn BaseAdapter::get_item_view_type(
  self : BaseAdapter,
  position : Int32,
) -> Int32 {
  let value = m_base_adapter__get_item_view_type.invoke_i32_i32(
    self.0,
    position,
  )
  value
}

///|
let m_base_adapter__has_stable_ids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/BaseAdapter", b"hasStableIds", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#hasStableIds()>
pub fn BaseAdapter::has_stable_ids(self : BaseAdapter) -> Bool {
  let value = m_base_adapter__has_stable_ids.invoke_bool_0(self.0)
  value
}

///|
let m_base_adapter__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/BaseAdapter", b"isEmpty", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#isEmpty()>
pub fn BaseAdapter::is_empty(self : BaseAdapter) -> Bool {
  let value = m_base_adapter__is_empty.invoke_bool_0(self.0)
  value
}

///|
let m_base_adapter__is_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/BaseAdapter", b"isEnabled", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#isEnabled(int)>
pub fn BaseAdapter::is_enabled(self : BaseAdapter, position : Int32) -> Bool {
  let value = m_base_adapter__is_enabled.invoke_bool_i32(self.0, position)
  value
}

///|
let m_base_adapter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/BaseAdapter", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#BaseAdapter()>
pub fn BaseAdapter::new() -> BaseAdapter {
  let made = m_base_adapter__new.invoke_new_0()
  match made {
    Some(obj) => BaseAdapter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BaseAdapter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_base_adapter__notify_data_set_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/BaseAdapter", b"notifyDataSetChanged", b"()V", false,
)

///|
/// Notifies the attached observers that the underlying data has been changed and any View reflecting the data set should refresh itself.
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#notifyDataSetChanged()>
pub fn BaseAdapter::notify_data_set_changed(self : BaseAdapter) -> Unit {
  m_base_adapter__notify_data_set_changed.invoke_void_0(self.0)
}

///|
let m_base_adapter__notify_data_set_invalidated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/BaseAdapter", b"notifyDataSetInvalidated", b"()V", false,
)

///|
/// Notifies the attached observers that the underlying data is no longer valid or available.
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#notifyDataSetInvalidated()>
pub fn BaseAdapter::notify_data_set_invalidated(self : BaseAdapter) -> Unit {
  m_base_adapter__notify_data_set_invalidated.invoke_void_0(self.0)
}

///|
let m_base_adapter__register_data_set_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/BaseAdapter", b"registerDataSetObserver", b"(Landroid/database/DataSetObserver;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#registerDataSetObserver(android.database.DataSetObserver)>
pub fn[T : @AndroidDatabase.IsDataSetObserver] BaseAdapter::register_data_set_observer(
  self : BaseAdapter,
  observer : T,
) -> Unit {
  m_base_adapter__register_data_set_observer.invoke_void_obj(
    self.0,
    observer.as_data_set_observer().as_jobject(),
  )
}

///|
let m_base_adapter__set_autofill_options : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/BaseAdapter", b"setAutofillOptions", b"([Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Sets the value returned by `#getAutofillOptions()`
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#setAutofillOptions(java.lang.CharSequence[])>
pub fn BaseAdapter::set_autofill_options(
  self : BaseAdapter,
  options : @JniRuntime.JObjectArray[@JavaLang.CharSequence]?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let held0 = match options {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  m_base_adapter__set_autofill_options.invoke_void_obj(self.0, held0)
}

///|
pub fn BaseAdapter::set_autofill_options_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_base_adapter__unregister_data_set_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/BaseAdapter", b"unregisterDataSetObserver", b"(Landroid/database/DataSetObserver;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#unregisterDataSetObserver(android.database.DataSetObserver)>
pub fn[T : @AndroidDatabase.IsDataSetObserver] BaseAdapter::unregister_data_set_observer(
  self : BaseAdapter,
  observer : T,
) -> Unit {
  m_base_adapter__unregister_data_set_observer.invoke_void_obj(
    self.0,
    observer.as_data_set_observer().as_jobject(),
  )
}

///|
let m_base_adapter__view_type_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/BaseAdapter", b"getViewTypeCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/BaseAdapter#getViewTypeCount()>
pub fn BaseAdapter::view_type_count(self : BaseAdapter) -> Int32 {
  let value = m_base_adapter__view_type_count.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] BaseAdapter::cast(obj : T) -> BaseAdapter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// How many items are in the data set represented by this Adapter.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getCount()>
pub fn BaseAdapter::count(self : BaseAdapter) -> Int32 {
  self.as_adapter().count()
}

///|
/// Get the data item associated with the specified position in the data set.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getItem(int)>
pub fn BaseAdapter::get_item(
  self : BaseAdapter,
  position : Int32,
) -> @JavaLang.Object? {
  self.as_adapter().get_item(position)
}

///|
/// Get the row id associated with the specified position in the list.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getItemId(int)>
pub fn BaseAdapter::get_item_id(self : BaseAdapter, position : Int32) -> Int64 {
  self.as_adapter().get_item_id(position)
}

///|
/// Get a View that displays the data at the specified position in the data set.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getView(int,%20android.view.View,%20android.view.ViewGroup)>
pub fn[T1 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup] BaseAdapter::get_view(
  self : BaseAdapter,
  position : Int32,
  convert_view : T1,
  parent : T2,
) -> @AndroidView.View? {
  self.as_adapter().get_view(position, convert_view, parent)
}
