///|
/// A fragment that displays a list of items by binding to a data source such as an array or Cursor, and exposes event handlers when the user selects an item.
/// Docs: <https://developer.android.com/reference/android/app/ListFragment>
/// java: android.app.ListFragment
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
  Some(b"android/app/ListFragment")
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
pub impl IsFragment for ListFragment with fn as_fragment(self) {
  Fragment::from_jobject(self.0)
}

///|
pub extend ListFragment with IsFragment::{as_fragment}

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
pub impl @AndroidContent.IsComponentCallbacks2 for ListFragment with fn as_component_callbacks2(
  self,
) {
  @AndroidContent.ComponentCallbacks2::from_jobject(self.0)
}

///|
pub extend ListFragment with @AndroidContent.IsComponentCallbacks2::{
  as_component_callbacks2,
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
pub impl @JavaLang.IsObject for ListFragment with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ListFragment with @JavaLang.IsObject::{as_object}

///|
let m_list_fragment__list_adapter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ListFragment", b"getListAdapter", b"()Landroid/widget/ListAdapter;",
  false,
)

///|
/// Get the ListAdapter associated with this fragment's ListView.
/// Docs: <https://developer.android.com/reference/android/app/ListFragment#getListAdapter()>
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
  b"android/app/ListFragment", b"getListView", b"()Landroid/widget/ListView;", false,
)

///|
/// Get the fragment's list view widget.
/// Docs: <https://developer.android.com/reference/android/app/ListFragment#getListView()>
pub fn ListFragment::list_view(self : ListFragment) -> @AndroidWidget.ListView? {
  let value = m_list_fragment__list_view.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidWidget.ListView::from_jobject(obj))
  }
}

///|
let m_list_fragment__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ListFragment", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ListFragment#ListFragment()>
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
  b"android/app/ListFragment", b"onCreateView", b"(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;",
  false,
)

///|
/// Provide default implementation to return a simple list view.
/// Docs: <https://developer.android.com/reference/android/app/ListFragment#onCreateView(android.view.LayoutInflater,%20android.view.ViewGroup,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidView.IsLayoutInflater,
  T1 : @AndroidView.IsViewGroup,
  T2 : @AndroidOs.IsBundle,
] ListFragment::on_create_view(
  self : ListFragment,
  inflater : T0,
  container : T1,
  saved_instance_state : T2,
) -> @AndroidView.View? {
  let args = m_list_fragment__on_create_view.borrow_args(3)
  let held0 = inflater.as_layout_inflater().as_jobject()
  args.set_obj(0, held0)
  let held1 = container.as_view_group().as_jobject()
  args.set_obj(1, held1)
  let held2 = saved_instance_state.as_bundle().as_jobject()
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
  b"android/app/ListFragment", b"onDestroyView", b"()V", false,
)

///|
/// Detach from list view.
/// Docs: <https://developer.android.com/reference/android/app/ListFragment#onDestroyView()>
pub fn ListFragment::on_destroy_view(self : ListFragment) -> Unit {
  m_list_fragment__on_destroy_view.invoke_void_0(self.0)
}

///|
let m_list_fragment__on_list_item_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ListFragment", b"onListItemClick", b"(Landroid/widget/ListView;Landroid/view/View;IJ)V",
  false,
)

///|
/// This method will be called when an item in the list is selected.
/// Docs: <https://developer.android.com/reference/android/app/ListFragment#onListItemClick(android.widget.ListView,%20android.view.View,%20int,%20long)>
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
  b"android/app/ListFragment", b"onViewCreated", b"(Landroid/view/View;Landroid/os/Bundle;)V",
  false,
)

///|
/// Attach to list view once the view hierarchy has been created.
/// Docs: <https://developer.android.com/reference/android/app/ListFragment#onViewCreated(android.view.View,%20android.os.Bundle)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidOs.IsBundle] ListFragment::on_view_created(
  self : ListFragment,
  view : T0,
  saved_instance_state : T1,
) -> Unit {
  m_list_fragment__on_view_created.invoke_void_obj_obj(
    self.0,
    view.as_view().as_jobject(),
    saved_instance_state.as_bundle().as_jobject(),
  )
}

///|
let m_list_fragment__selected_item_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ListFragment", b"getSelectedItemId", b"()J", false,
)

///|
/// Get the cursor row ID of the currently selected list item.
/// Docs: <https://developer.android.com/reference/android/app/ListFragment#getSelectedItemId()>
pub fn ListFragment::selected_item_id(self : ListFragment) -> Int64 {
  let value = m_list_fragment__selected_item_id.invoke_i64_0(self.0)
  value
}

