///|
/// Static library support version of the framework's `android.app.ListFragment`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/ListFragment>
/// java: androidx.fragment.app.ListFragment
pub struct ListFragment(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ListFragment with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ListFragment with fn from_jobject(obj) {
  ListFragment(obj)
}

///|
pub impl @JniRuntime.JavaObject for ListFragment with fn static_class_name() {
  Some(b"androidx/fragment/app/ListFragment")
}

///|
pub impl Eq for ListFragment with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ListFragment with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ListFragment with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ListFragment with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ListFragment with Eq::{equal, not_equal}

///|
pub extend ListFragment with Hash::{hash_combine, hash}

///|
pub extend ListFragment with Show::{output, to_string}

///|
pub impl @debug.Debug for ListFragment with fn to_repr(self) {
  @debug.Repr::opaque_("ListFragment", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ListFragment with @debug.Debug::{to_repr}

///|
pub(open) trait IsListFragment {
  fn as_list_fragment(Self) -> ListFragment
}

///|
pub impl IsListFragment for ListFragment with fn as_list_fragment(self) {
  self
}

///|
pub extend ListFragment with IsListFragment::{as_list_fragment}

///|
pub impl @AndroidContent.IsComponentCallbacks for ListFragment with fn as_component_callbacks(
  self,
) {
  @AndroidContent.ComponentCallbacks::from_jobject(self.0)
}

///|
pub extend ListFragment with @AndroidContent.IsComponentCallbacks::{
  as_component_callbacks,
}

///|
pub impl @AndroidView.IsView_OnCreateContextMenuListener for ListFragment with fn as_view_on_create_context_menu_listener(
  self,
) {
  @AndroidView.View_OnCreateContextMenuListener::from_jobject(self.0)
}

///|
pub extend ListFragment with @AndroidView.IsView_OnCreateContextMenuListener::{
  as_view_on_create_context_menu_listener,
}

///|
pub impl @AndroidxActivityContextaware.IsContextAware for ListFragment with fn as_context_aware(
  self,
) {
  @AndroidxActivityContextaware.ContextAware::from_jobject(self.0)
}

///|
pub extend ListFragment with @AndroidxActivityContextaware.IsContextAware::{
  as_context_aware,
}

///|
pub impl @AndroidxActivityResult.IsActivityResultCaller for ListFragment with fn as_activity_result_caller(
  self,
) {
  @AndroidxActivityResult.ActivityResultCaller::from_jobject(self.0)
}

///|
pub extend ListFragment with @AndroidxActivityResult.IsActivityResultCaller::{
  as_activity_result_caller,
}

///|
pub impl IsFragment for ListFragment with fn as_fragment(self) {
  Fragment::from_jobject(self.0)
}

///|
pub extend ListFragment with IsFragment::{as_fragment}

///|
pub impl @AndroidxLifecycle.IsHasDefaultViewModelProviderFactory for ListFragment with fn as_has_default_view_model_provider_factory(
  self,
) {
  @AndroidxLifecycle.HasDefaultViewModelProviderFactory::from_jobject(self.0)
}

///|
pub extend ListFragment with @AndroidxLifecycle.IsHasDefaultViewModelProviderFactory::{
  as_has_default_view_model_provider_factory,
}

///|
pub impl @AndroidxLifecycle.IsLifecycleOwner for ListFragment with fn as_lifecycle_owner(
  self,
) {
  @AndroidxLifecycle.LifecycleOwner::from_jobject(self.0)
}

///|
pub extend ListFragment with @AndroidxLifecycle.IsLifecycleOwner::{
  as_lifecycle_owner,
}

///|
pub impl @AndroidxLifecycle.IsViewModelStoreOwner for ListFragment with fn as_view_model_store_owner(
  self,
) {
  @AndroidxLifecycle.ViewModelStoreOwner::from_jobject(self.0)
}

///|
pub extend ListFragment with @AndroidxLifecycle.IsViewModelStoreOwner::{
  as_view_model_store_owner,
}

///|
pub impl @AndroidxSavedstate.IsSavedStateRegistryOwner for ListFragment with fn as_saved_state_registry_owner(
  self,
) {
  @AndroidxSavedstate.SavedStateRegistryOwner::from_jobject(self.0)
}

///|
pub extend ListFragment with @AndroidxSavedstate.IsSavedStateRegistryOwner::{
  as_saved_state_registry_owner,
}

///|
pub impl @JavaLang.IsObject for ListFragment with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ListFragment with @JavaLang.IsObject::{as_object}

///|
let m_list_fragment__list_adapter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/ListFragment", b"getListAdapter", b"()Landroid/widget/ListAdapter;",
  false,
)

///|
/// Get the ListAdapter associated with this fragment's ListView.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/ListFragment#getListAdapter()>
pub fn ListFragment::list_adapter(
  self : ListFragment,
) -> @AndroidWidget.ListAdapter? {
  let value = m_list_fragment__list_adapter.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidWidget.ListAdapter::from_jobject(obj))
  }
}

///|
let m_list_fragment__list_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/ListFragment", b"getListView", b"()Landroid/widget/ListView;",
  false,
)

///|
/// Get the fragment's list view widget.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/ListFragment#getListView()>
pub fn ListFragment::list_view(self : ListFragment) -> @AndroidWidget.ListView {
  let value = m_list_fragment__list_view.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidWidget.ListView::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidWidget.ListView::from_jobject(obj)
  }
}

