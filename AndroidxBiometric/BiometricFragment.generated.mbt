///|
/// A fragment that hosts the system-dependent UI for `BiometricPrompt` and coordinates logic for the ongoing authentication session across device configuration changes.
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricFragment>
/// java: androidx.biometric.BiometricFragment
pub struct BiometricFragment(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BiometricFragment with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BiometricFragment with fn from_jobject(obj) {
  BiometricFragment(obj)
}

///|
pub impl @JniRuntime.JavaObject for BiometricFragment with fn static_class_name() {
  Some(b"androidx/biometric/BiometricFragment")
}

///|
pub impl Eq for BiometricFragment with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BiometricFragment with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BiometricFragment with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BiometricFragment with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BiometricFragment with Eq::{equal, not_equal}

///|
pub extend BiometricFragment with Hash::{hash_combine, hash}

///|
pub extend BiometricFragment with Show::{output, to_string}

///|
pub impl @debug.Debug for BiometricFragment with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BiometricFragment",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BiometricFragment with @debug.Debug::{to_repr}

///|
pub(open) trait IsBiometricFragment {
  fn as_biometric_fragment(Self) -> BiometricFragment
}

///|
pub impl IsBiometricFragment for BiometricFragment with fn as_biometric_fragment(
  self,
) {
  self
}

///|
pub extend BiometricFragment with IsBiometricFragment::{as_biometric_fragment}

///|
pub impl @AndroidContent.IsComponentCallbacks for BiometricFragment with fn as_component_callbacks(
  self,
) {
  @AndroidContent.ComponentCallbacks::from_jobject(self.0)
}

///|
pub extend BiometricFragment with @AndroidContent.IsComponentCallbacks::{
  as_component_callbacks,
}

///|
pub impl @AndroidView.IsView_OnCreateContextMenuListener for BiometricFragment with fn as_view_on_create_context_menu_listener(
  self,
) {
  @AndroidView.View_OnCreateContextMenuListener::from_jobject(self.0)
}

///|
pub extend BiometricFragment with @AndroidView.IsView_OnCreateContextMenuListener::{
  as_view_on_create_context_menu_listener,
}

///|
pub impl @AndroidxActivityContextaware.IsContextAware for BiometricFragment with fn as_context_aware(
  self,
) {
  @AndroidxActivityContextaware.ContextAware::from_jobject(self.0)
}

///|
pub extend BiometricFragment with @AndroidxActivityContextaware.IsContextAware::{
  as_context_aware,
}

///|
pub impl @AndroidxActivityResult.IsActivityResultCaller for BiometricFragment with fn as_activity_result_caller(
  self,
) {
  @AndroidxActivityResult.ActivityResultCaller::from_jobject(self.0)
}

///|
pub extend BiometricFragment with @AndroidxActivityResult.IsActivityResultCaller::{
  as_activity_result_caller,
}

///|
pub impl @AndroidxFragmentApp.IsFragment for BiometricFragment with fn as_fragment(
  self,
) {
  @AndroidxFragmentApp.Fragment::from_jobject(self.0)
}

///|
pub extend BiometricFragment with @AndroidxFragmentApp.IsFragment::{as_fragment}

///|
pub impl @AndroidxLifecycle.IsHasDefaultViewModelProviderFactory for BiometricFragment with fn as_has_default_view_model_provider_factory(
  self,
) {
  @AndroidxLifecycle.HasDefaultViewModelProviderFactory::from_jobject(self.0)
}

///|
pub extend BiometricFragment with @AndroidxLifecycle.IsHasDefaultViewModelProviderFactory::{
  as_has_default_view_model_provider_factory,
}

///|
pub impl @AndroidxLifecycle.IsLifecycleOwner for BiometricFragment with fn as_lifecycle_owner(
  self,
) {
  @AndroidxLifecycle.LifecycleOwner::from_jobject(self.0)
}

///|
pub extend BiometricFragment with @AndroidxLifecycle.IsLifecycleOwner::{
  as_lifecycle_owner,
}

///|
pub impl @AndroidxLifecycle.IsViewModelStoreOwner for BiometricFragment with fn as_view_model_store_owner(
  self,
) {
  @AndroidxLifecycle.ViewModelStoreOwner::from_jobject(self.0)
}

///|
pub extend BiometricFragment with @AndroidxLifecycle.IsViewModelStoreOwner::{
  as_view_model_store_owner,
}

///|
pub impl @AndroidxSavedstate.IsSavedStateRegistryOwner for BiometricFragment with fn as_saved_state_registry_owner(
  self,
) {
  @AndroidxSavedstate.SavedStateRegistryOwner::from_jobject(self.0)
}

///|
pub extend BiometricFragment with @AndroidxSavedstate.IsSavedStateRegistryOwner::{
  as_saved_state_registry_owner,
}

///|
pub impl @JavaLang.IsObject for BiometricFragment with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BiometricFragment with @JavaLang.IsObject::{as_object}

///|
let m_biometric_fragment__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricFragment", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricFragment#BiometricFragment()>
pub fn BiometricFragment::new() -> BiometricFragment {
  let made = m_biometric_fragment__new.invoke_new_0()
  match made {
    Some(obj) => BiometricFragment::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BiometricFragment::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_biometric_fragment__on_activity_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricFragment", b"onActivityResult", b"(IILandroid/content/Intent;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricFragment#onActivityResult(int,%20int,%20android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] BiometricFragment::on_activity_result(
  self : BiometricFragment,
  request_code : Int32,
  result_code : Int32,
  data : T?,
) -> Unit {
  let args = m_biometric_fragment__on_activity_result.borrow_args(3)
  args.set_i32(0, request_code)
  args.set_i32(1, result_code)
  let held2 = match data {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  args.set_obj(2, held2)
  m_biometric_fragment__on_activity_result.invoke_void(self.0, args)
  m_biometric_fragment__on_activity_result.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_biometric_fragment__on_create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricFragment", b"onCreate", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricFragment#onCreate(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] BiometricFragment::on_create(
  self : BiometricFragment,
  saved_instance_state : T?,
) -> Unit {
  let held0 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_biometric_fragment__on_create.invoke_void_obj(self.0, held0)
}

///|
let m_biometric_fragment__on_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricFragment", b"onStart", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricFragment#onStart()>
pub fn BiometricFragment::on_start(self : BiometricFragment) -> Unit {
  m_biometric_fragment__on_start.invoke_void_0(self.0)
}

///|
let m_biometric_fragment__on_stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/biometric/BiometricFragment", b"onStop", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/biometric/BiometricFragment#onStop()>
pub fn BiometricFragment::on_stop(self : BiometricFragment) -> Unit {
  m_biometric_fragment__on_stop.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] BiometricFragment::cast(
  obj : T,
) -> BiometricFragment? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Overriding this method is no longer supported and this method will be made final in a future version of Fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getLifecycle()>
pub fn BiometricFragment::lifecycle(
  self : BiometricFragment,
) -> @AndroidxLifecycle.Lifecycle {
  self.as_fragment().lifecycle()
}

///|
/// Get a `LifecycleOwner` that represents the `#getView() Fragment's View` lifecycle.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getViewLifecycleOwner()>
pub fn BiometricFragment::view_lifecycle_owner(
  self : BiometricFragment,
) -> @AndroidxLifecycle.LifecycleOwner {
  self.as_fragment().view_lifecycle_owner()
}

///|
/// Retrieve a `LiveData` which allows you to observe the `#getViewLifecycleOwner() lifecycle of the Fragment's View`.
/// signature: ()Landroidx/lifecycle/LiveData<Landroidx/lifecycle/LifecycleOwner;>;
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getViewLifecycleOwnerLiveData()>
pub fn BiometricFragment::view_lifecycle_owner_live_data(
  self : BiometricFragment,
) -> @AndroidxLifecycle.LiveData[@AndroidxLifecycle.LifecycleOwner] {
  self.as_fragment().view_lifecycle_owner_live_data()
}

///|
/// Returns the `ViewModelStore` associated with this Fragment
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getViewModelStore()>
pub fn BiometricFragment::view_model_store(
  self : BiometricFragment,
) -> @AndroidxLifecycle.ViewModelStore {
  self.as_fragment().view_model_store()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getDefaultViewModelProviderFactory()>
pub fn BiometricFragment::default_view_model_provider_factory(
  self : BiometricFragment,
) -> @AndroidxLifecycle.ViewModelProvider_Factory {
  self.as_fragment().default_view_model_provider_factory()
}

///|
/// The `#getArguments() Fragment's arguments` when this is first called will be used as the defaults to any `androidx.lifecycle.SavedStateHandle` passed to a view model created using this
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getDefaultViewModelCreationExtras()>
pub fn BiometricFragment::default_view_model_creation_extras(
  self : BiometricFragment,
) -> @AndroidxLifecycleViewmodel.CreationExtras {
  self.as_fragment().default_view_model_creation_extras()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getSavedStateRegistry()>
pub fn BiometricFragment::saved_state_registry(
  self : BiometricFragment,
) -> @AndroidxSavedstate.SavedStateRegistry {
  self.as_fragment().saved_state_registry()
}

///|
/// Subclasses can not override equals().
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] BiometricFragment::equals(
  self : BiometricFragment,
  o : T?,
) -> Bool {
  self.as_fragment().equals(o)
}

///|
/// Subclasses can not override hashCode().
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#hashCode()>
pub fn BiometricFragment::hash_code(self : BiometricFragment) -> Int32 {
  self.as_fragment().hash_code()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#toString()>
pub fn BiometricFragment::to_string_(self : BiometricFragment) -> String {
  self.as_fragment().to_string_()
}

///|
/// Return the identifier this fragment is known by.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getId()>
pub fn BiometricFragment::id(self : BiometricFragment) -> Int32 {
  self.as_fragment().id()
}

///|
/// Get the tag name of the fragment, if specified.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getTag()>
pub fn BiometricFragment::tag(self : BiometricFragment) -> String? {
  self.as_fragment().tag()
}

///|
/// Supply the construction arguments for this fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setArguments(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] BiometricFragment::set_arguments(
  self : BiometricFragment,
  args_ : T?,
) -> Unit {
  self.as_fragment().set_arguments(args_)
}

///|
/// Return the arguments supplied when the fragment was instantiated, if any.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getArguments()>
pub fn BiometricFragment::arguments(
  self : BiometricFragment,
) -> @AndroidOs.Bundle? {
  self.as_fragment().arguments()
}

///|
/// Return the arguments supplied when the fragment was instantiated.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireArguments()>
pub fn BiometricFragment::require_arguments(
  self : BiometricFragment,
) -> @AndroidOs.Bundle {
  self.as_fragment().require_arguments()
}

///|
/// Returns true if this fragment is added and its state has already been saved by its host.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isStateSaved()>
pub fn BiometricFragment::is_state_saved(self : BiometricFragment) -> Bool {
  self.as_fragment().is_state_saved()
}

///|
/// Set the initial saved state that this Fragment should restore itself from when first being constructed, as returned by `FragmentManager#saveFragmentInstanceState(Fragment)` FragmentManager.saveFragmentInstanceState}.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setInitialSavedState(androidx.fragment.app.Fragment.SavedState)>
pub fn[T : @AndroidxFragmentApp.IsFragment_SavedState] BiometricFragment::set_initial_saved_state(
  self : BiometricFragment,
  state : T,
) -> Unit {
  self.as_fragment().set_initial_saved_state(state)
}

///|
/// Optional target for this fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setTargetFragment(androidx.fragment.app.Fragment,%20int)>
pub fn[T : @AndroidxFragmentApp.IsFragment] BiometricFragment::set_target_fragment(
  self : BiometricFragment,
  fragment : T?,
  request_code : Int32,
) -> Unit {
  self.as_fragment().set_target_fragment(fragment, request_code)
}

///|
/// Return the target fragment set by `#setTargetFragment`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getTargetFragment()>
pub fn BiometricFragment::target_fragment(
  self : BiometricFragment,
) -> @AndroidxFragmentApp.Fragment? {
  self.as_fragment().target_fragment()
}

///|
/// Return the target request code set by `#setTargetFragment`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getTargetRequestCode()>
pub fn BiometricFragment::target_request_code(
  self : BiometricFragment,
) -> Int32 {
  self.as_fragment().target_request_code()
}

///|
/// Return the `Context` this fragment is currently associated with.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getContext()>
pub fn BiometricFragment::context(
  self : BiometricFragment,
) -> @AndroidContent.Context? {
  self.as_fragment().context()
}

///|
/// Return the `Context` this fragment is currently associated with.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireContext()>
pub fn BiometricFragment::require_context(
  self : BiometricFragment,
) -> @AndroidContent.Context {
  self.as_fragment().require_context()
}

///|
/// Return the `FragmentActivity` this fragment is currently associated with.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getActivity()>
pub fn BiometricFragment::activity(
  self : BiometricFragment,
) -> @AndroidxFragmentApp.FragmentActivity? {
  self.as_fragment().activity()
}

///|
/// Return the `FragmentActivity` this fragment is currently associated with.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireActivity()>
pub fn BiometricFragment::require_activity(
  self : BiometricFragment,
) -> @AndroidxFragmentApp.FragmentActivity {
  self.as_fragment().require_activity()
}

///|
/// Return the host object of this fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getHost()>
pub fn BiometricFragment::host(self : BiometricFragment) -> @JavaLang.Object? {
  self.as_fragment().host()
}

///|
/// Return the host object of this fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireHost()>
pub fn BiometricFragment::require_host(
  self : BiometricFragment,
) -> @JavaLang.Object {
  self.as_fragment().require_host()
}

///|
/// Return requireActivity().getResources().
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getResources()>
pub fn BiometricFragment::resources(
  self : BiometricFragment,
) -> @AndroidContentRes.Resources {
  self.as_fragment().resources()
}

///|
/// Return a localized, styled CharSequence from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getText(int)>
pub fn BiometricFragment::get_text(
  self : BiometricFragment,
  res_id : Int32,
) -> @JavaLang.CharSequence {
  self.as_fragment().get_text(res_id)
}

///|
/// Return a localized string from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getString(int)>
pub fn BiometricFragment::get_string(
  self : BiometricFragment,
  res_id : Int32,
) -> String {
  self.as_fragment().get_string(res_id)
}

///|
/// Return a localized formatted string from the application's package's default string table, substituting the format arguments as defined in `java.util.Formatter` and `java.lang.String#format`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getString(int,%20java.lang.Object[])>
pub fn BiometricFragment::get_string_array_object(
  self : BiometricFragment,
  res_id : Int32,
  format_args : @JniRuntime.JObjectArray[@JavaLang.Object]?,
) -> String {
  self.as_fragment().get_string_array_object(res_id, format_args)
}

///|
/// Return the FragmentManager for interacting with fragments associated with this fragment's activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getFragmentManager()>
pub fn BiometricFragment::fragment_manager(
  self : BiometricFragment,
) -> @AndroidxFragmentApp.FragmentManager? {
  self.as_fragment().fragment_manager()
}

///|
/// Return the FragmentManager for interacting with fragments associated with this fragment's activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getParentFragmentManager()>
pub fn BiometricFragment::parent_fragment_manager(
  self : BiometricFragment,
) -> @AndroidxFragmentApp.FragmentManager {
  self.as_fragment().parent_fragment_manager()
}

///|
/// Return the FragmentManager for interacting with fragments associated with this fragment's activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireFragmentManager()>
pub fn BiometricFragment::require_fragment_manager(
  self : BiometricFragment,
) -> @AndroidxFragmentApp.FragmentManager {
  self.as_fragment().require_fragment_manager()
}

///|
/// Return a private FragmentManager for placing and managing Fragments inside of this Fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getChildFragmentManager()>
pub fn BiometricFragment::child_fragment_manager(
  self : BiometricFragment,
) -> @AndroidxFragmentApp.FragmentManager {
  self.as_fragment().child_fragment_manager()
}

///|
/// Returns the parent Fragment containing this Fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getParentFragment()>
pub fn BiometricFragment::parent_fragment(
  self : BiometricFragment,
) -> @AndroidxFragmentApp.Fragment? {
  self.as_fragment().parent_fragment()
}

///|
/// Returns the parent Fragment containing this Fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireParentFragment()>
pub fn BiometricFragment::require_parent_fragment(
  self : BiometricFragment,
) -> @AndroidxFragmentApp.Fragment {
  self.as_fragment().require_parent_fragment()
}

///|
/// Return true if the fragment is currently added to its activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isAdded()>
pub fn BiometricFragment::is_added(self : BiometricFragment) -> Bool {
  self.as_fragment().is_added()
}

///|
/// Return true if the fragment has been explicitly detached from the UI.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isDetached()>
pub fn BiometricFragment::is_detached(self : BiometricFragment) -> Bool {
  self.as_fragment().is_detached()
}

///|
/// Return true if this fragment is currently being removed from its activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isRemoving()>
pub fn BiometricFragment::is_removing(self : BiometricFragment) -> Bool {
  self.as_fragment().is_removing()
}

///|
/// Return true if the layout is included as part of an activity view hierarchy via the &lt;fragment&gt; tag.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isInLayout()>
pub fn BiometricFragment::is_in_layout(self : BiometricFragment) -> Bool {
  self.as_fragment().is_in_layout()
}

///|
/// Return true if the fragment is in the resumed state.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isResumed()>
pub fn BiometricFragment::is_resumed(self : BiometricFragment) -> Bool {
  self.as_fragment().is_resumed()
}

///|
/// Return true if the fragment is currently visible to the user.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isVisible()>
pub fn BiometricFragment::is_visible(self : BiometricFragment) -> Bool {
  self.as_fragment().is_visible()
}

///|
/// Return true if the fragment has been hidden.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isHidden()>
pub fn BiometricFragment::is_hidden(self : BiometricFragment) -> Bool {
  self.as_fragment().is_hidden()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#hasOptionsMenu()>
pub fn BiometricFragment::has_options_menu(self : BiometricFragment) -> Bool {
  self.as_fragment().has_options_menu()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isMenuVisible()>
pub fn BiometricFragment::is_menu_visible(self : BiometricFragment) -> Bool {
  self.as_fragment().is_menu_visible()
}

///|
/// Called when the hidden state (as returned by `#isHidden()` of the fragment or another fragment in its hierarchy has changed.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onHiddenChanged(boolean)>
pub fn BiometricFragment::on_hidden_changed(
  self : BiometricFragment,
  hidden : Bool,
) -> Unit {
  self.as_fragment().on_hidden_changed(hidden)
}

///|
/// Control whether a fragment instance is retained across Activity re-creation (such as from a configuration change).
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setRetainInstance(boolean)>
pub fn BiometricFragment::set_retain_instance(
  self : BiometricFragment,
  retain : Bool,
) -> Unit {
  self.as_fragment().set_retain_instance(retain)
}

///|
/// Returns true if this fragment instance's state will be retained across configuration changes, and false if it will not.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getRetainInstance()>
pub fn BiometricFragment::retain_instance(self : BiometricFragment) -> Bool {
  self.as_fragment().retain_instance()
}

///|
/// Report that this fragment would like to participate in populating the options menu by receiving a call to `#onCreateOptionsMenu` and related methods.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setHasOptionsMenu(boolean)>
pub fn BiometricFragment::set_has_options_menu(
  self : BiometricFragment,
  has_menu : Bool,
) -> Unit {
  self.as_fragment().set_has_options_menu(has_menu)
}

///|
/// Set a hint for whether this fragment's menu should be visible.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setMenuVisibility(boolean)>
pub fn BiometricFragment::set_menu_visibility(
  self : BiometricFragment,
  menu_visible : Bool,
) -> Unit {
  self.as_fragment().set_menu_visibility(menu_visible)
}

///|
/// Set a hint to the system about whether this fragment's UI is currently visible to the user.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setUserVisibleHint(boolean)>
pub fn BiometricFragment::set_user_visible_hint(
  self : BiometricFragment,
  is_visible_to_user : Bool,
) -> Unit {
  self.as_fragment().set_user_visible_hint(is_visible_to_user)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getUserVisibleHint()>
pub fn BiometricFragment::user_visible_hint(self : BiometricFragment) -> Bool {
  self.as_fragment().user_visible_hint()
}

///|
/// Return the LoaderManager for this fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getLoaderManager()>
pub fn BiometricFragment::loader_manager(
  self : BiometricFragment,
) -> @AndroidxLoaderApp.LoaderManager {
  self.as_fragment().loader_manager()
}

///|
/// Call `Activity#startActivity(Intent)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#startActivity(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] BiometricFragment::start_activity(
  self : BiometricFragment,
  intent : T,
) -> Unit {
  self.as_fragment().start_activity(intent)
}

///|
/// Call `Activity#startActivity(Intent, Bundle)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#startActivity(android.content.Intent,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsBundle] BiometricFragment::start_activity_bundle(
  self : BiometricFragment,
  intent : T0,
  options : T1?,
) -> Unit {
  self.as_fragment().start_activity_bundle(intent, options)
}

///|
/// Call `Activity#startActivityForResult(Intent, int)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#startActivityForResult(android.content.Intent,%20int)>
pub fn[T : @AndroidContent.IsIntent] BiometricFragment::start_activity_for_result(
  self : BiometricFragment,
  intent : T,
  request_code : Int32,
) -> Unit {
  self.as_fragment().start_activity_for_result(intent, request_code)
}

///|
/// Call `Activity#startActivityForResult(Intent, int, Bundle)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#startActivityForResult(android.content.Intent,%20int,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @AndroidOs.IsBundle] BiometricFragment::start_activity_for_result_bundle(
  self : BiometricFragment,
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
] BiometricFragment::start_intent_sender_for_result(
  self : BiometricFragment,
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
/// Requests permissions to be granted to this application.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requestPermissions(java.lang.String[],%20int)>
pub fn BiometricFragment::request_permissions(
  self : BiometricFragment,
  permissions : @JniRuntime.JObjectArray[@JavaLang.JString],
  request_code : Int32,
) -> Unit {
  self.as_fragment().request_permissions(permissions, request_code)
}

///|
/// Callback for the result from requesting permissions.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onRequestPermissionsResult(int,%20java.lang.String[],%20int[])>
pub fn BiometricFragment::on_request_permissions_result(
  self : BiometricFragment,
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
pub fn BiometricFragment::should_show_request_permission_rationale(
  self : BiometricFragment,
  permission : String,
) -> Bool {
  self.as_fragment().should_show_request_permission_rationale(permission)
}

///|
/// Returns the LayoutInflater used to inflate Views of this Fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onGetLayoutInflater(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] BiometricFragment::on_get_layout_inflater(
  self : BiometricFragment,
  saved_instance_state : T?,
) -> @AndroidView.LayoutInflater {
  self.as_fragment().on_get_layout_inflater(saved_instance_state)
}

///|
/// Returns the cached LayoutInflater used to inflate Views of this Fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getLayoutInflater()>
pub fn BiometricFragment::layout_inflater(
  self : BiometricFragment,
) -> @AndroidView.LayoutInflater {
  self.as_fragment().layout_inflater()
}

///|
/// Override `#onGetLayoutInflater(Bundle)` when you need to change the LayoutInflater or call `#getLayoutInflater()` when you want to retrieve the current LayoutInflater.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getLayoutInflater(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] BiometricFragment::get_layout_inflater(
  self : BiometricFragment,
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
] BiometricFragment::on_inflate_context_attribute_set_bundle(
  self : BiometricFragment,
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
] BiometricFragment::on_inflate(
  self : BiometricFragment,
  activity : T0,
  attrs : T1,
  saved_instance_state : T2?,
) -> Unit {
  self.as_fragment().on_inflate(activity, attrs, saved_instance_state)
}

///|
/// Called when a fragment is attached as a child of this fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onAttachFragment(androidx.fragment.app.Fragment)>
pub fn[T : @AndroidxFragmentApp.IsFragment] BiometricFragment::on_attach_fragment(
  self : BiometricFragment,
  child_fragment : T,
) -> Unit {
  self.as_fragment().on_attach_fragment(child_fragment)
}

///|
/// Called when a fragment is first attached to its context.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onAttach(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] BiometricFragment::on_attach_context(
  self : BiometricFragment,
  context : T,
) -> Unit {
  self.as_fragment().on_attach_context(context)
}

///|
/// Called when a fragment is first attached to its activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onAttach(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] BiometricFragment::on_attach(
  self : BiometricFragment,
  activity : T,
) -> Unit {
  self.as_fragment().on_attach(activity)
}

///|
/// Called when a fragment loads an animation.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onCreateAnimation(int,%20boolean,%20int)>
pub fn BiometricFragment::on_create_animation(
  self : BiometricFragment,
  transit : Int32,
  enter : Bool,
  next_anim : Int32,
) -> @AndroidViewAnimation.Animation? {
  self.as_fragment().on_create_animation(transit, enter, next_anim)
}

///|
/// Called when a fragment loads an animator.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onCreateAnimator(int,%20boolean,%20int)>
pub fn BiometricFragment::on_create_animator(
  self : BiometricFragment,
  transit : Int32,
  enter : Bool,
  next_anim : Int32,
) -> @AndroidAnimation.Animator? {
  self.as_fragment().on_create_animator(transit, enter, next_anim)
}

///|
/// Called to have the fragment instantiate its user interface view.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onCreateView(android.view.LayoutInflater,%20android.view.ViewGroup,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidView.IsLayoutInflater,
  T1 : @AndroidView.IsViewGroup,
  T2 : @AndroidOs.IsBundle,
] BiometricFragment::on_create_view(
  self : BiometricFragment,
  inflater : T0,
  container : T1?,
  saved_instance_state : T2?,
) -> @AndroidView.View? {
  self.as_fragment().on_create_view(inflater, container, saved_instance_state)
}

///|
/// Called immediately after `#onCreateView(LayoutInflater, ViewGroup, Bundle)` has returned, but before any saved state has been restored in to the view.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onViewCreated(android.view.View,%20android.os.Bundle)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidOs.IsBundle] BiometricFragment::on_view_created(
  self : BiometricFragment,
  view : T0,
  saved_instance_state : T1?,
) -> Unit {
  self.as_fragment().on_view_created(view, saved_instance_state)
}

///|
/// Get the root view for the fragment's layout (the one returned by `#onCreateView`), if provided.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getView()>
pub fn BiometricFragment::view(self : BiometricFragment) -> @AndroidView.View? {
  self.as_fragment().view()
}

///|
/// Get the root view for the fragment's layout (the one returned by `#onCreateView`).
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireView()>
pub fn BiometricFragment::require_view(
  self : BiometricFragment,
) -> @AndroidView.View {
  self.as_fragment().require_view()
}

///|
/// Called when the fragment's activity has been created and this fragment's view hierarchy instantiated.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onActivityCreated(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] BiometricFragment::on_activity_created(
  self : BiometricFragment,
  saved_instance_state : T?,
) -> Unit {
  self.as_fragment().on_activity_created(saved_instance_state)
}