///|
let m_list_fragment__selected_item_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ListFragment", b"getSelectedItemPosition", b"()I", false,
)

///|
/// Get the position of the currently selected list item.
/// Docs: <https://developer.android.com/reference/android/app/ListFragment#getSelectedItemPosition()>
pub fn ListFragment::selected_item_position(self : ListFragment) -> Int32 {
  let value = m_list_fragment__selected_item_position.invoke_i32_0(self.0)
  value
}

///|
let m_list_fragment__set_empty_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ListFragment", b"setEmptyText", b"(Ljava/lang/CharSequence;)V", false,
)

///|
/// The default content for a ListFragment has a TextView that can be shown when the list is empty.
/// Docs: <https://developer.android.com/reference/android/app/ListFragment#setEmptyText(java.lang.CharSequence)>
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
  b"android/app/ListFragment", b"setListAdapter", b"(Landroid/widget/ListAdapter;)V",
  false,
)

///|
/// Provide the cursor for the list view.
/// Docs: <https://developer.android.com/reference/android/app/ListFragment#setListAdapter(android.widget.ListAdapter)>
pub fn[T : @AndroidWidget.IsListAdapter] ListFragment::set_list_adapter(
  self : ListFragment,
  adapter : T,
) -> Unit {
  m_list_fragment__set_list_adapter.invoke_void_obj(
    self.0,
    adapter.as_list_adapter().as_jobject(),
  )
}

///|
let m_list_fragment__set_list_shown : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ListFragment", b"setListShown", b"(Z)V", false,
)

///|
/// Control whether the list is being displayed.
/// Docs: <https://developer.android.com/reference/android/app/ListFragment#setListShown(boolean)>
pub fn ListFragment::set_list_shown(self : ListFragment, shown : Bool) -> Unit {
  m_list_fragment__set_list_shown.invoke_void_bool(self.0, shown)
}

///|
let m_list_fragment__set_list_shown_no_animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ListFragment", b"setListShownNoAnimation", b"(Z)V", false,
)

///|
/// Like `#setListShown(boolean)`, but no animation is used when transitioning from the previous state.
/// Docs: <https://developer.android.com/reference/android/app/ListFragment#setListShownNoAnimation(boolean)>
pub fn ListFragment::set_list_shown_no_animation(
  self : ListFragment,
  shown : Bool,
) -> Unit {
  m_list_fragment__set_list_shown_no_animation.invoke_void_bool(self.0, shown)
}

///|
let m_list_fragment__set_selection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ListFragment", b"setSelection", b"(I)V", false,
)

///|
/// Set the currently selected list item to the specified position with the adapter's data
/// Docs: <https://developer.android.com/reference/android/app/ListFragment#setSelection(int)>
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
/// Subclasses can not override equals().
/// Docs: <https://developer.android.com/reference/android/app/Fragment#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ListFragment::equals(
  self : ListFragment,
  o : T?,
) -> Bool {
  self.as_fragment().equals(o)
}

///|
/// Subclasses can not override hashCode().
/// Docs: <https://developer.android.com/reference/android/app/Fragment#hashCode()>
pub fn ListFragment::hash_code(self : ListFragment) -> Int32 {
  self.as_fragment().hash_code()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Fragment#toString()>
pub fn ListFragment::to_string_(self : ListFragment) -> String? {
  self.as_fragment().to_string_()
}

///|
/// Return the identifier this fragment is known by.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getId()>
pub fn ListFragment::id(self : ListFragment) -> Int32 {
  self.as_fragment().id()
}

///|
/// Get the tag name of the fragment, if specified.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getTag()>
pub fn ListFragment::tag(self : ListFragment) -> String? {
  self.as_fragment().tag()
}

///|
/// Supply the construction arguments for this fragment.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setArguments(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ListFragment::set_arguments(
  self : ListFragment,
  args_ : T,
) -> Unit {
  self.as_fragment().set_arguments(args_)
}

///|
/// Return the arguments supplied to `#setArguments`, if any.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getArguments()>
pub fn ListFragment::arguments(self : ListFragment) -> @AndroidOs.Bundle? {
  self.as_fragment().arguments()
}

///|
/// Returns true if this fragment is added and its state has already been saved by its host.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#isStateSaved()>
pub fn ListFragment::is_state_saved(self : ListFragment) -> Bool {
  self.as_fragment().is_state_saved()
}

