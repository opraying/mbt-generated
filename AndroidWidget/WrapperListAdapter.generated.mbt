/// List adapter that wraps another list adapter.
/// Docs: <https://developer.android.com/reference/android/widget/WrapperListAdapter>
/// java: android.widget.WrapperListAdapter
pub struct WrapperListAdapter(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for WrapperListAdapter with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for WrapperListAdapter with from_jobject(obj) {
  WrapperListAdapter(obj)
}

pub impl @JniRuntime.JavaObject for WrapperListAdapter with static_class_name() {
  Some(b"android/widget/WrapperListAdapter")
}

pub impl Eq for WrapperListAdapter with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for WrapperListAdapter with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for WrapperListAdapter with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend WrapperListAdapter with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend WrapperListAdapter with Eq::{equal, not_equal}

pub extend WrapperListAdapter with Hash::{hash_combine, hash}

pub extend WrapperListAdapter with Show::{output, to_string}

pub impl @debug.Debug for WrapperListAdapter with to_repr(self) {
  @debug.Repr::opaque_("WrapperListAdapter", @debug.Repr::literal(self.0.to_string()))
}

pub extend WrapperListAdapter with @debug.Debug::{to_repr}

pub(open) trait IsWrapperListAdapter {
  as_wrapper_list_adapter(Self) -> WrapperListAdapter
}

pub impl IsWrapperListAdapter for WrapperListAdapter with as_wrapper_list_adapter(self) {
  self
}

pub extend WrapperListAdapter with IsWrapperListAdapter::{as_wrapper_list_adapter}

pub impl IsAdapter for WrapperListAdapter with as_adapter(self) {
  Adapter::from_jobject(self.0)
}

pub extend WrapperListAdapter with IsAdapter::{as_adapter}

pub impl IsListAdapter for WrapperListAdapter with as_list_adapter(self) {
  ListAdapter::from_jobject(self.0)
}

pub extend WrapperListAdapter with IsListAdapter::{as_list_adapter}

pub impl @JavaLang.IsObject for WrapperListAdapter with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend WrapperListAdapter with @JavaLang.IsObject::{as_object}

let m_wrapper_list_adapter__wrapped_adapter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/WrapperListAdapter", b"getWrappedAdapter", b"()Landroid/widget/ListAdapter;", false)
/// Returns the adapter wrapped by this list adapter.
/// Docs: <https://developer.android.com/reference/android/widget/WrapperListAdapter#getWrappedAdapter()>
pub fn WrapperListAdapter::wrapped_adapter(self : WrapperListAdapter) -> ListAdapter? {
  let value = m_wrapper_list_adapter__wrapped_adapter.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ListAdapter::from_jobject(obj))
  }
}

pub fn[T : @JniRuntime.JavaObject] WrapperListAdapter::cast(obj : T) -> WrapperListAdapter? {
  @JniRuntime.cast(obj.as_jobject())
}

/// Indicates whether all the items in this adapter are enabled.
/// Docs: <https://developer.android.com/reference/android/widget/ListAdapter#areAllItemsEnabled()>
pub fn WrapperListAdapter::are_all_items_enabled(self : WrapperListAdapter) -> Bool {
  self.as_list_adapter().are_all_items_enabled()
}

/// Returns true if the item at the specified position is not a separator.
/// Docs: <https://developer.android.com/reference/android/widget/ListAdapter#isEnabled(int)>
pub fn WrapperListAdapter::is_enabled(self : WrapperListAdapter, position : Int) -> Bool {
  self.as_list_adapter().is_enabled(position)
}

/// Register an observer that is called when changes happen to the data used by this adapter.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#registerDataSetObserver(android.database.DataSetObserver)>
pub fn[T : @AndroidDatabase.IsDataSetObserver] WrapperListAdapter::register_data_set_observer(self : WrapperListAdapter, observer : T) -> Unit {
  self.as_adapter().register_data_set_observer(observer)
}

/// Unregister an observer that has previously been registered with this adapter via `#registerDataSetObserver`.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#unregisterDataSetObserver(android.database.DataSetObserver)>
pub fn[T : @AndroidDatabase.IsDataSetObserver] WrapperListAdapter::unregister_data_set_observer(self : WrapperListAdapter, observer : T) -> Unit {
  self.as_adapter().unregister_data_set_observer(observer)
}

/// How many items are in the data set represented by this Adapter.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getCount()>
pub fn WrapperListAdapter::count(self : WrapperListAdapter) -> Int {
  self.as_adapter().count()
}

/// Get the data item associated with the specified position in the data set.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getItem(int)>
pub fn WrapperListAdapter::get_item(self : WrapperListAdapter, position : Int) -> @JavaLang.Object? {
  self.as_adapter().get_item(position)
}

/// Get the row id associated with the specified position in the list.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getItemId(int)>
pub fn WrapperListAdapter::get_item_id(self : WrapperListAdapter, position : Int) -> Int64 {
  self.as_adapter().get_item_id(position)
}

/// Indicates whether the item ids are stable across changes to the underlying data.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#hasStableIds()>
pub fn WrapperListAdapter::has_stable_ids(self : WrapperListAdapter) -> Bool {
  self.as_adapter().has_stable_ids()
}

/// Get a View that displays the data at the specified position in the data set.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getView(int,%20android.view.View,%20android.view.ViewGroup)>
pub fn[T1 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup] WrapperListAdapter::get_view(self : WrapperListAdapter, position : Int, convert_view : T1, parent : T2) -> @AndroidView.View? {
  self.as_adapter().get_view(position, convert_view, parent)
}

/// Get the type of View that will be created by `#getView` for the specified item.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getItemViewType(int)>
pub fn WrapperListAdapter::get_item_view_type(self : WrapperListAdapter, position : Int) -> Int {
  self.as_adapter().get_item_view_type(position)
}

/// Returns the number of types of Views that will be created by `#getView`.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getViewTypeCount()>
pub fn WrapperListAdapter::view_type_count(self : WrapperListAdapter) -> Int {
  self.as_adapter().view_type_count()
}

/// Docs: <https://developer.android.com/reference/android/widget/Adapter#isEmpty()>
pub fn WrapperListAdapter::is_empty(self : WrapperListAdapter) -> Bool {
  self.as_adapter().is_empty()
}

/// Gets a string representation of the adapter data that can help `android.service.autofill.AutofillService` autofill the view backed by the adapter.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getAutofillOptions()>
pub fn WrapperListAdapter::autofill_options(self : WrapperListAdapter) -> @JniRuntime.JObjectArray[@JavaLang.CharSequence]? {
  self.as_adapter().autofill_options()
}