///|
let m_list_fragment__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/ListFragment", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/ListFragment#ListFragment()>
pub fn ListFragment::new() -> ListFragment {
  let made = m_list_fragment__new.invoke_new_0()
  match made {
    Some(obj) => ListFragment::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ListFragment::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_list_fragment__on_create_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/ListFragment", b"onCreateView", b"(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;",
  false,
)

///|
/// Provide default implementation to return a simple list view.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/ListFragment#onCreateView(android.view.LayoutInflater,%20android.view.ViewGroup,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidView.IsLayoutInflater,
  T1 : @AndroidView.IsViewGroup,
  T2 : @AndroidOs.IsBundle,
] ListFragment::on_create_view(
  self : ListFragment,
  inflater : T0,
  container : T1?,
  saved_instance_state : T2?,
) -> @AndroidView.View? {
  let args = m_list_fragment__on_create_view.borrow_args(3)
  let held0 = inflater.as_layout_inflater().as_jobject()
  args.set_obj(0, held0)
  let held1 = match container {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view_group().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_list_fragment__on_create_view.invoke_obj(self.0, args)
  m_list_fragment__on_create_view.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_list_fragment__on_destroy_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/ListFragment", b"onDestroyView", b"()V", false,
)

///|
/// Detach from list view.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/ListFragment#onDestroyView()>
pub fn ListFragment::on_destroy_view(self : ListFragment) -> Unit {
  m_list_fragment__on_destroy_view.invoke_void_0(self.0)
}

///|
let m_list_fragment__on_list_item_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/ListFragment", b"onListItemClick", b"(Landroid/widget/ListView;Landroid/view/View;IJ)V",
  false,
)

///|
/// This method will be called when an item in the list is selected.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/ListFragment#onListItemClick(android.widget.ListView,%20android.view.View,%20int,%20long)>
pub fn[T0 : @AndroidWidget.IsListView, T1 : @AndroidView.IsView] ListFragment::on_list_item_click(
  self : ListFragment,
  l : T0,
  v : T1,
  position : Int32,
  id : Int64,
) -> Unit {
  let args = m_list_fragment__on_list_item_click.borrow_args(4)
  let held0 = l.as_list_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = v.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, position)
  args.set_i64(3, id)
  m_list_fragment__on_list_item_click.invoke_void(self.0, args)
  m_list_fragment__on_list_item_click.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_list_fragment__on_view_created : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/ListFragment", b"onViewCreated", b"(Landroid/view/View;Landroid/os/Bundle;)V",
  false,
)

///|
/// Attach to list view once the view hierarchy has been created.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/ListFragment#onViewCreated(android.view.View,%20android.os.Bundle)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidOs.IsBundle] ListFragment::on_view_created(
  self : ListFragment,
  view : T0,
  saved_instance_state : T1?,
) -> Unit {
  let held1 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_list_fragment__on_view_created.invoke_void_obj_obj(
    self.0,
    view.as_view().as_jobject(),
    held1,
  )
}

///|
let m_list_fragment__require_list_adapter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/ListFragment", b"requireListAdapter", b"()Landroid/widget/ListAdapter;",
  false,
)

///|
/// Get the ListAdapter associated with this fragment's ListView.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/ListFragment#requireListAdapter()>
pub fn ListFragment::require_list_adapter(
  self : ListFragment,
) -> @AndroidWidget.ListAdapter {
  let value = m_list_fragment__require_list_adapter.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidWidget.ListAdapter::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidWidget.ListAdapter::from_jobject(obj)
  }
}

///|
let m_list_fragment__selected_item_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/ListFragment", b"getSelectedItemId", b"()J", false,
)

///|
/// Get the cursor row ID of the currently selected list item.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/ListFragment#getSelectedItemId()>
pub fn ListFragment::selected_item_id(self : ListFragment) -> Int64 {
  let value = m_list_fragment__selected_item_id.invoke_i64_0(self.0)
  value
}

///|
let m_list_fragment__selected_item_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/ListFragment", b"getSelectedItemPosition", b"()I", false,
)

///|
/// Get the position of the currently selected list item.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/ListFragment#getSelectedItemPosition()>
pub fn ListFragment::selected_item_position(self : ListFragment) -> Int32 {
  let value = m_list_fragment__selected_item_position.invoke_i32_0(self.0)
  value
}

///|
let m_list_fragment__set_empty_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/ListFragment", b"setEmptyText", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// The default content for a ListFragment has a TextView that can be shown when the list is empty.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/ListFragment#setEmptyText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] ListFragment::set_empty_text(
  self : ListFragment,
  text : T,
) -> Unit {
  m_list_fragment__set_empty_text.invoke_void_obj(
    self.0,
    text.to_char_sequence(),
  )
}

///|
let m_list_fragment__set_list_adapter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/ListFragment", b"setListAdapter", b"(Landroid/widget/ListAdapter;)V",
  false,
)

///|
/// Provide the cursor for the list view.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/ListFragment#setListAdapter(android.widget.ListAdapter)>
pub fn[T : @AndroidWidget.IsListAdapter] ListFragment::set_list_adapter(
  self : ListFragment,
  adapter : T?,
) -> Unit {
  let held0 = match adapter {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_list_adapter().as_jobject()
  }
  m_list_fragment__set_list_adapter.invoke_void_obj(self.0, held0)
}

///|
let m_list_fragment__set_list_shown : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/ListFragment", b"setListShown", b"(Z)V", false,
)

///|
/// Control whether the list is being displayed.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/ListFragment#setListShown(boolean)>
pub fn ListFragment::set_list_shown(self : ListFragment, shown : Bool) -> Unit {
  m_list_fragment__set_list_shown.invoke_void_bool(self.0, shown)
}

///|
let m_list_fragment__set_list_shown_no_animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/ListFragment", b"setListShownNoAnimation", b"(Z)V", false,
)

///|
/// Like `#setListShown(boolean)`, but no animation is used when transitioning from the previous state.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/ListFragment#setListShownNoAnimation(boolean)>
pub fn ListFragment::set_list_shown_no_animation(
  self : ListFragment,
  shown : Bool,
) -> Unit {
  m_list_fragment__set_list_shown_no_animation.invoke_void_bool(self.0, shown)
}

///|
let m_list_fragment__set_selection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/ListFragment", b"setSelection", b"(I)V", false,
)

///|
/// Set the currently selected list item to the specified position with the adapter's data
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/ListFragment#setSelection(int)>
pub fn ListFragment::set_selection(
  self : ListFragment,
  position : Int32,
) -> Unit {
  m_list_fragment__set_selection.invoke_void_i32(self.0, position)
}

///|
pub fn[T : @JniRuntime.JavaObject] ListFragment::cast(obj : T) -> ListFragment? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Overriding this method is no longer supported and this method will be made final in a future version of Fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getLifecycle()>
pub fn ListFragment::lifecycle(
  self : ListFragment,
) -> @AndroidxLifecycle.Lifecycle {
  self.as_fragment().lifecycle()
}