///|
/// Set the initial saved state that this Fragment should restore itself from when first being constructed, as returned by `FragmentManager#saveFragmentInstanceState(Fragment)` FragmentManager.saveFragmentInstanceState}.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setInitialSavedState(android.app.Fragment.SavedState)>
pub fn[T : IsFragment_SavedState] ListFragment::set_initial_saved_state(
  self : ListFragment,
  state : T,
) -> Unit {
  self.as_fragment().set_initial_saved_state(state)
}

///|
/// Optional target for this fragment.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setTargetFragment(android.app.Fragment,%20int)>
pub fn[T : IsFragment] ListFragment::set_target_fragment(
  self : ListFragment,
  fragment : T,
  request_code : Int32,
) -> Unit {
  self.as_fragment().set_target_fragment(fragment, request_code)
}

///|
/// Return the target fragment set by `#setTargetFragment`.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getTargetFragment()>
pub fn ListFragment::target_fragment(self : ListFragment) -> Fragment? {
  self.as_fragment().target_fragment()
}

///|
/// Return the target request code set by `#setTargetFragment`.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getTargetRequestCode()>
pub fn ListFragment::target_request_code(self : ListFragment) -> Int32 {
  self.as_fragment().target_request_code()
}

///|
/// Return the `Context` this fragment is currently associated with.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getContext()>
pub fn ListFragment::context(self : ListFragment) -> @AndroidContent.Context? {
  self.as_fragment().context()
}

///|
/// Return the Activity this fragment is currently associated with.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getActivity()>
pub fn ListFragment::activity(self : ListFragment) -> Activity? {
  self.as_fragment().activity()
}

///|
/// Return the host object of this fragment.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getHost()>
pub fn ListFragment::host(self : ListFragment) -> @JavaLang.Object? {
  self.as_fragment().host()
}

///|
/// Return getActivity().getResources().
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getResources()>
pub fn ListFragment::resources(
  self : ListFragment,
) -> @AndroidContentRes.Resources? {
  self.as_fragment().resources()
}

///|
/// Return a localized, styled CharSequence from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getText(int)>
pub fn ListFragment::get_text(
  self : ListFragment,
  res_id : Int32,
) -> @JavaLang.CharSequence? {
  self.as_fragment().get_text(res_id)
}

///|
/// Return a localized string from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getString(int)>
pub fn ListFragment::get_string(self : ListFragment, res_id : Int32) -> String? {
  self.as_fragment().get_string(res_id)
}