///|
/// Called when all saved state has been restored into the view hierarchy of the fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onViewStateRestored(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] BiometricFragment::on_view_state_restored(
  self : BiometricFragment,
  saved_instance_state : T?,
) -> Unit {
  self.as_fragment().on_view_state_restored(saved_instance_state)
}

///|
/// Called when the fragment is visible to the user and actively running.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onResume()>
pub fn BiometricFragment::on_resume(self : BiometricFragment) -> Unit {
  self.as_fragment().on_resume()
}

///|
/// Called to ask the fragment to save its current dynamic state, so it can later be reconstructed in a new instance if its process is restarted.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onSaveInstanceState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] BiometricFragment::on_save_instance_state(
  self : BiometricFragment,
  out_state : T,
) -> Unit {
  self.as_fragment().on_save_instance_state(out_state)
}

///|
/// Called when the Fragment's activity changes from fullscreen mode to multi-window mode and visa-versa.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onMultiWindowModeChanged(boolean)>
pub fn BiometricFragment::on_multi_window_mode_changed(
  self : BiometricFragment,
  is_in_multi_window_mode : Bool,
) -> Unit {
  self.as_fragment().on_multi_window_mode_changed(is_in_multi_window_mode)
}

///|
/// Called by the system when the activity changes to and from picture-in-picture mode.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onPictureInPictureModeChanged(boolean)>
pub fn BiometricFragment::on_picture_in_picture_mode_changed(
  self : BiometricFragment,
  is_in_picture_in_picture_mode : Bool,
) -> Unit {
  self
  .as_fragment()
  .on_picture_in_picture_mode_changed(is_in_picture_in_picture_mode)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] BiometricFragment::on_configuration_changed(
  self : BiometricFragment,
  new_config : T,
) -> Unit {
  self.as_fragment().on_configuration_changed(new_config)
}