///|
/// Get a `LifecycleOwner` that represents the `#getView() Fragment's View` lifecycle.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getViewLifecycleOwner()>
pub fn ListFragment::view_lifecycle_owner(
  self : ListFragment,
) -> @AndroidxLifecycle.LifecycleOwner {
  self.as_fragment().view_lifecycle_owner()
}

///|
/// Retrieve a `LiveData` which allows you to observe the `#getViewLifecycleOwner() lifecycle of the Fragment's View`.
/// signature: ()Landroidx/lifecycle/LiveData<Landroidx/lifecycle/LifecycleOwner;>;
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getViewLifecycleOwnerLiveData()>
pub fn ListFragment::view_lifecycle_owner_live_data(
  self : ListFragment,
) -> @AndroidxLifecycle.LiveData[@AndroidxLifecycle.LifecycleOwner] {
  self.as_fragment().view_lifecycle_owner_live_data()
}

///|
/// Returns the `ViewModelStore` associated with this Fragment
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getViewModelStore()>
pub fn ListFragment::view_model_store(
  self : ListFragment,
) -> @AndroidxLifecycle.ViewModelStore {
  self.as_fragment().view_model_store()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getDefaultViewModelProviderFactory()>
pub fn ListFragment::default_view_model_provider_factory(
  self : ListFragment,
) -> @AndroidxLifecycle.ViewModelProvider_Factory {
  self.as_fragment().default_view_model_provider_factory()
}

///|
/// The `#getArguments() Fragment's arguments` when this is first called will be used as the defaults to any `androidx.lifecycle.SavedStateHandle` passed to a view model created using this
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getDefaultViewModelCreationExtras()>
pub fn ListFragment::default_view_model_creation_extras(
  self : ListFragment,
) -> @AndroidxLifecycleViewmodel.CreationExtras {
  self.as_fragment().default_view_model_creation_extras()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getSavedStateRegistry()>
pub fn ListFragment::saved_state_registry(
  self : ListFragment,
) -> @AndroidxSavedstate.SavedStateRegistry {
  self.as_fragment().saved_state_registry()
}

///|
/// Subclasses can not override equals().
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ListFragment::equals(
  self : ListFragment,
  o : T?,
) -> Bool {
  self.as_fragment().equals(o)
}

///|
/// Subclasses can not override hashCode().
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#hashCode()>
pub fn ListFragment::hash_code(self : ListFragment) -> Int32 {
  self.as_fragment().hash_code()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#toString()>
pub fn ListFragment::to_string_(self : ListFragment) -> String {
  self.as_fragment().to_string_()
}

///|
/// Return the identifier this fragment is known by.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getId()>
pub fn ListFragment::id(self : ListFragment) -> Int32 {
  self.as_fragment().id()
}

///|
/// Get the tag name of the fragment, if specified.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getTag()>
pub fn ListFragment::tag(self : ListFragment) -> String? {
  self.as_fragment().tag()
}

///|
/// Supply the construction arguments for this fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setArguments(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ListFragment::set_arguments(
  self : ListFragment,
  args_ : T?,
) -> Unit {
  self.as_fragment().set_arguments(args_)
}

///|
/// Return the arguments supplied when the fragment was instantiated, if any.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getArguments()>
pub fn ListFragment::arguments(self : ListFragment) -> @AndroidOs.Bundle? {
  self.as_fragment().arguments()
}

///|
/// Return the arguments supplied when the fragment was instantiated.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireArguments()>
pub fn ListFragment::require_arguments(
  self : ListFragment,
) -> @AndroidOs.Bundle {
  self.as_fragment().require_arguments()
}

///|
/// Returns true if this fragment is added and its state has already been saved by its host.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isStateSaved()>
pub fn ListFragment::is_state_saved(self : ListFragment) -> Bool {
  self.as_fragment().is_state_saved()
}

///|
/// Set the initial saved state that this Fragment should restore itself from when first being constructed, as returned by `FragmentManager#saveFragmentInstanceState(Fragment)` FragmentManager.saveFragmentInstanceState}.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setInitialSavedState(androidx.fragment.app.Fragment.SavedState)>
pub fn[T : IsFragment_SavedState] ListFragment::set_initial_saved_state(
  self : ListFragment,
  state : T,
) -> Unit {
  self.as_fragment().set_initial_saved_state(state)
}

///|
/// Optional target for this fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setTargetFragment(androidx.fragment.app.Fragment,%20int)>
pub fn[T : IsFragment] ListFragment::set_target_fragment(
  self : ListFragment,
  fragment : T?,
  request_code : Int32,
) -> Unit {
  self.as_fragment().set_target_fragment(fragment, request_code)
}

///|
/// Return the target fragment set by `#setTargetFragment`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getTargetFragment()>
pub fn ListFragment::target_fragment(self : ListFragment) -> Fragment? {
  self.as_fragment().target_fragment()
}

///|
/// Return the target request code set by `#setTargetFragment`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getTargetRequestCode()>
pub fn ListFragment::target_request_code(self : ListFragment) -> Int32 {
  self.as_fragment().target_request_code()
}

///|
/// Return the `Context` this fragment is currently associated with.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getContext()>
pub fn ListFragment::context(self : ListFragment) -> @AndroidContent.Context? {
  self.as_fragment().context()
}

///|
/// Return the `Context` this fragment is currently associated with.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireContext()>
pub fn ListFragment::require_context(
  self : ListFragment,
) -> @AndroidContent.Context {
  self.as_fragment().require_context()
}

///|
/// Return the `FragmentActivity` this fragment is currently associated with.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getActivity()>
pub fn ListFragment::activity(self : ListFragment) -> FragmentActivity? {
  self.as_fragment().activity()
}

///|
/// Return the `FragmentActivity` this fragment is currently associated with.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireActivity()>
pub fn ListFragment::require_activity(self : ListFragment) -> FragmentActivity {
  self.as_fragment().require_activity()
}

///|
/// Return the host object of this fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getHost()>
pub fn ListFragment::host(self : ListFragment) -> @JavaLang.Object? {
  self.as_fragment().host()
}

///|
/// Return the host object of this fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireHost()>
pub fn ListFragment::require_host(self : ListFragment) -> @JavaLang.Object {
  self.as_fragment().require_host()
}

///|
/// Return requireActivity().getResources().
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getResources()>
pub fn ListFragment::resources(
  self : ListFragment,
) -> @AndroidContentRes.Resources {
  self.as_fragment().resources()
}

///|
/// Return a localized, styled CharSequence from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getText(int)>
pub fn ListFragment::get_text(
  self : ListFragment,
  res_id : Int32,
) -> @JavaLang.CharSequence {
  self.as_fragment().get_text(res_id)
}

///|
/// Return a localized string from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getString(int)>
pub fn ListFragment::get_string(self : ListFragment, res_id : Int32) -> String {
  self.as_fragment().get_string(res_id)
}

///|
/// Return a localized formatted string from the application's package's default string table, substituting the format arguments as defined in `java.util.Formatter` and `java.lang.String#format`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getString(int,%20java.lang.Object[])>
pub fn ListFragment::get_string_array_object(
  self : ListFragment,
  res_id : Int32,
  format_args : @JniRuntime.JObjectArray[@JavaLang.Object]?,
) -> String {
  self.as_fragment().get_string_array_object(res_id, format_args)
}

///|
/// Return the FragmentManager for interacting with fragments associated with this fragment's activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getFragmentManager()>
pub fn ListFragment::fragment_manager(self : ListFragment) -> FragmentManager? {
  self.as_fragment().fragment_manager()
}

///|
/// Return the FragmentManager for interacting with fragments associated with this fragment's activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getParentFragmentManager()>
pub fn ListFragment::parent_fragment_manager(
  self : ListFragment,
) -> FragmentManager {
  self.as_fragment().parent_fragment_manager()
}

///|
/// Return the FragmentManager for interacting with fragments associated with this fragment's activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireFragmentManager()>
pub fn ListFragment::require_fragment_manager(
  self : ListFragment,
) -> FragmentManager {
  self.as_fragment().require_fragment_manager()
}

///|
/// Return a private FragmentManager for placing and managing Fragments inside of this Fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getChildFragmentManager()>
pub fn ListFragment::child_fragment_manager(
  self : ListFragment,
) -> FragmentManager {
  self.as_fragment().child_fragment_manager()
}

///|
/// Returns the parent Fragment containing this Fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getParentFragment()>
pub fn ListFragment::parent_fragment(self : ListFragment) -> Fragment? {
  self.as_fragment().parent_fragment()
}

///|
/// Returns the parent Fragment containing this Fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireParentFragment()>
pub fn ListFragment::require_parent_fragment(self : ListFragment) -> Fragment {
  self.as_fragment().require_parent_fragment()
}

///|
/// Return true if the fragment is currently added to its activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isAdded()>
pub fn ListFragment::is_added(self : ListFragment) -> Bool {
  self.as_fragment().is_added()
}

///|
/// Return true if the fragment has been explicitly detached from the UI.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isDetached()>
pub fn ListFragment::is_detached(self : ListFragment) -> Bool {
  self.as_fragment().is_detached()
}

///|
/// Return true if this fragment is currently being removed from its activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isRemoving()>
pub fn ListFragment::is_removing(self : ListFragment) -> Bool {
  self.as_fragment().is_removing()
}

///|
/// Return true if the layout is included as part of an activity view hierarchy via the &lt;fragment&gt; tag.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isInLayout()>
pub fn ListFragment::is_in_layout(self : ListFragment) -> Bool {
  self.as_fragment().is_in_layout()
}

///|
/// Return true if the fragment is in the resumed state.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isResumed()>
pub fn ListFragment::is_resumed(self : ListFragment) -> Bool {
  self.as_fragment().is_resumed()
}

///|
/// Return true if the fragment is currently visible to the user.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isVisible()>
pub fn ListFragment::is_visible(self : ListFragment) -> Bool {
  self.as_fragment().is_visible()
}

///|
/// Return true if the fragment has been hidden.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isHidden()>
pub fn ListFragment::is_hidden(self : ListFragment) -> Bool {
  self.as_fragment().is_hidden()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#hasOptionsMenu()>
pub fn ListFragment::has_options_menu(self : ListFragment) -> Bool {
  self.as_fragment().has_options_menu()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isMenuVisible()>
pub fn ListFragment::is_menu_visible(self : ListFragment) -> Bool {
  self.as_fragment().is_menu_visible()
}

///|
/// Called when the hidden state (as returned by `#isHidden()` of the fragment or another fragment in its hierarchy has changed.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onHiddenChanged(boolean)>
pub fn ListFragment::on_hidden_changed(
  self : ListFragment,
  hidden : Bool,
) -> Unit {
  self.as_fragment().on_hidden_changed(hidden)
}

///|
/// Control whether a fragment instance is retained across Activity re-creation (such as from a configuration change).
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setRetainInstance(boolean)>
pub fn ListFragment::set_retain_instance(
  self : ListFragment,
  retain : Bool,
) -> Unit {
  self.as_fragment().set_retain_instance(retain)
}

///|
/// Returns true if this fragment instance's state will be retained across configuration changes, and false if it will not.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getRetainInstance()>
pub fn ListFragment::retain_instance(self : ListFragment) -> Bool {
  self.as_fragment().retain_instance()
}

///|
/// Report that this fragment would like to participate in populating the options menu by receiving a call to `#onCreateOptionsMenu` and related methods.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setHasOptionsMenu(boolean)>
pub fn ListFragment::set_has_options_menu(
  self : ListFragment,
  has_menu : Bool,
) -> Unit {
  self.as_fragment().set_has_options_menu(has_menu)
}

///|
/// Set a hint for whether this fragment's menu should be visible.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setMenuVisibility(boolean)>
pub fn ListFragment::set_menu_visibility(
  self : ListFragment,
  menu_visible : Bool,
) -> Unit {
  self.as_fragment().set_menu_visibility(menu_visible)
}

///|
/// Set a hint to the system about whether this fragment's UI is currently visible to the user.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setUserVisibleHint(boolean)>
pub fn ListFragment::set_user_visible_hint(
  self : ListFragment,
  is_visible_to_user : Bool,
) -> Unit {
  self.as_fragment().set_user_visible_hint(is_visible_to_user)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getUserVisibleHint()>
pub fn ListFragment::user_visible_hint(self : ListFragment) -> Bool {
  self.as_fragment().user_visible_hint()
}

///|
/// Return the LoaderManager for this fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getLoaderManager()>
pub fn ListFragment::loader_manager(
  self : ListFragment,
) -> @AndroidxLoaderApp.LoaderManager {
  self.as_fragment().loader_manager()
}

///|
/// Call `Activity#startActivity(Intent)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#startActivity(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ListFragment::start_activity(
  self : ListFragment,
  intent : T,
) -> Unit {
  self.as_fragment().start_activity(intent)
}

///|
/// Call `Activity#startActivity(Intent, Bundle)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#startActivity(android.content.Intent,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsBundle] ListFragment::start_activity_bundle(
  self : ListFragment,
  intent : T0,
  options : T1?,
) -> Unit {
  self.as_fragment().start_activity_bundle(intent, options)
}

///|
/// Call `Activity#startActivityForResult(Intent, int)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#startActivityForResult(android.content.Intent,%20int)>
pub fn[T : @AndroidContent.IsIntent] ListFragment::start_activity_for_result(
  self : ListFragment,
  intent : T,
  request_code : Int32,
) -> Unit {
  self.as_fragment().start_activity_for_result(intent, request_code)
}

///|
/// Call `Activity#startActivityForResult(Intent, int, Bundle)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#startActivityForResult(android.content.Intent,%20int,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @AndroidOs.IsBundle] ListFragment::start_activity_for_result_bundle(
  self : ListFragment,
  intent : T0,
  request_code : Int32,
  options : T2?,
) -> Unit {
  self
  .as_fragment()
  .start_activity_for_result_bundle(intent, request_code, options)
}

///|
/// Call `Activity#startIntentSenderForResult(IntentSender, int, Intent, int, int, int,` Bundle)} from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#startIntentSenderForResult(android.content.IntentSender,%20int,%20android.content.Intent,%20int,%20int,%20int,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntentSender,
  T2 : @AndroidContent.IsIntent,
  T6 : @AndroidOs.IsBundle,
] ListFragment::start_intent_sender_for_result(
  self : ListFragment,
  intent : T0,
  request_code : Int32,
  fill_in_intent : T2?,
  flags_mask : Int32,
  flags_values : Int32,
  extra_flags : Int32,
  options : T6?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_fragment()
  .start_intent_sender_for_result(
    intent, request_code, fill_in_intent, flags_mask, flags_values, extra_flags,
    options,
  )
}

///|
/// Receive the result from a previous call to `#startActivityForResult(Intent, int)`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onActivityResult(int,%20int,%20android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ListFragment::on_activity_result(
  self : ListFragment,
  request_code : Int32,
  result_code : Int32,
  data : T?,
) -> Unit {
  self.as_fragment().on_activity_result(request_code, result_code, data)
}