///|
/// Return a localized formatted string from the application's package's default string table, substituting the format arguments as defined in `java.util.Formatter` and `java.lang.String#format`.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getString(int,%20java.lang.Object[])>
pub fn ListFragment::get_string_array_object(
  self : ListFragment,
  res_id : Int32,
  format_args : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> String? {
  self.as_fragment().get_string_array_object(res_id, format_args)
}

///|
/// Return the FragmentManager for interacting with fragments associated with this fragment's activity.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getFragmentManager()>
pub fn ListFragment::fragment_manager(self : ListFragment) -> FragmentManager? {
  self.as_fragment().fragment_manager()
}

///|
/// Return a private FragmentManager for placing and managing Fragments inside of this Fragment.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getChildFragmentManager()>
pub fn ListFragment::child_fragment_manager(
  self : ListFragment,
) -> FragmentManager? {
  self.as_fragment().child_fragment_manager()
}

///|
/// Returns the parent Fragment containing this Fragment.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getParentFragment()>
pub fn ListFragment::parent_fragment(self : ListFragment) -> Fragment? {
  self.as_fragment().parent_fragment()
}

///|
/// Return true if the fragment is currently added to its activity.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#isAdded()>
pub fn ListFragment::is_added(self : ListFragment) -> Bool {
  self.as_fragment().is_added()
}

///|
/// Return true if the fragment has been explicitly detached from the UI.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#isDetached()>
pub fn ListFragment::is_detached(self : ListFragment) -> Bool {
  self.as_fragment().is_detached()
}

///|
/// Return true if this fragment is currently being removed from its activity.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#isRemoving()>
pub fn ListFragment::is_removing(self : ListFragment) -> Bool {
  self.as_fragment().is_removing()
}

///|
/// Return true if the layout is included as part of an activity view hierarchy via the &lt;fragment&gt; tag.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#isInLayout()>
pub fn ListFragment::is_in_layout(self : ListFragment) -> Bool {
  self.as_fragment().is_in_layout()
}

///|
/// Return true if the fragment is in the resumed state.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#isResumed()>
pub fn ListFragment::is_resumed(self : ListFragment) -> Bool {
  self.as_fragment().is_resumed()
}

///|
/// Return true if the fragment is currently visible to the user.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#isVisible()>
pub fn ListFragment::is_visible(self : ListFragment) -> Bool {
  self.as_fragment().is_visible()
}

///|
/// Return true if the fragment has been hidden.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#isHidden()>
pub fn ListFragment::is_hidden(self : ListFragment) -> Bool {
  self.as_fragment().is_hidden()
}

///|
/// Called when the hidden state (as returned by `#isHidden()` of the fragment has changed.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onHiddenChanged(boolean)>
pub fn ListFragment::on_hidden_changed(
  self : ListFragment,
  hidden : Bool,
) -> Unit {
  self.as_fragment().on_hidden_changed(hidden)
}

///|
/// Control whether a fragment instance is retained across Activity re-creation (such as from a configuration change).
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setRetainInstance(boolean)>
pub fn ListFragment::set_retain_instance(
  self : ListFragment,
  retain : Bool,
) -> Unit {
  self.as_fragment().set_retain_instance(retain)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getRetainInstance()>
pub fn ListFragment::retain_instance(self : ListFragment) -> Bool {
  self.as_fragment().retain_instance()
}

///|
/// Report that this fragment would like to participate in populating the options menu by receiving a call to `#onCreateOptionsMenu` and related methods.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setHasOptionsMenu(boolean)>
pub fn ListFragment::set_has_options_menu(
  self : ListFragment,
  has_menu : Bool,
) -> Unit {
  self.as_fragment().set_has_options_menu(has_menu)
}

///|
/// Set a hint for whether this fragment's menu should be visible.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setMenuVisibility(boolean)>
pub fn ListFragment::set_menu_visibility(
  self : ListFragment,
  menu_visible : Bool,
) -> Unit {
  self.as_fragment().set_menu_visibility(menu_visible)
}

///|
/// Set a hint to the system about whether this fragment's UI is currently visible to the user.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setUserVisibleHint(boolean)>
pub fn ListFragment::set_user_visible_hint(
  self : ListFragment,
  is_visible_to_user : Bool,
) -> Unit {
  self.as_fragment().set_user_visible_hint(is_visible_to_user)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getUserVisibleHint()>
pub fn ListFragment::user_visible_hint(self : ListFragment) -> Bool {
  self.as_fragment().user_visible_hint()
}

///|
/// Return the LoaderManager for this fragment, creating it if needed.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getLoaderManager()>
pub fn ListFragment::loader_manager(self : ListFragment) -> LoaderManager? {
  self.as_fragment().loader_manager()
}

///|
/// Call `Activity#startActivity(Intent)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#startActivity(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ListFragment::start_activity(
  self : ListFragment,
  intent : T,
) -> Unit {
  self.as_fragment().start_activity(intent)
}

///|
/// Call `Activity#startActivity(Intent, Bundle)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#startActivity(android.content.Intent,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsBundle] ListFragment::start_activity_bundle(
  self : ListFragment,
  intent : T0,
  options : T1,
) -> Unit {
  self.as_fragment().start_activity_bundle(intent, options)
}

///|
/// Call `Activity#startActivityForResult(Intent, int)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#startActivityForResult(android.content.Intent,%20int)>
pub fn[T : @AndroidContent.IsIntent] ListFragment::start_activity_for_result(
  self : ListFragment,
  intent : T,
  request_code : Int32,
) -> Unit {
  self.as_fragment().start_activity_for_result(intent, request_code)
}

///|
/// Call `Activity#startActivityForResult(Intent, int, Bundle)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#startActivityForResult(android.content.Intent,%20int,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @AndroidOs.IsBundle] ListFragment::start_activity_for_result_bundle(
  self : ListFragment,
  intent : T0,
  request_code : Int32,
  options : T2,
) -> Unit {
  self
  .as_fragment()
  .start_activity_for_result_bundle(intent, request_code, options)
}