///|
/// Callback for when the primary navigation state of this Fragment has changed.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onPrimaryNavigationFragmentChanged(boolean)>
pub fn BiometricFragment::on_primary_navigation_fragment_changed(
  self : BiometricFragment,
  is_primary_navigation_fragment : Bool,
) -> Unit {
  self
  .as_fragment()
  .on_primary_navigation_fragment_changed(is_primary_navigation_fragment)
}

///|
/// Called when the Fragment is no longer resumed.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onPause()>
pub fn BiometricFragment::on_pause(self : BiometricFragment) -> Unit {
  self.as_fragment().on_pause()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onLowMemory()>
pub fn BiometricFragment::on_low_memory(self : BiometricFragment) -> Unit {
  self.as_fragment().on_low_memory()
}

///|
/// Called when the view previously created by `#onCreateView` has been detached from the fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onDestroyView()>
pub fn BiometricFragment::on_destroy_view(self : BiometricFragment) -> Unit {
  self.as_fragment().on_destroy_view()
}

///|
/// Called when the fragment is no longer in use.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onDestroy()>
pub fn BiometricFragment::on_destroy(self : BiometricFragment) -> Unit {
  self.as_fragment().on_destroy()
}

///|
/// Called when the fragment is no longer attached to its activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onDetach()>
pub fn BiometricFragment::on_detach(self : BiometricFragment) -> Unit {
  self.as_fragment().on_detach()
}

///|
/// Initialize the contents of the Fragment host's standard options menu.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onCreateOptionsMenu(android.view.Menu,%20android.view.MenuInflater)>
pub fn[T0 : @AndroidView.IsMenu, T1 : @AndroidView.IsMenuInflater] BiometricFragment::on_create_options_menu(
  self : BiometricFragment,
  menu : T0,
  inflater : T1,
) -> Unit {
  self.as_fragment().on_create_options_menu(menu, inflater)
}

///|
/// Prepare the Fragment host's standard options menu to be displayed.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onPrepareOptionsMenu(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] BiometricFragment::on_prepare_options_menu(
  self : BiometricFragment,
  menu : T,
) -> Unit {
  self.as_fragment().on_prepare_options_menu(menu)
}