///|
/// Requests permissions to be granted to this application.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requestPermissions(java.lang.String[],%20int)>
pub fn ListFragment::request_permissions(
  self : ListFragment,
  permissions : @JniRuntime.JObjectArray[@JavaLang.JString],
  request_code : Int32,
) -> Unit {
  self.as_fragment().request_permissions(permissions, request_code)
}

///|
/// Callback for the result from requesting permissions.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onRequestPermissionsResult(int,%20java.lang.String[],%20int[])>
pub fn ListFragment::on_request_permissions_result(
  self : ListFragment,
  request_code : Int32,
  permissions : @JniRuntime.JObjectArray[@JavaLang.JString],
  grant_results : @JniRuntime.JIntArray,
) -> Unit {
  self
  .as_fragment()
  .on_request_permissions_result(request_code, permissions, grant_results)
}

///|
/// Gets whether you should show UI with rationale before requesting a permission.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#shouldShowRequestPermissionRationale(java.lang.String)>
pub fn ListFragment::should_show_request_permission_rationale(
  self : ListFragment,
  permission : String,
) -> Bool {
  self.as_fragment().should_show_request_permission_rationale(permission)
}

///|
/// Returns the LayoutInflater used to inflate Views of this Fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onGetLayoutInflater(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ListFragment::on_get_layout_inflater(
  self : ListFragment,
  saved_instance_state : T?,
) -> @AndroidView.LayoutInflater {
  self.as_fragment().on_get_layout_inflater(saved_instance_state)
}