///|
/// Call `Activity#startIntentSenderForResult(IntentSender, int, Intent, int, int, int,` Bundle)} from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#startIntentSenderForResult(android.content.IntentSender,%20int,%20android.content.Intent,%20int,%20int,%20int,%20android.os.Bundle)>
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
  options : T6,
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
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onActivityResult(int,%20int,%20android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ListFragment::on_activity_result(
  self : ListFragment,
  request_code : Int32,
  result_code : Int32,
  data : T,
) -> Unit {
  self.as_fragment().on_activity_result(request_code, result_code, data)
}

///|
/// Requests permissions to be granted to this application.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#requestPermissions(java.lang.String[],%20int)>
pub fn ListFragment::request_permissions(
  self : ListFragment,
  permissions : @JniRuntime.JObjectArray[@JavaLang.JString],
  request_code : Int32,
) -> Unit {
  self.as_fragment().request_permissions(permissions, request_code)
}

///|
/// Callback for the result from requesting permissions.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onRequestPermissionsResult(int,%20java.lang.String[],%20int[])>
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
/// Docs: <https://developer.android.com/reference/android/app/Fragment#shouldShowRequestPermissionRationale(java.lang.String)>
pub fn ListFragment::should_show_request_permission_rationale(
  self : ListFragment,
  permission : String,
) -> Bool {
  self.as_fragment().should_show_request_permission_rationale(permission)
}

///|
/// Returns the LayoutInflater used to inflate Views of this Fragment.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onGetLayoutInflater(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ListFragment::on_get_layout_inflater(
  self : ListFragment,
  saved_instance_state : T,
) -> @AndroidView.LayoutInflater? {
  self.as_fragment().on_get_layout_inflater(saved_instance_state)
}

///|
/// Returns the cached LayoutInflater used to inflate Views of this Fragment.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getLayoutInflater()>
pub fn ListFragment::layout_inflater(
  self : ListFragment,
) -> @AndroidView.LayoutInflater? {
  self.as_fragment().layout_inflater()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onInflate(android.util.AttributeSet,%20android.os.Bundle)>
pub fn[T0 : @AndroidUtil.IsAttributeSet, T1 : @AndroidOs.IsBundle] ListFragment::on_inflate(
  self : ListFragment,
  attrs : T0,
  saved_instance_state : T1,
) -> Unit {
  self.as_fragment().on_inflate(attrs, saved_instance_state)
}

///|
/// Called when a fragment is being created as part of a view layout inflation, typically from setting the content view of an activity.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onInflate(android.content.Context,%20android.util.AttributeSet,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidUtil.IsAttributeSet,
  T2 : @AndroidOs.IsBundle,
] ListFragment::on_inflate_context_attribute_set_bundle(
  self : ListFragment,
  context : T0,
  attrs : T1,
  saved_instance_state : T2,
) -> Unit {
  self
  .as_fragment()
  .on_inflate_context_attribute_set_bundle(context, attrs, saved_instance_state)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onInflate(android.app.Activity,%20android.util.AttributeSet,%20android.os.Bundle)>
pub fn[
  T0 : IsActivity,
  T1 : @AndroidUtil.IsAttributeSet,
  T2 : @AndroidOs.IsBundle,
] ListFragment::on_inflate_activity_attribute_set_bundle(
  self : ListFragment,
  activity : T0,
  attrs : T1,
  saved_instance_state : T2,
) -> Unit {
  self
  .as_fragment()
  .on_inflate_activity_attribute_set_bundle(
    activity, attrs, saved_instance_state,
  )
}

///|
/// Called when a fragment is attached as a child of this fragment.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onAttachFragment(android.app.Fragment)>
pub fn[T : IsFragment] ListFragment::on_attach_fragment(
  self : ListFragment,
  child_fragment : T,
) -> Unit {
  self.as_fragment().on_attach_fragment(child_fragment)
}

///|
/// Called when a fragment is first attached to its context.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onAttach(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] ListFragment::on_attach_context(
  self : ListFragment,
  context : T,
) -> Unit {
  self.as_fragment().on_attach_context(context)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onAttach(android.app.Activity)>
pub fn[T : IsActivity] ListFragment::on_attach(
  self : ListFragment,
  activity : T,
) -> Unit {
  self.as_fragment().on_attach(activity)
}

///|
/// Called when a fragment loads an animation.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onCreateAnimator(int,%20boolean,%20int)>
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
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onCreate(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ListFragment::on_create(
  self : ListFragment,
  saved_instance_state : T?,
) -> Unit {
  self.as_fragment().on_create(saved_instance_state)
}

///|
/// Get the root view for the fragment's layout (the one returned by `#onCreateView`), if provided.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getView()>
pub fn ListFragment::view(self : ListFragment) -> @AndroidView.View? {
  self.as_fragment().view()
}

///|
/// Called when the fragment's activity has been created and this fragment's view hierarchy instantiated.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onActivityCreated(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ListFragment::on_activity_created(
  self : ListFragment,
  saved_instance_state : T?,
) -> Unit {
  self.as_fragment().on_activity_created(saved_instance_state)
}

///|
/// Called when all saved state has been restored into the view hierarchy of the fragment.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onViewStateRestored(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ListFragment::on_view_state_restored(
  self : ListFragment,
  saved_instance_state : T,
) -> Unit {
  self.as_fragment().on_view_state_restored(saved_instance_state)
}