///|
/// Called when this fragment's option menu items are no longer being included in the overall options menu.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onDestroyOptionsMenu()>
pub fn BiometricFragment::on_destroy_options_menu(
  self : BiometricFragment,
) -> Unit {
  self.as_fragment().on_destroy_options_menu()
}

///|
/// This hook is called whenever an item in your options menu is selected.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onOptionsItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] BiometricFragment::on_options_item_selected(
  self : BiometricFragment,
  item : T,
) -> Bool {
  self.as_fragment().on_options_item_selected(item)
}

///|
/// This hook is called whenever the options menu is being closed (either by the user canceling the menu with the back/menu button, or when an item is selected).
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onOptionsMenuClosed(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] BiometricFragment::on_options_menu_closed(
  self : BiometricFragment,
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
] BiometricFragment::on_create_context_menu(
  self : BiometricFragment,
  menu : T0,
  v : T1,
  menu_info : T2?,
) -> Unit {
  self.as_fragment().on_create_context_menu(menu, v, menu_info)
}

///|
/// Registers a context menu to be shown for the given view (multiple views can show the context menu).
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#registerForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] BiometricFragment::register_for_context_menu(
  self : BiometricFragment,
  view : T,
) -> Unit {
  self.as_fragment().register_for_context_menu(view)
}