///|
/// Returns the cached LayoutInflater used to inflate Views of this Fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getLayoutInflater()>
pub fn ListFragment::layout_inflater(
  self : ListFragment,
) -> @AndroidView.LayoutInflater {
  self.as_fragment().layout_inflater()
}

///|
/// Override `#onGetLayoutInflater(Bundle)` when you need to change the LayoutInflater or call `#getLayoutInflater()` when you want to retrieve the current LayoutInflater.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getLayoutInflater(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ListFragment::get_layout_inflater(
  self : ListFragment,
  saved_fragment_state : T?,
) -> @AndroidView.LayoutInflater {
  self.as_fragment().get_layout_inflater(saved_fragment_state)
}

///|
/// Called when a fragment is being created as part of a view layout inflation, typically from setting the content view of an activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onInflate(android.content.Context,%20android.util.AttributeSet,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidUtil.IsAttributeSet,
  T2 : @AndroidOs.IsBundle,
] ListFragment::on_inflate_context_attribute_set_bundle(
  self : ListFragment,
  context : T0,
  attrs : T1,
  saved_instance_state : T2?,
) -> Unit {
  self
  .as_fragment()
  .on_inflate_context_attribute_set_bundle(context, attrs, saved_instance_state)
}

///|
/// Called when a fragment is being created as part of a view layout inflation, typically from setting the content view of an activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onInflate(android.app.Activity,%20android.util.AttributeSet,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidApp.IsActivity,
  T1 : @AndroidUtil.IsAttributeSet,
  T2 : @AndroidOs.IsBundle,
] ListFragment::on_inflate(
  self : ListFragment,
  activity : T0,
  attrs : T1,
  saved_instance_state : T2?,
) -> Unit {
  self.as_fragment().on_inflate(activity, attrs, saved_instance_state)
}

