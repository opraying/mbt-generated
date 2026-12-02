/// An extension of SpinnerAdapter that is capable of inflating drop-down views against a different theme than normal views.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ThemedSpinnerAdapter>
/// java: androidx.appcompat.widget.ThemedSpinnerAdapter
pub struct ThemedSpinnerAdapter(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ThemedSpinnerAdapter with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ThemedSpinnerAdapter with from_jobject(obj) {
  ThemedSpinnerAdapter(obj)
}

pub impl @JniRuntime.JavaObject for ThemedSpinnerAdapter with static_class_name() {
  Some(b"androidx/appcompat/widget/ThemedSpinnerAdapter")
}

pub impl Eq for ThemedSpinnerAdapter with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ThemedSpinnerAdapter with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ThemedSpinnerAdapter with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ThemedSpinnerAdapter with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ThemedSpinnerAdapter with Eq::{equal, not_equal}

pub extend ThemedSpinnerAdapter with Hash::{hash_combine, hash}

pub extend ThemedSpinnerAdapter with Show::{output, to_string}

pub impl @debug.Debug for ThemedSpinnerAdapter with to_repr(self) {
  @debug.Repr::opaque_("ThemedSpinnerAdapter", @debug.Repr::literal(self.0.to_string()))
}

pub extend ThemedSpinnerAdapter with @debug.Debug::{to_repr}

pub(open) trait IsThemedSpinnerAdapter {
  as_themed_spinner_adapter(Self) -> ThemedSpinnerAdapter
}

pub impl IsThemedSpinnerAdapter for ThemedSpinnerAdapter with as_themed_spinner_adapter(self) {
  self
}

pub extend ThemedSpinnerAdapter with IsThemedSpinnerAdapter::{as_themed_spinner_adapter}

pub impl @AndroidWidget.IsAdapter for ThemedSpinnerAdapter with as_adapter(self) {
  @AndroidWidget.Adapter::from_jobject(self.0)
}

pub extend ThemedSpinnerAdapter with @AndroidWidget.IsAdapter::{as_adapter}

pub impl @AndroidWidget.IsSpinnerAdapter for ThemedSpinnerAdapter with as_spinner_adapter(self) {
  @AndroidWidget.SpinnerAdapter::from_jobject(self.0)
}

pub extend ThemedSpinnerAdapter with @AndroidWidget.IsSpinnerAdapter::{as_spinner_adapter}

pub impl @JavaLang.IsObject for ThemedSpinnerAdapter with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend ThemedSpinnerAdapter with @JavaLang.IsObject::{as_object}

let m_themed_spinner_adapter__drop_down_view_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/widget/ThemedSpinnerAdapter", b"getDropDownViewTheme", b"()Landroid/content/res/Resources$Theme;", false)
/// Returns the value previously set by a call to `#setDropDownViewTheme(Theme)`.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ThemedSpinnerAdapter#getDropDownViewTheme()>
pub fn ThemedSpinnerAdapter::drop_down_view_theme(self : ThemedSpinnerAdapter) -> @AndroidContentRes.Resources_Theme? {
  let value = m_themed_spinner_adapter__drop_down_view_theme.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.Resources_Theme::from_jobject(obj))
  }
}

let m_themed_spinner_adapter__set_drop_down_view_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/widget/ThemedSpinnerAdapter", b"setDropDownViewTheme", b"(Landroid/content/res/Resources$Theme;)V", false)
/// Sets the `Resources.Theme` against which drop-down views are inflated.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ThemedSpinnerAdapter#setDropDownViewTheme(android.content.res.Resources.Theme)>
pub fn[T : @AndroidContentRes.IsResources_Theme] ThemedSpinnerAdapter::set_drop_down_view_theme(self : ThemedSpinnerAdapter, theme : T?) -> Unit {
  let held0 = match theme {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_resources_theme().as_jobject()
  }
  m_themed_spinner_adapter__set_drop_down_view_theme.invoke_void_obj(self.0, held0)
}