///|
/// Prevents a context menu to be shown for the given view.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#unregisterForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] BiometricFragment::unregister_for_context_menu(
  self : BiometricFragment,
  view : T,
) -> Unit {
  self.as_fragment().unregister_for_context_menu(view)
}

///|
/// This hook is called whenever an item in a context menu is selected.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onContextItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] BiometricFragment::on_context_item_selected(
  self : BiometricFragment,
  item : T,
) -> Bool {
  self.as_fragment().on_context_item_selected(item)
}

///|
/// When custom transitions are used with Fragments, the enter transition callback is called when this Fragment is attached or detached when not popping the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setEnterSharedElementCallback(androidx.core.app.SharedElementCallback)>
pub fn[T : @AndroidxCoreApp.IsSharedElementCallback] BiometricFragment::set_enter_shared_element_callback(
  self : BiometricFragment,
  callback : T?,
) -> Unit {
  self.as_fragment().set_enter_shared_element_callback(callback)
}

///|
/// When custom transitions are used with Fragments, the exit transition callback is called when this Fragment is attached or detached when popping the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setExitSharedElementCallback(androidx.core.app.SharedElementCallback)>
pub fn[T : @AndroidxCoreApp.IsSharedElementCallback] BiometricFragment::set_exit_shared_element_callback(
  self : BiometricFragment,
  callback : T?,
) -> Unit {
  self.as_fragment().set_exit_shared_element_callback(callback)
}