///|
/// Called when a fragment is attached as a child of this fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onAttachFragment(androidx.fragment.app.Fragment)>
pub fn[T : IsFragment] ListFragment::on_attach_fragment(
  self : ListFragment,
  child_fragment : T,
) -> Unit {
  self.as_fragment().on_attach_fragment(child_fragment)
}

///|
/// Called when a fragment is first attached to its context.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onAttach(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] ListFragment::on_attach_context(
  self : ListFragment,
  context : T,
) -> Unit {
  self.as_fragment().on_attach_context(context)
}

///|
/// Called when a fragment is first attached to its activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onAttach(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] ListFragment::on_attach(
  self : ListFragment,
  activity : T,
) -> Unit {
  self.as_fragment().on_attach(activity)
}

///|
/// Called when a fragment loads an animation.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onCreateAnimation(int,%20boolean,%20int)>
pub fn ListFragment::on_create_animation(
  self : ListFragment,
  transit : Int32,
  enter : Bool,
  next_anim : Int32,
) -> @AndroidViewAnimation.Animation? {
  self.as_fragment().on_create_animation(transit, enter, next_anim)
}

///|
/// Called when a fragment loads an animator.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onCreateAnimator(int,%20boolean,%20int)>
pub fn ListFragment::on_create_animator(
  self : ListFragment,
  transit : Int32,
  enter : Bool,
  next_anim : Int32,
) -> @AndroidAnimation.Animator? {
  self.as_fragment().on_create_animator(transit, enter, next_anim)
}

///|
/// Called to do initial creation of a fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onCreate(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ListFragment::on_create(
  self : ListFragment,
  saved_instance_state : T?,
) -> Unit {
  self.as_fragment().on_create(saved_instance_state)
}

///|
/// Get the root view for the fragment's layout (the one returned by `#onCreateView`), if provided.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getView()>
pub fn ListFragment::view(self : ListFragment) -> @AndroidView.View? {
  self.as_fragment().view()
}

///|
/// Get the root view for the fragment's layout (the one returned by `#onCreateView`).
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireView()>
pub fn ListFragment::require_view(self : ListFragment) -> @AndroidView.View {
  self.as_fragment().require_view()
}

///|
/// Called when the fragment's activity has been created and this fragment's view hierarchy instantiated.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onActivityCreated(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ListFragment::on_activity_created(
  self : ListFragment,
  saved_instance_state : T?,
) -> Unit {
  self.as_fragment().on_activity_created(saved_instance_state)
}

///|
/// Called when all saved state has been restored into the view hierarchy of the fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onViewStateRestored(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ListFragment::on_view_state_restored(
  self : ListFragment,
  saved_instance_state : T?,
) -> Unit {
  self.as_fragment().on_view_state_restored(saved_instance_state)
}

///|
/// Called when the Fragment is visible to the user.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onStart()>
pub fn ListFragment::on_start(self : ListFragment) -> Unit {
  self.as_fragment().on_start()
}

///|
/// Called when the fragment is visible to the user and actively running.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onResume()>
pub fn ListFragment::on_resume(self : ListFragment) -> Unit {
  self.as_fragment().on_resume()
}

///|
/// Called to ask the fragment to save its current dynamic state, so it can later be reconstructed in a new instance if its process is restarted.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onSaveInstanceState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ListFragment::on_save_instance_state(
  self : ListFragment,
  out_state : T,
) -> Unit {
  self.as_fragment().on_save_instance_state(out_state)
}

///|
/// Called when the Fragment's activity changes from fullscreen mode to multi-window mode and visa-versa.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onMultiWindowModeChanged(boolean)>
pub fn ListFragment::on_multi_window_mode_changed(
  self : ListFragment,
  is_in_multi_window_mode : Bool,
) -> Unit {
  self.as_fragment().on_multi_window_mode_changed(is_in_multi_window_mode)
}

///|
/// Called by the system when the activity changes to and from picture-in-picture mode.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onPictureInPictureModeChanged(boolean)>
pub fn ListFragment::on_picture_in_picture_mode_changed(
  self : ListFragment,
  is_in_picture_in_picture_mode : Bool,
) -> Unit {
  self
  .as_fragment()
  .on_picture_in_picture_mode_changed(is_in_picture_in_picture_mode)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] ListFragment::on_configuration_changed(
  self : ListFragment,
  new_config : T,
) -> Unit {
  self.as_fragment().on_configuration_changed(new_config)
}

///|
/// Callback for when the primary navigation state of this Fragment has changed.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onPrimaryNavigationFragmentChanged(boolean)>
pub fn ListFragment::on_primary_navigation_fragment_changed(
  self : ListFragment,
  is_primary_navigation_fragment : Bool,
) -> Unit {
  self
  .as_fragment()
  .on_primary_navigation_fragment_changed(is_primary_navigation_fragment)
}

///|
/// Called when the Fragment is no longer resumed.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onPause()>
pub fn ListFragment::on_pause(self : ListFragment) -> Unit {
  self.as_fragment().on_pause()
}

///|
/// Called when the Fragment is no longer started.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onStop()>
pub fn ListFragment::on_stop(self : ListFragment) -> Unit {
  self.as_fragment().on_stop()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onLowMemory()>
pub fn ListFragment::on_low_memory(self : ListFragment) -> Unit {
  self.as_fragment().on_low_memory()
}

///|
/// Called when the fragment is no longer in use.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onDestroy()>
pub fn ListFragment::on_destroy(self : ListFragment) -> Unit {
  self.as_fragment().on_destroy()
}

///|
/// Called when the fragment is no longer attached to its activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onDetach()>
pub fn ListFragment::on_detach(self : ListFragment) -> Unit {
  self.as_fragment().on_detach()
}

///|
/// Initialize the contents of the Fragment host's standard options menu.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onCreateOptionsMenu(android.view.Menu,%20android.view.MenuInflater)>
pub fn[T0 : @AndroidView.IsMenu, T1 : @AndroidView.IsMenuInflater] ListFragment::on_create_options_menu(
  self : ListFragment,
  menu : T0,
  inflater : T1,
) -> Unit {
  self.as_fragment().on_create_options_menu(menu, inflater)
}

///|
/// Prepare the Fragment host's standard options menu to be displayed.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onPrepareOptionsMenu(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] ListFragment::on_prepare_options_menu(
  self : ListFragment,
  menu : T,
) -> Unit {
  self.as_fragment().on_prepare_options_menu(menu)
}