///|
/// Called when the Fragment is visible to the user.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onStart()>
pub fn ListFragment::on_start(self : ListFragment) -> Unit {
  self.as_fragment().on_start()
}

///|
/// Called when the fragment is visible to the user and actively running.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onResume()>
pub fn ListFragment::on_resume(self : ListFragment) -> Unit {
  self.as_fragment().on_resume()
}

///|
/// Called to ask the fragment to save its current dynamic state, so it can later be reconstructed in a new instance of its process is restarted.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onSaveInstanceState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ListFragment::on_save_instance_state(
  self : ListFragment,
  out_state : T,
) -> Unit {
  self.as_fragment().on_save_instance_state(out_state)
}

///|
/// Called when the Fragment's activity changes from fullscreen mode to multi-window mode and visa-versa.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onMultiWindowModeChanged(boolean,%20android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] ListFragment::on_multi_window_mode_changed_configuration(
  self : ListFragment,
  is_in_multi_window_mode : Bool,
  new_config : T,
) -> Unit {
  self
  .as_fragment()
  .on_multi_window_mode_changed_configuration(
    is_in_multi_window_mode, new_config,
  )
}

///|
/// Called when the Fragment's activity changes from fullscreen mode to multi-window mode and visa-versa.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onMultiWindowModeChanged(boolean)>
pub fn ListFragment::on_multi_window_mode_changed(
  self : ListFragment,
  is_in_multi_window_mode : Bool,
) -> Unit {
  self.as_fragment().on_multi_window_mode_changed(is_in_multi_window_mode)
}

///|
/// Called by the system when the activity changes to and from picture-in-picture mode.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onPictureInPictureModeChanged(boolean,%20android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] ListFragment::on_picture_in_picture_mode_changed_configuration(
  self : ListFragment,
  is_in_picture_in_picture_mode : Bool,
  new_config : T,
) -> Unit {
  self
  .as_fragment()
  .on_picture_in_picture_mode_changed_configuration(
    is_in_picture_in_picture_mode, new_config,
  )
}

///|
/// Called by the system when the activity changes to and from picture-in-picture mode.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onPictureInPictureModeChanged(boolean)>
pub fn ListFragment::on_picture_in_picture_mode_changed(
  self : ListFragment,
  is_in_picture_in_picture_mode : Bool,
) -> Unit {
  self
  .as_fragment()
  .on_picture_in_picture_mode_changed(is_in_picture_in_picture_mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] ListFragment::on_configuration_changed(
  self : ListFragment,
  new_config : T,
) -> Unit {
  self.as_fragment().on_configuration_changed(new_config)
}

///|
/// Called when the Fragment is no longer resumed.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onPause()>
pub fn ListFragment::on_pause(self : ListFragment) -> Unit {
  self.as_fragment().on_pause()
}

///|
/// Called when the Fragment is no longer started.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onStop()>
pub fn ListFragment::on_stop(self : ListFragment) -> Unit {
  self.as_fragment().on_stop()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onLowMemory()>
pub fn ListFragment::on_low_memory(self : ListFragment) -> Unit {
  self.as_fragment().on_low_memory()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onTrimMemory(int)>
pub fn ListFragment::on_trim_memory(self : ListFragment, level : Int32) -> Unit {
  self.as_fragment().on_trim_memory(level)
}

///|
/// Called when the fragment is no longer in use.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onDestroy()>
pub fn ListFragment::on_destroy(self : ListFragment) -> Unit {
  self.as_fragment().on_destroy()
}

///|
/// Called when the fragment is no longer attached to its activity.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onDetach()>
pub fn ListFragment::on_detach(self : ListFragment) -> Unit {
  self.as_fragment().on_detach()
}

///|
/// Initialize the contents of the Activity's standard options menu.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onCreateOptionsMenu(android.view.Menu,%20android.view.MenuInflater)>
pub fn[T0 : @AndroidView.IsMenu, T1 : @AndroidView.IsMenuInflater] ListFragment::on_create_options_menu(
  self : ListFragment,
  menu : T0,
  inflater : T1,
) -> Unit {
  self.as_fragment().on_create_options_menu(menu, inflater)
}

///|
/// Prepare the Screen's standard options menu to be displayed.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onPrepareOptionsMenu(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] ListFragment::on_prepare_options_menu(
  self : ListFragment,
  menu : T,
) -> Unit {
  self.as_fragment().on_prepare_options_menu(menu)
}

///|
/// Called when this fragment's option menu items are no longer being included in the overall options menu.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onDestroyOptionsMenu()>
pub fn ListFragment::on_destroy_options_menu(self : ListFragment) -> Unit {
  self.as_fragment().on_destroy_options_menu()
}

///|
/// This hook is called whenever an item in your options menu is selected.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onOptionsItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] ListFragment::on_options_item_selected(
  self : ListFragment,
  item : T,
) -> Bool {
  self.as_fragment().on_options_item_selected(item)
}

///|
/// This hook is called whenever the options menu is being closed (either by the user canceling the menu with the back/menu button, or when an item is selected).
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onOptionsMenuClosed(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] ListFragment::on_options_menu_closed(
  self : ListFragment,
  menu : T,
) -> Unit {
  self.as_fragment().on_options_menu_closed(menu)
}

///|
/// Called when a context menu for the `view` is about to be shown.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onCreateContextMenu(android.view.ContextMenu,%20android.view.View,%20android.view.ContextMenu.ContextMenuInfo)>
pub fn[
  T0 : @AndroidView.IsContextMenu,
  T1 : @AndroidView.IsView,
  T2 : @AndroidView.IsContextMenu_ContextMenuInfo,
] ListFragment::on_create_context_menu(
  self : ListFragment,
  menu : T0,
  v : T1,
  menu_info : T2,
) -> Unit {
  self.as_fragment().on_create_context_menu(menu, v, menu_info)
}

///|
/// Registers a context menu to be shown for the given view (multiple views can show the context menu).
/// Docs: <https://developer.android.com/reference/android/app/Fragment#registerForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] ListFragment::register_for_context_menu(
  self : ListFragment,
  view : T,
) -> Unit {
  self.as_fragment().register_for_context_menu(view)
}