///|
/// Sets the Transition that will be used to move Views into the initial scene.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setEnterTransition(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] BiometricFragment::set_enter_transition(
  self : BiometricFragment,
  transition : T?,
) -> Unit {
  self.as_fragment().set_enter_transition(transition)
}

///|
/// Returns the Transition that will be used to move Views into the initial scene.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getEnterTransition()>
pub fn BiometricFragment::enter_transition(
  self : BiometricFragment,
) -> @JavaLang.Object? {
  self.as_fragment().enter_transition()
}

///|
/// Sets the Transition that will be used to move Views out of the scene when the Fragment is preparing to be removed, hidden, or detached because of popping the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setReturnTransition(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] BiometricFragment::set_return_transition(
  self : BiometricFragment,
  transition : T?,
) -> Unit {
  self.as_fragment().set_return_transition(transition)
}

///|
/// Returns the Transition that will be used to move Views out of the scene when the Fragment is preparing to be removed, hidden, or detached because of popping the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getReturnTransition()>
pub fn BiometricFragment::return_transition(
  self : BiometricFragment,
) -> @JavaLang.Object? {
  self.as_fragment().return_transition()
}

///|
/// Sets the Transition that will be used to move Views out of the scene when the fragment is removed, hidden, or detached when not popping the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setExitTransition(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] BiometricFragment::set_exit_transition(
  self : BiometricFragment,
  transition : T?,
) -> Unit {
  self.as_fragment().set_exit_transition(transition)
}