///|
/// Called when this fragment's option menu items are no longer being included in the overall options menu.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onDestroyOptionsMenu()>
pub fn ListFragment::on_destroy_options_menu(self : ListFragment) -> Unit {
  self.as_fragment().on_destroy_options_menu()
}

///|
/// This hook is called whenever an item in your options menu is selected.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onOptionsItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] ListFragment::on_options_item_selected(
  self : ListFragment,
  item : T,
) -> Bool {
  self.as_fragment().on_options_item_selected(item)
}

///|
/// This hook is called whenever the options menu is being closed (either by the user canceling the menu with the back/menu button, or when an item is selected).
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onOptionsMenuClosed(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] ListFragment::on_options_menu_closed(
  self : ListFragment,
  menu : T,
) -> Unit {
  self.as_fragment().on_options_menu_closed(menu)
}

///|
/// Called when a context menu for the `view` is about to be shown.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onCreateContextMenu(android.view.ContextMenu,%20android.view.View,%20android.view.ContextMenu.ContextMenuInfo)>
pub fn[
  T0 : @AndroidView.IsContextMenu,
  T1 : @AndroidView.IsView,
  T2 : @AndroidView.IsContextMenu_ContextMenuInfo,
] ListFragment::on_create_context_menu(
  self : ListFragment,
  menu : T0,
  v : T1,
  menu_info : T2?,
) -> Unit {
  self.as_fragment().on_create_context_menu(menu, v, menu_info)
}

///|
/// Registers a context menu to be shown for the given view (multiple views can show the context menu).
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#registerForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] ListFragment::register_for_context_menu(
  self : ListFragment,
  view : T,
) -> Unit {
  self.as_fragment().register_for_context_menu(view)
}

///|
/// Prevents a context menu to be shown for the given view.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#unregisterForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] ListFragment::unregister_for_context_menu(
  self : ListFragment,
  view : T,
) -> Unit {
  self.as_fragment().unregister_for_context_menu(view)
}

///|
/// This hook is called whenever an item in a context menu is selected.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onContextItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] ListFragment::on_context_item_selected(
  self : ListFragment,
  item : T,
) -> Bool {
  self.as_fragment().on_context_item_selected(item)
}

///|
/// When custom transitions are used with Fragments, the enter transition callback is called when this Fragment is attached or detached when not popping the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setEnterSharedElementCallback(androidx.core.app.SharedElementCallback)>
pub fn[T : @AndroidxCoreApp.IsSharedElementCallback] ListFragment::set_enter_shared_element_callback(
  self : ListFragment,
  callback : T?,
) -> Unit {
  self.as_fragment().set_enter_shared_element_callback(callback)
}

///|
/// When custom transitions are used with Fragments, the exit transition callback is called when this Fragment is attached or detached when popping the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setExitSharedElementCallback(androidx.core.app.SharedElementCallback)>
pub fn[T : @AndroidxCoreApp.IsSharedElementCallback] ListFragment::set_exit_shared_element_callback(
  self : ListFragment,
  callback : T?,
) -> Unit {
  self.as_fragment().set_exit_shared_element_callback(callback)
}

///|
/// Sets the Transition that will be used to move Views into the initial scene.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setEnterTransition(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ListFragment::set_enter_transition(
  self : ListFragment,
  transition : T?,
) -> Unit {
  self.as_fragment().set_enter_transition(transition)
}

///|
/// Returns the Transition that will be used to move Views into the initial scene.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getEnterTransition()>
pub fn ListFragment::enter_transition(self : ListFragment) -> @JavaLang.Object? {
  self.as_fragment().enter_transition()
}

///|
/// Sets the Transition that will be used to move Views out of the scene when the Fragment is preparing to be removed, hidden, or detached because of popping the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setReturnTransition(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ListFragment::set_return_transition(
  self : ListFragment,
  transition : T?,
) -> Unit {
  self.as_fragment().set_return_transition(transition)
}

///|
/// Returns the Transition that will be used to move Views out of the scene when the Fragment is preparing to be removed, hidden, or detached because of popping the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getReturnTransition()>
pub fn ListFragment::return_transition(
  self : ListFragment,
) -> @JavaLang.Object? {
  self.as_fragment().return_transition()
}

///|
/// Sets the Transition that will be used to move Views out of the scene when the fragment is removed, hidden, or detached when not popping the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setExitTransition(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ListFragment::set_exit_transition(
  self : ListFragment,
  transition : T?,
) -> Unit {
  self.as_fragment().set_exit_transition(transition)
}

///|
/// Returns the Transition that will be used to move Views out of the scene when the fragment is removed, hidden, or detached when not popping the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getExitTransition()>
pub fn ListFragment::exit_transition(self : ListFragment) -> @JavaLang.Object? {
  self.as_fragment().exit_transition()
}

///|
/// Sets the Transition that will be used to move Views in to the scene when returning due to popping a back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setReenterTransition(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ListFragment::set_reenter_transition(
  self : ListFragment,
  transition : T?,
) -> Unit {
  self.as_fragment().set_reenter_transition(transition)
}

///|
/// Returns the Transition that will be used to move Views in to the scene when returning due to popping a back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getReenterTransition()>
pub fn ListFragment::reenter_transition(
  self : ListFragment,
) -> @JavaLang.Object? {
  self.as_fragment().reenter_transition()
}

///|
/// Sets the Transition that will be used for shared elements transferred into the content Scene.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setSharedElementEnterTransition(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ListFragment::set_shared_element_enter_transition(
  self : ListFragment,
  transition : T?,
) -> Unit {
  self.as_fragment().set_shared_element_enter_transition(transition)
}

///|
/// Returns the Transition that will be used for shared elements transferred into the content Scene.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getSharedElementEnterTransition()>
pub fn ListFragment::shared_element_enter_transition(
  self : ListFragment,
) -> @JavaLang.Object? {
  self.as_fragment().shared_element_enter_transition()
}

///|
/// Sets the Transition that will be used for shared elements transferred back during a pop of the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setSharedElementReturnTransition(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ListFragment::set_shared_element_return_transition(
  self : ListFragment,
  transition : T?,
) -> Unit {
  self.as_fragment().set_shared_element_return_transition(transition)
}