///|
/// Prevents a context menu to be shown for the given view.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#unregisterForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] ListFragment::unregister_for_context_menu(
  self : ListFragment,
  view : T,
) -> Unit {
  self.as_fragment().unregister_for_context_menu(view)
}

///|
/// This hook is called whenever an item in a context menu is selected.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onContextItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] ListFragment::on_context_item_selected(
  self : ListFragment,
  item : T,
) -> Bool {
  self.as_fragment().on_context_item_selected(item)
}

///|
/// When custom transitions are used with Fragments, the enter transition callback is called when this Fragment is attached or detached when not popping the back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setEnterSharedElementCallback(android.app.SharedElementCallback)>
pub fn[T : IsSharedElementCallback] ListFragment::set_enter_shared_element_callback(
  self : ListFragment,
  callback : T,
) -> Unit {
  self.as_fragment().set_enter_shared_element_callback(callback)
}

///|
/// When custom transitions are used with Fragments, the exit transition callback is called when this Fragment is attached or detached when popping the back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setExitSharedElementCallback(android.app.SharedElementCallback)>
pub fn[T : IsSharedElementCallback] ListFragment::set_exit_shared_element_callback(
  self : ListFragment,
  callback : T,
) -> Unit {
  self.as_fragment().set_exit_shared_element_callback(callback)
}

///|
/// Sets the Transition that will be used to move Views into the initial scene.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setEnterTransition(android.transition.Transition)>
pub fn[T : @AndroidTransition.IsTransition] ListFragment::set_enter_transition(
  self : ListFragment,
  transition : T,
) -> Unit {
  self.as_fragment().set_enter_transition(transition)
}

///|
/// Returns the Transition that will be used to move Views into the initial scene.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getEnterTransition()>
pub fn ListFragment::enter_transition(
  self : ListFragment,
) -> @AndroidTransition.Transition? {
  self.as_fragment().enter_transition()
}

///|
/// Sets the Transition that will be used to move Views out of the scene when the Fragment is preparing to be removed, hidden, or detached because of popping the back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setReturnTransition(android.transition.Transition)>
pub fn[T : @AndroidTransition.IsTransition] ListFragment::set_return_transition(
  self : ListFragment,
  transition : T,
) -> Unit {
  self.as_fragment().set_return_transition(transition)
}

///|
/// Returns the Transition that will be used to move Views out of the scene when the Fragment is preparing to be removed, hidden, or detached because of popping the back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getReturnTransition()>
pub fn ListFragment::return_transition(
  self : ListFragment,
) -> @AndroidTransition.Transition? {
  self.as_fragment().return_transition()
}

///|
/// Sets the Transition that will be used to move Views out of the scene when the fragment is removed, hidden, or detached when not popping the back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setExitTransition(android.transition.Transition)>
pub fn[T : @AndroidTransition.IsTransition] ListFragment::set_exit_transition(
  self : ListFragment,
  transition : T,
) -> Unit {
  self.as_fragment().set_exit_transition(transition)
}