///|
/// Returns the Transition that will be used to move Views out of the scene when the fragment is removed, hidden, or detached when not popping the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getExitTransition()>
pub fn BiometricFragment::exit_transition(
  self : BiometricFragment,
) -> @JavaLang.Object? {
  self.as_fragment().exit_transition()
}

///|
/// Sets the Transition that will be used to move Views in to the scene when returning due to popping a back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setReenterTransition(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] BiometricFragment::set_reenter_transition(
  self : BiometricFragment,
  transition : T?,
) -> Unit {
  self.as_fragment().set_reenter_transition(transition)
}

///|
/// Returns the Transition that will be used to move Views in to the scene when returning due to popping a back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getReenterTransition()>
pub fn BiometricFragment::reenter_transition(
  self : BiometricFragment,
) -> @JavaLang.Object? {
  self.as_fragment().reenter_transition()
}

///|
/// Sets the Transition that will be used for shared elements transferred into the content Scene.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setSharedElementEnterTransition(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] BiometricFragment::set_shared_element_enter_transition(
  self : BiometricFragment,
  transition : T?,
) -> Unit {
  self.as_fragment().set_shared_element_enter_transition(transition)
}

///|
/// Returns the Transition that will be used for shared elements transferred into the content Scene.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getSharedElementEnterTransition()>
pub fn BiometricFragment::shared_element_enter_transition(
  self : BiometricFragment,
) -> @JavaLang.Object? {
  self.as_fragment().shared_element_enter_transition()
}