///|
/// Return the Transition that will be used for shared elements transferred back during a pop of the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getSharedElementReturnTransition()>
pub fn ListFragment::shared_element_return_transition(
  self : ListFragment,
) -> @JavaLang.Object? {
  self.as_fragment().shared_element_return_transition()
}

///|
/// Sets whether the the exit transition and enter transition overlap or not.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setAllowEnterTransitionOverlap(boolean)>
pub fn ListFragment::set_allow_enter_transition_overlap(
  self : ListFragment,
  allow : Bool,
) -> Unit {
  self.as_fragment().set_allow_enter_transition_overlap(allow)
}

///|
/// Returns whether the the exit transition and enter transition overlap or not.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getAllowEnterTransitionOverlap()>
pub fn ListFragment::allow_enter_transition_overlap(
  self : ListFragment,
) -> Bool {
  self.as_fragment().allow_enter_transition_overlap()
}

///|
/// Sets whether the the return transition and reenter transition overlap or not.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setAllowReturnTransitionOverlap(boolean)>
pub fn ListFragment::set_allow_return_transition_overlap(
  self : ListFragment,
  allow : Bool,
) -> Unit {
  self.as_fragment().set_allow_return_transition_overlap(allow)
}

///|
/// Returns whether the the return transition and reenter transition overlap or not.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getAllowReturnTransitionOverlap()>
pub fn ListFragment::allow_return_transition_overlap(
  self : ListFragment,
) -> Bool {
  self.as_fragment().allow_return_transition_overlap()
}

///|
/// Postpone the entering Fragment transition until `#startPostponedEnterTransition()` or `FragmentManager#executePendingTransactions()` has been called.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#postponeEnterTransition()>
pub fn ListFragment::postpone_enter_transition(self : ListFragment) -> Unit {
  self.as_fragment().postpone_enter_transition()
}

///|
/// Postpone the entering Fragment transition for a given amount of time and then call `#startPostponedEnterTransition()`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#postponeEnterTransition(long,%20java.util.concurrent.TimeUnit)>
pub fn[T : @JavaUtilConcurrent.IsTimeUnit] ListFragment::postpone_enter_transition_long_time_unit(
  self : ListFragment,
  duration : Int64,
  time_unit : T,
) -> Unit {
  self
  .as_fragment()
  .postpone_enter_transition_long_time_unit(duration, time_unit)
}

///|
/// Begin postponed transitions after `#postponeEnterTransition()` was called.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#startPostponedEnterTransition()>
pub fn ListFragment::start_postponed_enter_transition(
  self : ListFragment,
) -> Unit {
  self.as_fragment().start_postponed_enter_transition()
}

///|
/// Print the Fragments's state into the given stream.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#dump(java.lang.String,%20java.io.FileDescriptor,%20java.io.PrintWriter,%20java.lang.String[])>
pub fn[T1 : @JavaIo.IsFileDescriptor, T2 : @JavaIo.IsPrintWriter] ListFragment::dump(
  self : ListFragment,
  prefix : String,
  fd : T1?,
  writer : T2,
  args_ : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Unit {
  self.as_fragment().dump(prefix, fd, writer, args_)
}

///|
/// If the host of this fragment is an `ActivityResultRegistryOwner` the `ActivityResultRegistry` of the host will be used.
/// signature: <I:Ljava/lang/Object;O:Ljava/lang/Object;>(Landroidx/activity/result/contract/ActivityResultContract<TI;TO;>;Landroidx/activity/result/ActivityResultCallback<TO;>;)Landroidx/activity/result/ActivityResultLauncher<TI;>;
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#registerForActivityResult(androidx.activity.result.contract.ActivityResultContract,%20androidx.activity.result.ActivityResultCallback)>
pub fn[I, O, T : @AndroidxActivityResult.IsActivityResultCallback] ListFragment::register_for_activity_result(
  self : ListFragment,
  contract : @AndroidxActivityResultContract.ActivityResultContract[I, O],
  callback : T,
) -> @AndroidxActivityResult.ActivityResultLauncher[I] {
  self.as_fragment().register_for_activity_result(contract, callback)
}

///|
/// signature: <I:Ljava/lang/Object;O:Ljava/lang/Object;>(Landroidx/activity/result/contract/ActivityResultContract<TI;TO;>;Landroidx/activity/result/ActivityResultRegistry;Landroidx/activity/result/ActivityResultCallback<TO;>;)Landroidx/activity/result/ActivityResultLauncher<TI;>;
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#registerForActivityResult(androidx.activity.result.contract.ActivityResultContract,%20androidx.activity.result.ActivityResultRegistry,%20androidx.activity.result.ActivityResultCallback)>
pub fn[
  I,
  O,
  T1 : @AndroidxActivityResult.IsActivityResultRegistry,
  T2 : @AndroidxActivityResult.IsActivityResultCallback,
] ListFragment::register_for_activity_result_activity_result_registry_activity_result_callback(
  self : ListFragment,
  contract : @AndroidxActivityResultContract.ActivityResultContract[I, O],
  registry : T1,
  callback : T2,
) -> @AndroidxActivityResult.ActivityResultLauncher[I] {
  self
  .as_fragment()
  .register_for_activity_result_activity_result_registry_activity_result_callback(
    contract, registry, callback,
  )
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#peekAvailableContext()>
pub fn ListFragment::peek_available_context(
  self : ListFragment,
) -> @AndroidContent.Context? {
  self.as_fragment().peek_available_context()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#addOnContextAvailableListener(androidx.activity.contextaware.OnContextAvailableListener)>
pub fn[T : @AndroidxActivityContextaware.IsOnContextAvailableListener] ListFragment::add_on_context_available_listener(
  self : ListFragment,
  listener : T,
) -> Unit {
  self.as_fragment().add_on_context_available_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#removeOnContextAvailableListener(androidx.activity.contextaware.OnContextAvailableListener)>
pub fn[T : @AndroidxActivityContextaware.IsOnContextAvailableListener] ListFragment::remove_on_context_available_listener(
  self : ListFragment,
  listener : T,
) -> Unit {
  self.as_fragment().remove_on_context_available_listener(listener)
}