///|
/// Returns the Transition that will be used to move Views out of the scene when the fragment is removed, hidden, or detached when not popping the back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getExitTransition()>
pub fn ListFragment::exit_transition(
  self : ListFragment,
) -> @AndroidTransition.Transition? {
  self.as_fragment().exit_transition()
}

///|
/// Sets the Transition that will be used to move Views in to the scene when returning due to popping a back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setReenterTransition(android.transition.Transition)>
pub fn[T : @AndroidTransition.IsTransition] ListFragment::set_reenter_transition(
  self : ListFragment,
  transition : T,
) -> Unit {
  self.as_fragment().set_reenter_transition(transition)
}

///|
/// Returns the Transition that will be used to move Views in to the scene when returning due to popping a back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getReenterTransition()>
pub fn ListFragment::reenter_transition(
  self : ListFragment,
) -> @AndroidTransition.Transition? {
  self.as_fragment().reenter_transition()
}

///|
/// Sets the Transition that will be used for shared elements transferred into the content Scene.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setSharedElementEnterTransition(android.transition.Transition)>
pub fn[T : @AndroidTransition.IsTransition] ListFragment::set_shared_element_enter_transition(
  self : ListFragment,
  transition : T,
) -> Unit {
  self.as_fragment().set_shared_element_enter_transition(transition)
}

///|
/// Returns the Transition that will be used for shared elements transferred into the content Scene.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getSharedElementEnterTransition()>
pub fn ListFragment::shared_element_enter_transition(
  self : ListFragment,
) -> @AndroidTransition.Transition? {
  self.as_fragment().shared_element_enter_transition()
}

///|
/// Sets the Transition that will be used for shared elements transferred back during a pop of the back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setSharedElementReturnTransition(android.transition.Transition)>
pub fn[T : @AndroidTransition.IsTransition] ListFragment::set_shared_element_return_transition(
  self : ListFragment,
  transition : T,
) -> Unit {
  self.as_fragment().set_shared_element_return_transition(transition)
}

///|
/// Return the Transition that will be used for shared elements transferred back during a pop of the back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getSharedElementReturnTransition()>
pub fn ListFragment::shared_element_return_transition(
  self : ListFragment,
) -> @AndroidTransition.Transition? {
  self.as_fragment().shared_element_return_transition()
}

///|
/// Sets whether the exit transition and enter transition overlap or not.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setAllowEnterTransitionOverlap(boolean)>
pub fn ListFragment::set_allow_enter_transition_overlap(
  self : ListFragment,
  allow : Bool,
) -> Unit {
  self.as_fragment().set_allow_enter_transition_overlap(allow)
}

///|
/// Returns whether the exit transition and enter transition overlap or not.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getAllowEnterTransitionOverlap()>
pub fn ListFragment::allow_enter_transition_overlap(
  self : ListFragment,
) -> Bool {
  self.as_fragment().allow_enter_transition_overlap()
}

///|
/// Sets whether the return transition and reenter transition overlap or not.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setAllowReturnTransitionOverlap(boolean)>
pub fn ListFragment::set_allow_return_transition_overlap(
  self : ListFragment,
  allow : Bool,
) -> Unit {
  self.as_fragment().set_allow_return_transition_overlap(allow)
}

///|
/// Returns whether the return transition and reenter transition overlap or not.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getAllowReturnTransitionOverlap()>
pub fn ListFragment::allow_return_transition_overlap(
  self : ListFragment,
) -> Bool {
  self.as_fragment().allow_return_transition_overlap()
}

///|
/// Postpone the entering Fragment transition until `#startPostponedEnterTransition()` or `FragmentManager#executePendingTransactions()` has been called.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#postponeEnterTransition()>
pub fn ListFragment::postpone_enter_transition(self : ListFragment) -> Unit {
  self.as_fragment().postpone_enter_transition()
}

///|
/// Begin postponed transitions after `#postponeEnterTransition()` was called.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#startPostponedEnterTransition()>
pub fn ListFragment::start_postponed_enter_transition(
  self : ListFragment,
) -> Unit {
  self.as_fragment().start_postponed_enter_transition()
}

///|
/// Print the Fragments's state into the given stream.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#dump(java.lang.String,%20java.io.FileDescriptor,%20java.io.PrintWriter,%20java.lang.String[])>
pub fn[T1 : @JavaIo.IsFileDescriptor, T2 : @JavaIo.IsPrintWriter] ListFragment::dump(
  self : ListFragment,
  prefix : String,
  fd : T1,
  writer : T2,
  args_ : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  self.as_fragment().dump(prefix, fd, writer, args_)
}