pub fn[T : @JniRuntime.JavaObject] ThemedSpinnerAdapter::cast(obj : T) -> ThemedSpinnerAdapter? {
  @JniRuntime.cast(obj.as_jobject())
}

/// Gets a `android.view.View` that displays in the drop down popup the data at the specified position in the data set.
/// Docs: <https://developer.android.com/reference/android/widget/SpinnerAdapter#getDropDownView(int,%20android.view.View,%20android.view.ViewGroup)>
pub fn[T1 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup] ThemedSpinnerAdapter::get_drop_down_view(self : ThemedSpinnerAdapter, position : Int, convert_view : T1, parent : T2) -> @AndroidView.View? {
  self.as_spinner_adapter().get_drop_down_view(position, convert_view, parent)
}

/// Register an observer that is called when changes happen to the data used by this adapter.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#registerDataSetObserver(android.database.DataSetObserver)>
pub fn[T : @AndroidDatabase.IsDataSetObserver] ThemedSpinnerAdapter::register_data_set_observer(self : ThemedSpinnerAdapter, observer : T) -> Unit {
  self.as_adapter().register_data_set_observer(observer)
}

/// Unregister an observer that has previously been registered with this adapter via `#registerDataSetObserver`.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#unregisterDataSetObserver(android.database.DataSetObserver)>
pub fn[T : @AndroidDatabase.IsDataSetObserver] ThemedSpinnerAdapter::unregister_data_set_observer(self : ThemedSpinnerAdapter, observer : T) -> Unit {
  self.as_adapter().unregister_data_set_observer(observer)
}

/// How many items are in the data set represented by this Adapter.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getCount()>
pub fn ThemedSpinnerAdapter::count(self : ThemedSpinnerAdapter) -> Int {
  self.as_adapter().count()
}

/// Get the data item associated with the specified position in the data set.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getItem(int)>
pub fn ThemedSpinnerAdapter::get_item(self : ThemedSpinnerAdapter, position : Int) -> @JavaLang.Object? {
  self.as_adapter().get_item(position)
}

/// Get the row id associated with the specified position in the list.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getItemId(int)>
pub fn ThemedSpinnerAdapter::get_item_id(self : ThemedSpinnerAdapter, position : Int) -> Int64 {
  self.as_adapter().get_item_id(position)
}

/// Indicates whether the item ids are stable across changes to the underlying data.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#hasStableIds()>
pub fn ThemedSpinnerAdapter::has_stable_ids(self : ThemedSpinnerAdapter) -> Bool {
  self.as_adapter().has_stable_ids()
}

/// Get a View that displays the data at the specified position in the data set.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getView(int,%20android.view.View,%20android.view.ViewGroup)>
pub fn[T1 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup] ThemedSpinnerAdapter::get_view(self : ThemedSpinnerAdapter, position : Int, convert_view : T1, parent : T2) -> @AndroidView.View? {
  self.as_adapter().get_view(position, convert_view, parent)
}

/// Get the type of View that will be created by `#getView` for the specified item.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getItemViewType(int)>
pub fn ThemedSpinnerAdapter::get_item_view_type(self : ThemedSpinnerAdapter, position : Int) -> Int {
  self.as_adapter().get_item_view_type(position)
}

/// Returns the number of types of Views that will be created by `#getView`.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getViewTypeCount()>
pub fn ThemedSpinnerAdapter::view_type_count(self : ThemedSpinnerAdapter) -> Int {
  self.as_adapter().view_type_count()
}

/// Docs: <https://developer.android.com/reference/android/widget/Adapter#isEmpty()>
pub fn ThemedSpinnerAdapter::is_empty(self : ThemedSpinnerAdapter) -> Bool {
  self.as_adapter().is_empty()
}

/// Gets a string representation of the adapter data that can help `android.service.autofill.AutofillService` autofill the view backed by the adapter.
/// Docs: <https://developer.android.com/reference/android/widget/Adapter#getAutofillOptions()>
pub fn ThemedSpinnerAdapter::autofill_options(self : ThemedSpinnerAdapter) -> @JniRuntime.JObjectArray[@JavaLang.CharSequence]? {
  self.as_adapter().autofill_options()
}