///|
/// Sets the Transition that will be used for shared elements transferred back during a pop of the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setSharedElementReturnTransition(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] BiometricFragment::set_shared_element_return_transition(
  self : BiometricFragment,
  transition : T?,
) -> Unit {
  self.as_fragment().set_shared_element_return_transition(transition)
}

///|
/// Return the Transition that will be used for shared elements transferred back during a pop of the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getSharedElementReturnTransition()>
pub fn BiometricFragment::shared_element_return_transition(
  self : BiometricFragment,
) -> @JavaLang.Object? {
  self.as_fragment().shared_element_return_transition()
}

///|
/// Sets whether the the exit transition and enter transition overlap or not.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setAllowEnterTransitionOverlap(boolean)>
pub fn BiometricFragment::set_allow_enter_transition_overlap(
  self : BiometricFragment,
  allow : Bool,
) -> Unit {
  self.as_fragment().set_allow_enter_transition_overlap(allow)
}

///|
/// Returns whether the the exit transition and enter transition overlap or not.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getAllowEnterTransitionOverlap()>
pub fn BiometricFragment::allow_enter_transition_overlap(
  self : BiometricFragment,
) -> Bool {
  self.as_fragment().allow_enter_transition_overlap()
}

///|
/// Sets whether the the return transition and reenter transition overlap or not.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setAllowReturnTransitionOverlap(boolean)>
pub fn BiometricFragment::set_allow_return_transition_overlap(
  self : BiometricFragment,
  allow : Bool,
) -> Unit {
  self.as_fragment().set_allow_return_transition_overlap(allow)
}

///|
/// Returns whether the the return transition and reenter transition overlap or not.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getAllowReturnTransitionOverlap()>
pub fn BiometricFragment::allow_return_transition_overlap(
  self : BiometricFragment,
) -> Bool {
  self.as_fragment().allow_return_transition_overlap()
}

///|
/// Postpone the entering Fragment transition until `#startPostponedEnterTransition()` or `FragmentManager#executePendingTransactions()` has been called.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#postponeEnterTransition()>
pub fn BiometricFragment::postpone_enter_transition(
  self : BiometricFragment,
) -> Unit {
  self.as_fragment().postpone_enter_transition()
}

///|
/// Postpone the entering Fragment transition for a given amount of time and then call `#startPostponedEnterTransition()`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#postponeEnterTransition(long,%20java.util.concurrent.TimeUnit)>
pub fn[T : @JavaUtilConcurrent.IsTimeUnit] BiometricFragment::postpone_enter_transition_long_time_unit(
  self : BiometricFragment,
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
pub fn BiometricFragment::start_postponed_enter_transition(
  self : BiometricFragment,
) -> Unit {
  self.as_fragment().start_postponed_enter_transition()
}

///|
/// Print the Fragments's state into the given stream.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#dump(java.lang.String,%20java.io.FileDescriptor,%20java.io.PrintWriter,%20java.lang.String[])>
pub fn[T1 : @JavaIo.IsFileDescriptor, T2 : @JavaIo.IsPrintWriter] BiometricFragment::dump(
  self : BiometricFragment,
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
pub fn[I, O, T : @AndroidxActivityResult.IsActivityResultCallback] BiometricFragment::register_for_activity_result(
  self : BiometricFragment,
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
] BiometricFragment::register_for_activity_result_activity_result_registry_activity_result_callback(
  self : BiometricFragment,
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
pub fn BiometricFragment::peek_available_context(
  self : BiometricFragment,
) -> @AndroidContent.Context? {
  self.as_fragment().peek_available_context()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#addOnContextAvailableListener(androidx.activity.contextaware.OnContextAvailableListener)>
pub fn[T : @AndroidxActivityContextaware.IsOnContextAvailableListener] BiometricFragment::add_on_context_available_listener(
  self : BiometricFragment,
  listener : T,
) -> Unit {
  self.as_fragment().add_on_context_available_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#removeOnContextAvailableListener(androidx.activity.contextaware.OnContextAvailableListener)>
pub fn[T : @AndroidxActivityContextaware.IsOnContextAvailableListener] BiometricFragment::remove_on_context_available_listener(
  self : BiometricFragment,
  listener : T,
) -> Unit {
  self.as_fragment().remove_on_context_available_listener(listener)
}
