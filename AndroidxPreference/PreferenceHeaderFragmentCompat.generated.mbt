///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceHeaderFragmentCompat>
/// java: androidx.preference.PreferenceHeaderFragmentCompat
pub struct PreferenceHeaderFragmentCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PreferenceHeaderFragmentCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PreferenceHeaderFragmentCompat with fn from_jobject(
  obj,
) {
  PreferenceHeaderFragmentCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for PreferenceHeaderFragmentCompat with fn static_class_name() {
  Some(b"androidx/preference/PreferenceHeaderFragmentCompat")
}

///|
pub impl Eq for PreferenceHeaderFragmentCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PreferenceHeaderFragmentCompat with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PreferenceHeaderFragmentCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PreferenceHeaderFragmentCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PreferenceHeaderFragmentCompat with Eq::{equal, not_equal}

///|
pub extend PreferenceHeaderFragmentCompat with Hash::{hash_combine, hash}

///|
pub extend PreferenceHeaderFragmentCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for PreferenceHeaderFragmentCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PreferenceHeaderFragmentCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PreferenceHeaderFragmentCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsPreferenceHeaderFragmentCompat {
  fn as_preference_header_fragment_compat(Self) -> PreferenceHeaderFragmentCompat
}

///|
pub impl IsPreferenceHeaderFragmentCompat for PreferenceHeaderFragmentCompat with fn as_preference_header_fragment_compat(
  self,
) {
  self
}

///|
pub extend PreferenceHeaderFragmentCompat with IsPreferenceHeaderFragmentCompat::{
  as_preference_header_fragment_compat,
}

///|
pub impl @AndroidContent.IsComponentCallbacks for PreferenceHeaderFragmentCompat with fn as_component_callbacks(
  self,
) {
  @AndroidContent.ComponentCallbacks::from_jobject(self.0)
}

///|
pub extend PreferenceHeaderFragmentCompat with @AndroidContent.IsComponentCallbacks::{
  as_component_callbacks,
}

///|
pub impl @AndroidView.IsView_OnCreateContextMenuListener for PreferenceHeaderFragmentCompat with fn as_view_on_create_context_menu_listener(
  self,
) {
  @AndroidView.View_OnCreateContextMenuListener::from_jobject(self.0)
}

///|
pub extend PreferenceHeaderFragmentCompat with @AndroidView.IsView_OnCreateContextMenuListener::{
  as_view_on_create_context_menu_listener,
}

///|
pub impl @AndroidxActivityContextaware.IsContextAware for PreferenceHeaderFragmentCompat with fn as_context_aware(
  self,
) {
  @AndroidxActivityContextaware.ContextAware::from_jobject(self.0)
}

///|
pub extend PreferenceHeaderFragmentCompat with @AndroidxActivityContextaware.IsContextAware::{
  as_context_aware,
}

///|
pub impl @AndroidxActivityResult.IsActivityResultCaller for PreferenceHeaderFragmentCompat with fn as_activity_result_caller(
  self,
) {
  @AndroidxActivityResult.ActivityResultCaller::from_jobject(self.0)
}

///|
pub extend PreferenceHeaderFragmentCompat with @AndroidxActivityResult.IsActivityResultCaller::{
  as_activity_result_caller,
}

///|
pub impl @AndroidxFragmentApp.IsFragment for PreferenceHeaderFragmentCompat with fn as_fragment(
  self,
) {
  @AndroidxFragmentApp.Fragment::from_jobject(self.0)
}

///|
pub extend PreferenceHeaderFragmentCompat with @AndroidxFragmentApp.IsFragment::{
  as_fragment,
}

///|
pub impl @AndroidxLifecycle.IsHasDefaultViewModelProviderFactory for PreferenceHeaderFragmentCompat with fn as_has_default_view_model_provider_factory(
  self,
) {
  @AndroidxLifecycle.HasDefaultViewModelProviderFactory::from_jobject(self.0)
}

///|
pub extend PreferenceHeaderFragmentCompat with @AndroidxLifecycle.IsHasDefaultViewModelProviderFactory::{
  as_has_default_view_model_provider_factory,
}

///|
pub impl @AndroidxLifecycle.IsLifecycleOwner for PreferenceHeaderFragmentCompat with fn as_lifecycle_owner(
  self,
) {
  @AndroidxLifecycle.LifecycleOwner::from_jobject(self.0)
}

///|
pub extend PreferenceHeaderFragmentCompat with @AndroidxLifecycle.IsLifecycleOwner::{
  as_lifecycle_owner,
}

///|
pub impl @AndroidxLifecycle.IsViewModelStoreOwner for PreferenceHeaderFragmentCompat with fn as_view_model_store_owner(
  self,
) {
  @AndroidxLifecycle.ViewModelStoreOwner::from_jobject(self.0)
}

///|
pub extend PreferenceHeaderFragmentCompat with @AndroidxLifecycle.IsViewModelStoreOwner::{
  as_view_model_store_owner,
}

///|
pub impl IsPreferenceFragmentCompat_OnPreferenceStartFragmentCallback for PreferenceHeaderFragmentCompat with fn as_preference_fragment_compat_on_preference_start_fragment_callback(
  self,
) {
  PreferenceFragmentCompat_OnPreferenceStartFragmentCallback::from_jobject(
    self.0,
  )
}

///|
pub extend PreferenceHeaderFragmentCompat with IsPreferenceFragmentCompat_OnPreferenceStartFragmentCallback::{
  as_preference_fragment_compat_on_preference_start_fragment_callback,
}

///|
pub impl @AndroidxSavedstate.IsSavedStateRegistryOwner for PreferenceHeaderFragmentCompat with fn as_saved_state_registry_owner(
  self,
) {
  @AndroidxSavedstate.SavedStateRegistryOwner::from_jobject(self.0)
}

///|
pub extend PreferenceHeaderFragmentCompat with @AndroidxSavedstate.IsSavedStateRegistryOwner::{
  as_saved_state_registry_owner,
}

///|
pub impl @JavaLang.IsObject for PreferenceHeaderFragmentCompat with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PreferenceHeaderFragmentCompat with @JavaLang.IsObject::{as_object}

///|
let m_preference_header_fragment_compat__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceHeaderFragmentCompat", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceHeaderFragmentCompat#PreferenceHeaderFragmentCompat()>
pub fn PreferenceHeaderFragmentCompat::new() -> PreferenceHeaderFragmentCompat {
  let made = m_preference_header_fragment_compat__new.invoke_new_0()
  match made {
    Some(obj) => PreferenceHeaderFragmentCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PreferenceHeaderFragmentCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_preference_header_fragment_compat__on_attach_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceHeaderFragmentCompat", b"onAttach", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceHeaderFragmentCompat#onAttach(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] PreferenceHeaderFragmentCompat::on_attach_context(
  self : PreferenceHeaderFragmentCompat,
  context : T,
) -> Unit {
  m_preference_header_fragment_compat__on_attach_context.invoke_void_obj(
    self.0,
    context.as_context().as_jobject(),
  )
}

///|
let m_preference_header_fragment_compat__on_create_initial_detail_fragment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceHeaderFragmentCompat", b"onCreateInitialDetailFragment",
  b"()Landroidx/fragment/app/Fragment;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceHeaderFragmentCompat#onCreateInitialDetailFragment()>
pub fn PreferenceHeaderFragmentCompat::on_create_initial_detail_fragment(
  self : PreferenceHeaderFragmentCompat,
) -> @AndroidxFragmentApp.Fragment? {
  let value = m_preference_header_fragment_compat__on_create_initial_detail_fragment.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidxFragmentApp.Fragment::from_jobject(obj))
  }
}

///|
let m_preference_header_fragment_compat__on_create_preference_header : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceHeaderFragmentCompat", b"onCreatePreferenceHeader",
  b"()Landroidx/preference/PreferenceFragmentCompat;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceHeaderFragmentCompat#onCreatePreferenceHeader()>
pub fn PreferenceHeaderFragmentCompat::on_create_preference_header(
  self : PreferenceHeaderFragmentCompat,
) -> PreferenceFragmentCompat {
  let value = m_preference_header_fragment_compat__on_create_preference_header.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PreferenceFragmentCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PreferenceFragmentCompat::from_jobject(obj)
  }
}

///|
let m_preference_header_fragment_compat__on_create_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceHeaderFragmentCompat", b"onCreateView", b"(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceHeaderFragmentCompat#onCreateView(android.view.LayoutInflater,%20android.view.ViewGroup,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidView.IsLayoutInflater,
  T1 : @AndroidView.IsViewGroup,
  T2 : @AndroidOs.IsBundle,
] PreferenceHeaderFragmentCompat::on_create_view(
  self : PreferenceHeaderFragmentCompat,
  inflater : T0,
  container : T1?,
  saved_instance_state : T2?,
) -> @AndroidView.View {
  let args = m_preference_header_fragment_compat__on_create_view.borrow_args(3)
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
  let value = m_preference_header_fragment_compat__on_create_view.invoke_obj(
    self.0,
    args,
  )
  m_preference_header_fragment_compat__on_create_view.release_args()
  @JniRuntime.keepalive(held0)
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
let m_preference_header_fragment_compat__on_preference_start_fragment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceHeaderFragmentCompat", b"onPreferenceStartFragment",
  b"(Landroidx/preference/PreferenceFragmentCompat;Landroidx/preference/Preference;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceHeaderFragmentCompat#onPreferenceStartFragment(androidx.preference.PreferenceFragmentCompat,%20androidx.preference.Preference)>
pub fn[T0 : IsPreferenceFragmentCompat, T1 : IsPreference] PreferenceHeaderFragmentCompat::on_preference_start_fragment(
  self : PreferenceHeaderFragmentCompat,
  caller : T0,
  pref : T1,
) -> Bool {
  let args = m_preference_header_fragment_compat__on_preference_start_fragment.borrow_args(
    2,
  )
  let held0 = caller.as_preference_fragment_compat().as_jobject()
  args.set_obj(0, held0)
  let held1 = pref.as_preference().as_jobject()
  args.set_obj(1, held1)
  let value = m_preference_header_fragment_compat__on_preference_start_fragment.invoke_bool(
    self.0,
    args,
  )
  m_preference_header_fragment_compat__on_preference_start_fragment.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_preference_header_fragment_compat__on_view_created : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceHeaderFragmentCompat", b"onViewCreated", b"(Landroid/view/View;Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceHeaderFragmentCompat#onViewCreated(android.view.View,%20android.os.Bundle)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidOs.IsBundle] PreferenceHeaderFragmentCompat::on_view_created(
  self : PreferenceHeaderFragmentCompat,
  view : T0,
  saved_instance_state : T1?,
) -> Unit {
  let held1 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_preference_header_fragment_compat__on_view_created.invoke_void_obj_obj(
    self.0,
    view.as_view().as_jobject(),
    held1,
  )
}

///|
let m_preference_header_fragment_compat__on_view_state_restored : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceHeaderFragmentCompat", b"onViewStateRestored",
  b"(Landroid/os/Bundle;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceHeaderFragmentCompat#onViewStateRestored(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PreferenceHeaderFragmentCompat::on_view_state_restored(
  self : PreferenceHeaderFragmentCompat,
  saved_instance_state : T?,
) -> Unit {
  let held0 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_preference_header_fragment_compat__on_view_state_restored.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_preference_header_fragment_compat__sliding_pane_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceHeaderFragmentCompat", b"getSlidingPaneLayout",
  b"()Landroidx/slidingpanelayout/widget/SlidingPaneLayout;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceHeaderFragmentCompat#getSlidingPaneLayout()>
pub fn PreferenceHeaderFragmentCompat::sliding_pane_layout(
  self : PreferenceHeaderFragmentCompat,
) -> @AndroidxSlidingpanelayoutWidget.SlidingPaneLayout {
  let value = m_preference_header_fragment_compat__sliding_pane_layout.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxSlidingpanelayoutWidget.SlidingPaneLayout::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxSlidingpanelayoutWidget.SlidingPaneLayout::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PreferenceHeaderFragmentCompat::cast(
  obj : T,
) -> PreferenceHeaderFragmentCompat? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Overriding this method is no longer supported and this method will be made final in a future version of Fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getLifecycle()>
pub fn PreferenceHeaderFragmentCompat::lifecycle(
  self : PreferenceHeaderFragmentCompat,
) -> @AndroidxLifecycle.Lifecycle {
  self.as_fragment().lifecycle()
}

///|
/// Get a `LifecycleOwner` that represents the `#getView() Fragment's View` lifecycle.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getViewLifecycleOwner()>
pub fn PreferenceHeaderFragmentCompat::view_lifecycle_owner(
  self : PreferenceHeaderFragmentCompat,
) -> @AndroidxLifecycle.LifecycleOwner {
  self.as_fragment().view_lifecycle_owner()
}

///|
/// Retrieve a `LiveData` which allows you to observe the `#getViewLifecycleOwner() lifecycle of the Fragment's View`.
/// signature: ()Landroidx/lifecycle/LiveData<Landroidx/lifecycle/LifecycleOwner;>;
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getViewLifecycleOwnerLiveData()>
pub fn PreferenceHeaderFragmentCompat::view_lifecycle_owner_live_data(
  self : PreferenceHeaderFragmentCompat,
) -> @AndroidxLifecycle.LiveData[@AndroidxLifecycle.LifecycleOwner] {
  self.as_fragment().view_lifecycle_owner_live_data()
}

///|
/// Returns the `ViewModelStore` associated with this Fragment
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getViewModelStore()>
pub fn PreferenceHeaderFragmentCompat::view_model_store(
  self : PreferenceHeaderFragmentCompat,
) -> @AndroidxLifecycle.ViewModelStore {
  self.as_fragment().view_model_store()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getDefaultViewModelProviderFactory()>
pub fn PreferenceHeaderFragmentCompat::default_view_model_provider_factory(
  self : PreferenceHeaderFragmentCompat,
) -> @AndroidxLifecycle.ViewModelProvider_Factory {
  self.as_fragment().default_view_model_provider_factory()
}

///|
/// The `#getArguments() Fragment's arguments` when this is first called will be used as the defaults to any `androidx.lifecycle.SavedStateHandle` passed to a view model created using this
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getDefaultViewModelCreationExtras()>
pub fn PreferenceHeaderFragmentCompat::default_view_model_creation_extras(
  self : PreferenceHeaderFragmentCompat,
) -> @AndroidxLifecycleViewmodel.CreationExtras {
  self.as_fragment().default_view_model_creation_extras()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getSavedStateRegistry()>
pub fn PreferenceHeaderFragmentCompat::saved_state_registry(
  self : PreferenceHeaderFragmentCompat,
) -> @AndroidxSavedstate.SavedStateRegistry {
  self.as_fragment().saved_state_registry()
}

///|
/// Subclasses can not override equals().
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PreferenceHeaderFragmentCompat::equals(
  self : PreferenceHeaderFragmentCompat,
  o : T?,
) -> Bool {
  self.as_fragment().equals(o)
}

///|
/// Subclasses can not override hashCode().
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#hashCode()>
pub fn PreferenceHeaderFragmentCompat::hash_code(
  self : PreferenceHeaderFragmentCompat,
) -> Int32 {
  self.as_fragment().hash_code()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#toString()>
pub fn PreferenceHeaderFragmentCompat::to_string_(
  self : PreferenceHeaderFragmentCompat,
) -> String {
  self.as_fragment().to_string_()
}

///|
/// Return the identifier this fragment is known by.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getId()>
pub fn PreferenceHeaderFragmentCompat::id(
  self : PreferenceHeaderFragmentCompat,
) -> Int32 {
  self.as_fragment().id()
}

///|
/// Get the tag name of the fragment, if specified.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getTag()>
pub fn PreferenceHeaderFragmentCompat::tag(
  self : PreferenceHeaderFragmentCompat,
) -> String? {
  self.as_fragment().tag()
}

///|
/// Supply the construction arguments for this fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setArguments(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PreferenceHeaderFragmentCompat::set_arguments(
  self : PreferenceHeaderFragmentCompat,
  args_ : T?,
) -> Unit {
  self.as_fragment().set_arguments(args_)
}

///|
/// Return the arguments supplied when the fragment was instantiated, if any.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getArguments()>
pub fn PreferenceHeaderFragmentCompat::arguments(
  self : PreferenceHeaderFragmentCompat,
) -> @AndroidOs.Bundle? {
  self.as_fragment().arguments()
}

///|
/// Return the arguments supplied when the fragment was instantiated.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireArguments()>
pub fn PreferenceHeaderFragmentCompat::require_arguments(
  self : PreferenceHeaderFragmentCompat,
) -> @AndroidOs.Bundle {
  self.as_fragment().require_arguments()
}

///|
/// Returns true if this fragment is added and its state has already been saved by its host.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isStateSaved()>
pub fn PreferenceHeaderFragmentCompat::is_state_saved(
  self : PreferenceHeaderFragmentCompat,
) -> Bool {
  self.as_fragment().is_state_saved()
}

///|
/// Set the initial saved state that this Fragment should restore itself from when first being constructed, as returned by `FragmentManager#saveFragmentInstanceState(Fragment)` FragmentManager.saveFragmentInstanceState}.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setInitialSavedState(androidx.fragment.app.Fragment.SavedState)>
pub fn[T : @AndroidxFragmentApp.IsFragment_SavedState] PreferenceHeaderFragmentCompat::set_initial_saved_state(
  self : PreferenceHeaderFragmentCompat,
  state : T,
) -> Unit {
  self.as_fragment().set_initial_saved_state(state)
}

///|
/// Optional target for this fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setTargetFragment(androidx.fragment.app.Fragment,%20int)>
pub fn[T : @AndroidxFragmentApp.IsFragment] PreferenceHeaderFragmentCompat::set_target_fragment(
  self : PreferenceHeaderFragmentCompat,
  fragment : T?,
  request_code : Int32,
) -> Unit {
  self.as_fragment().set_target_fragment(fragment, request_code)
}

///|
/// Return the target fragment set by `#setTargetFragment`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getTargetFragment()>
pub fn PreferenceHeaderFragmentCompat::target_fragment(
  self : PreferenceHeaderFragmentCompat,
) -> @AndroidxFragmentApp.Fragment? {
  self.as_fragment().target_fragment()
}

///|
/// Return the target request code set by `#setTargetFragment`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getTargetRequestCode()>
pub fn PreferenceHeaderFragmentCompat::target_request_code(
  self : PreferenceHeaderFragmentCompat,
) -> Int32 {
  self.as_fragment().target_request_code()
}

///|
/// Return the `Context` this fragment is currently associated with.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getContext()>
pub fn PreferenceHeaderFragmentCompat::context(
  self : PreferenceHeaderFragmentCompat,
) -> @AndroidContent.Context? {
  self.as_fragment().context()
}

///|
/// Return the `Context` this fragment is currently associated with.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireContext()>
pub fn PreferenceHeaderFragmentCompat::require_context(
  self : PreferenceHeaderFragmentCompat,
) -> @AndroidContent.Context {
  self.as_fragment().require_context()
}

///|
/// Return the `FragmentActivity` this fragment is currently associated with.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getActivity()>
pub fn PreferenceHeaderFragmentCompat::activity(
  self : PreferenceHeaderFragmentCompat,
) -> @AndroidxFragmentApp.FragmentActivity? {
  self.as_fragment().activity()
}

///|
/// Return the `FragmentActivity` this fragment is currently associated with.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireActivity()>
pub fn PreferenceHeaderFragmentCompat::require_activity(
  self : PreferenceHeaderFragmentCompat,
) -> @AndroidxFragmentApp.FragmentActivity {
  self.as_fragment().require_activity()
}

///|
/// Return the host object of this fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getHost()>
pub fn PreferenceHeaderFragmentCompat::host(
  self : PreferenceHeaderFragmentCompat,
) -> @JavaLang.Object? {
  self.as_fragment().host()
}

///|
/// Return the host object of this fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireHost()>
pub fn PreferenceHeaderFragmentCompat::require_host(
  self : PreferenceHeaderFragmentCompat,
) -> @JavaLang.Object {
  self.as_fragment().require_host()
}

///|
/// Return requireActivity().getResources().
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getResources()>
pub fn PreferenceHeaderFragmentCompat::resources(
  self : PreferenceHeaderFragmentCompat,
) -> @AndroidContentRes.Resources {
  self.as_fragment().resources()
}

///|
/// Return a localized, styled CharSequence from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getText(int)>
pub fn PreferenceHeaderFragmentCompat::get_text(
  self : PreferenceHeaderFragmentCompat,
  res_id : Int32,
) -> @JavaLang.CharSequence {
  self.as_fragment().get_text(res_id)
}

///|
/// Return a localized string from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getString(int)>
pub fn PreferenceHeaderFragmentCompat::get_string(
  self : PreferenceHeaderFragmentCompat,
  res_id : Int32,
) -> String {
  self.as_fragment().get_string(res_id)
}

///|
/// Return a localized formatted string from the application's package's default string table, substituting the format arguments as defined in `java.util.Formatter` and `java.lang.String#format`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getString(int,%20java.lang.Object[])>
pub fn PreferenceHeaderFragmentCompat::get_string_array_object(
  self : PreferenceHeaderFragmentCompat,
  res_id : Int32,
  format_args : @JniRuntime.JObjectArray[@JavaLang.Object]?,
) -> String {
  self.as_fragment().get_string_array_object(res_id, format_args)
}

///|
/// Return the FragmentManager for interacting with fragments associated with this fragment's activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getFragmentManager()>
pub fn PreferenceHeaderFragmentCompat::fragment_manager(
  self : PreferenceHeaderFragmentCompat,
) -> @AndroidxFragmentApp.FragmentManager? {
  self.as_fragment().fragment_manager()
}

///|
/// Return the FragmentManager for interacting with fragments associated with this fragment's activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getParentFragmentManager()>
pub fn PreferenceHeaderFragmentCompat::parent_fragment_manager(
  self : PreferenceHeaderFragmentCompat,
) -> @AndroidxFragmentApp.FragmentManager {
  self.as_fragment().parent_fragment_manager()
}

///|
/// Return the FragmentManager for interacting with fragments associated with this fragment's activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireFragmentManager()>
pub fn PreferenceHeaderFragmentCompat::require_fragment_manager(
  self : PreferenceHeaderFragmentCompat,
) -> @AndroidxFragmentApp.FragmentManager {
  self.as_fragment().require_fragment_manager()
}

///|
/// Return a private FragmentManager for placing and managing Fragments inside of this Fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getChildFragmentManager()>
pub fn PreferenceHeaderFragmentCompat::child_fragment_manager(
  self : PreferenceHeaderFragmentCompat,
) -> @AndroidxFragmentApp.FragmentManager {
  self.as_fragment().child_fragment_manager()
}

///|
/// Returns the parent Fragment containing this Fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getParentFragment()>
pub fn PreferenceHeaderFragmentCompat::parent_fragment(
  self : PreferenceHeaderFragmentCompat,
) -> @AndroidxFragmentApp.Fragment? {
  self.as_fragment().parent_fragment()
}

///|
/// Returns the parent Fragment containing this Fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireParentFragment()>
pub fn PreferenceHeaderFragmentCompat::require_parent_fragment(
  self : PreferenceHeaderFragmentCompat,
) -> @AndroidxFragmentApp.Fragment {
  self.as_fragment().require_parent_fragment()
}

///|
/// Return true if the fragment is currently added to its activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isAdded()>
pub fn PreferenceHeaderFragmentCompat::is_added(
  self : PreferenceHeaderFragmentCompat,
) -> Bool {
  self.as_fragment().is_added()
}

///|
/// Return true if the fragment has been explicitly detached from the UI.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isDetached()>
pub fn PreferenceHeaderFragmentCompat::is_detached(
  self : PreferenceHeaderFragmentCompat,
) -> Bool {
  self.as_fragment().is_detached()
}

///|
/// Return true if this fragment is currently being removed from its activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isRemoving()>
pub fn PreferenceHeaderFragmentCompat::is_removing(
  self : PreferenceHeaderFragmentCompat,
) -> Bool {
  self.as_fragment().is_removing()
}

///|
/// Return true if the layout is included as part of an activity view hierarchy via the &lt;fragment&gt; tag.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isInLayout()>
pub fn PreferenceHeaderFragmentCompat::is_in_layout(
  self : PreferenceHeaderFragmentCompat,
) -> Bool {
  self.as_fragment().is_in_layout()
}

///|
/// Return true if the fragment is in the resumed state.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isResumed()>
pub fn PreferenceHeaderFragmentCompat::is_resumed(
  self : PreferenceHeaderFragmentCompat,
) -> Bool {
  self.as_fragment().is_resumed()
}

///|
/// Return true if the fragment is currently visible to the user.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isVisible()>
pub fn PreferenceHeaderFragmentCompat::is_visible(
  self : PreferenceHeaderFragmentCompat,
) -> Bool {
  self.as_fragment().is_visible()
}

///|
/// Return true if the fragment has been hidden.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isHidden()>
pub fn PreferenceHeaderFragmentCompat::is_hidden(
  self : PreferenceHeaderFragmentCompat,
) -> Bool {
  self.as_fragment().is_hidden()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#hasOptionsMenu()>
pub fn PreferenceHeaderFragmentCompat::has_options_menu(
  self : PreferenceHeaderFragmentCompat,
) -> Bool {
  self.as_fragment().has_options_menu()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isMenuVisible()>
pub fn PreferenceHeaderFragmentCompat::is_menu_visible(
  self : PreferenceHeaderFragmentCompat,
) -> Bool {
  self.as_fragment().is_menu_visible()
}

///|
/// Called when the hidden state (as returned by `#isHidden()` of the fragment or another fragment in its hierarchy has changed.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onHiddenChanged(boolean)>
pub fn PreferenceHeaderFragmentCompat::on_hidden_changed(
  self : PreferenceHeaderFragmentCompat,
  hidden : Bool,
) -> Unit {
  self.as_fragment().on_hidden_changed(hidden)
}

///|
/// Control whether a fragment instance is retained across Activity re-creation (such as from a configuration change).
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setRetainInstance(boolean)>
pub fn PreferenceHeaderFragmentCompat::set_retain_instance(
  self : PreferenceHeaderFragmentCompat,
  retain : Bool,
) -> Unit {
  self.as_fragment().set_retain_instance(retain)
}

///|
/// Returns true if this fragment instance's state will be retained across configuration changes, and false if it will not.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getRetainInstance()>
pub fn PreferenceHeaderFragmentCompat::retain_instance(
  self : PreferenceHeaderFragmentCompat,
) -> Bool {
  self.as_fragment().retain_instance()
}

///|
/// Report that this fragment would like to participate in populating the options menu by receiving a call to `#onCreateOptionsMenu` and related methods.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setHasOptionsMenu(boolean)>
pub fn PreferenceHeaderFragmentCompat::set_has_options_menu(
  self : PreferenceHeaderFragmentCompat,
  has_menu : Bool,
) -> Unit {
  self.as_fragment().set_has_options_menu(has_menu)
}

///|
/// Set a hint for whether this fragment's menu should be visible.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setMenuVisibility(boolean)>
pub fn PreferenceHeaderFragmentCompat::set_menu_visibility(
  self : PreferenceHeaderFragmentCompat,
  menu_visible : Bool,
) -> Unit {
  self.as_fragment().set_menu_visibility(menu_visible)
}

///|
/// Set a hint to the system about whether this fragment's UI is currently visible to the user.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setUserVisibleHint(boolean)>
pub fn PreferenceHeaderFragmentCompat::set_user_visible_hint(
  self : PreferenceHeaderFragmentCompat,
  is_visible_to_user : Bool,
) -> Unit {
  self.as_fragment().set_user_visible_hint(is_visible_to_user)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getUserVisibleHint()>
pub fn PreferenceHeaderFragmentCompat::user_visible_hint(
  self : PreferenceHeaderFragmentCompat,
) -> Bool {
  self.as_fragment().user_visible_hint()
}

///|
/// Return the LoaderManager for this fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getLoaderManager()>
pub fn PreferenceHeaderFragmentCompat::loader_manager(
  self : PreferenceHeaderFragmentCompat,
) -> @AndroidxLoaderApp.LoaderManager {
  self.as_fragment().loader_manager()
}

///|
/// Call `Activity#startActivity(Intent)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#startActivity(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] PreferenceHeaderFragmentCompat::start_activity(
  self : PreferenceHeaderFragmentCompat,
  intent : T,
) -> Unit {
  self.as_fragment().start_activity(intent)
}

///|
/// Call `Activity#startActivity(Intent, Bundle)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#startActivity(android.content.Intent,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsBundle] PreferenceHeaderFragmentCompat::start_activity_bundle(
  self : PreferenceHeaderFragmentCompat,
  intent : T0,
  options : T1?,
) -> Unit {
  self.as_fragment().start_activity_bundle(intent, options)
}

///|
/// Call `Activity#startActivityForResult(Intent, int)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#startActivityForResult(android.content.Intent,%20int)>
pub fn[T : @AndroidContent.IsIntent] PreferenceHeaderFragmentCompat::start_activity_for_result(
  self : PreferenceHeaderFragmentCompat,
  intent : T,
  request_code : Int32,
) -> Unit {
  self.as_fragment().start_activity_for_result(intent, request_code)
}

///|
/// Call `Activity#startActivityForResult(Intent, int, Bundle)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#startActivityForResult(android.content.Intent,%20int,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @AndroidOs.IsBundle] PreferenceHeaderFragmentCompat::start_activity_for_result_bundle(
  self : PreferenceHeaderFragmentCompat,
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
] PreferenceHeaderFragmentCompat::start_intent_sender_for_result(
  self : PreferenceHeaderFragmentCompat,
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
pub fn[T : @AndroidContent.IsIntent] PreferenceHeaderFragmentCompat::on_activity_result(
  self : PreferenceHeaderFragmentCompat,
  request_code : Int32,
  result_code : Int32,
  data : T?,
) -> Unit {
  self.as_fragment().on_activity_result(request_code, result_code, data)
}

///|
/// Requests permissions to be granted to this application.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requestPermissions(java.lang.String[],%20int)>
pub fn PreferenceHeaderFragmentCompat::request_permissions(
  self : PreferenceHeaderFragmentCompat,
  permissions : @JniRuntime.JObjectArray[@JavaLang.JString],
  request_code : Int32,
) -> Unit {
  self.as_fragment().request_permissions(permissions, request_code)
}

///|
/// Callback for the result from requesting permissions.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onRequestPermissionsResult(int,%20java.lang.String[],%20int[])>
pub fn PreferenceHeaderFragmentCompat::on_request_permissions_result(
  self : PreferenceHeaderFragmentCompat,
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
pub fn PreferenceHeaderFragmentCompat::should_show_request_permission_rationale(
  self : PreferenceHeaderFragmentCompat,
  permission : String,
) -> Bool {
  self.as_fragment().should_show_request_permission_rationale(permission)
}

///|
/// Returns the LayoutInflater used to inflate Views of this Fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onGetLayoutInflater(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PreferenceHeaderFragmentCompat::on_get_layout_inflater(
  self : PreferenceHeaderFragmentCompat,
  saved_instance_state : T?,
) -> @AndroidView.LayoutInflater {
  self.as_fragment().on_get_layout_inflater(saved_instance_state)
}

///|
/// Returns the cached LayoutInflater used to inflate Views of this Fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getLayoutInflater()>
pub fn PreferenceHeaderFragmentCompat::layout_inflater(
  self : PreferenceHeaderFragmentCompat,
) -> @AndroidView.LayoutInflater {
  self.as_fragment().layout_inflater()
}

///|
/// Override `#onGetLayoutInflater(Bundle)` when you need to change the LayoutInflater or call `#getLayoutInflater()` when you want to retrieve the current LayoutInflater.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getLayoutInflater(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PreferenceHeaderFragmentCompat::get_layout_inflater(
  self : PreferenceHeaderFragmentCompat,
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
] PreferenceHeaderFragmentCompat::on_inflate_context_attribute_set_bundle(
  self : PreferenceHeaderFragmentCompat,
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
] PreferenceHeaderFragmentCompat::on_inflate(
  self : PreferenceHeaderFragmentCompat,
  activity : T0,
  attrs : T1,
  saved_instance_state : T2?,
) -> Unit {
  self.as_fragment().on_inflate(activity, attrs, saved_instance_state)
}

///|
/// Called when a fragment is attached as a child of this fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onAttachFragment(androidx.fragment.app.Fragment)>
pub fn[T : @AndroidxFragmentApp.IsFragment] PreferenceHeaderFragmentCompat::on_attach_fragment(
  self : PreferenceHeaderFragmentCompat,
  child_fragment : T,
) -> Unit {
  self.as_fragment().on_attach_fragment(child_fragment)
}

///|
/// Called when a fragment is first attached to its activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onAttach(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] PreferenceHeaderFragmentCompat::on_attach(
  self : PreferenceHeaderFragmentCompat,
  activity : T,
) -> Unit {
  self.as_fragment().on_attach(activity)
}

///|
/// Called when a fragment loads an animation.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onCreateAnimation(int,%20boolean,%20int)>
pub fn PreferenceHeaderFragmentCompat::on_create_animation(
  self : PreferenceHeaderFragmentCompat,
  transit : Int32,
  enter : Bool,
  next_anim : Int32,
) -> @AndroidViewAnimation.Animation? {
  self.as_fragment().on_create_animation(transit, enter, next_anim)
}

///|
/// Called when a fragment loads an animator.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onCreateAnimator(int,%20boolean,%20int)>
pub fn PreferenceHeaderFragmentCompat::on_create_animator(
  self : PreferenceHeaderFragmentCompat,
  transit : Int32,
  enter : Bool,
  next_anim : Int32,
) -> @AndroidAnimation.Animator? {
  self.as_fragment().on_create_animator(transit, enter, next_anim)
}

///|
/// Called to do initial creation of a fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onCreate(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PreferenceHeaderFragmentCompat::on_create(
  self : PreferenceHeaderFragmentCompat,
  saved_instance_state : T?,
) -> Unit {
  self.as_fragment().on_create(saved_instance_state)
}

///|
/// Get the root view for the fragment's layout (the one returned by `#onCreateView`), if provided.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getView()>
pub fn PreferenceHeaderFragmentCompat::view(
  self : PreferenceHeaderFragmentCompat,
) -> @AndroidView.View? {
  self.as_fragment().view()
}

///|
/// Get the root view for the fragment's layout (the one returned by `#onCreateView`).
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireView()>
pub fn PreferenceHeaderFragmentCompat::require_view(
  self : PreferenceHeaderFragmentCompat,
) -> @AndroidView.View {
  self.as_fragment().require_view()
}

///|
/// Called when the fragment's activity has been created and this fragment's view hierarchy instantiated.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onActivityCreated(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PreferenceHeaderFragmentCompat::on_activity_created(
  self : PreferenceHeaderFragmentCompat,
  saved_instance_state : T?,
) -> Unit {
  self.as_fragment().on_activity_created(saved_instance_state)
}

///|
/// Called when the Fragment is visible to the user.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onStart()>
pub fn PreferenceHeaderFragmentCompat::on_start(
  self : PreferenceHeaderFragmentCompat,
) -> Unit {
  self.as_fragment().on_start()
}

///|
/// Called when the fragment is visible to the user and actively running.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onResume()>
pub fn PreferenceHeaderFragmentCompat::on_resume(
  self : PreferenceHeaderFragmentCompat,
) -> Unit {
  self.as_fragment().on_resume()
}

///|
/// Called to ask the fragment to save its current dynamic state, so it can later be reconstructed in a new instance if its process is restarted.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onSaveInstanceState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PreferenceHeaderFragmentCompat::on_save_instance_state(
  self : PreferenceHeaderFragmentCompat,
  out_state : T,
) -> Unit {
  self.as_fragment().on_save_instance_state(out_state)
}

///|
/// Called when the Fragment's activity changes from fullscreen mode to multi-window mode and visa-versa.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onMultiWindowModeChanged(boolean)>
pub fn PreferenceHeaderFragmentCompat::on_multi_window_mode_changed(
  self : PreferenceHeaderFragmentCompat,
  is_in_multi_window_mode : Bool,
) -> Unit {
  self.as_fragment().on_multi_window_mode_changed(is_in_multi_window_mode)
}

///|
/// Called by the system when the activity changes to and from picture-in-picture mode.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onPictureInPictureModeChanged(boolean)>
pub fn PreferenceHeaderFragmentCompat::on_picture_in_picture_mode_changed(
  self : PreferenceHeaderFragmentCompat,
  is_in_picture_in_picture_mode : Bool,
) -> Unit {
  self
  .as_fragment()
  .on_picture_in_picture_mode_changed(is_in_picture_in_picture_mode)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] PreferenceHeaderFragmentCompat::on_configuration_changed(
  self : PreferenceHeaderFragmentCompat,
  new_config : T,
) -> Unit {
  self.as_fragment().on_configuration_changed(new_config)
}

///|
/// Callback for when the primary navigation state of this Fragment has changed.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onPrimaryNavigationFragmentChanged(boolean)>
pub fn PreferenceHeaderFragmentCompat::on_primary_navigation_fragment_changed(
  self : PreferenceHeaderFragmentCompat,
  is_primary_navigation_fragment : Bool,
) -> Unit {
  self
  .as_fragment()
  .on_primary_navigation_fragment_changed(is_primary_navigation_fragment)
}

///|
/// Called when the Fragment is no longer resumed.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onPause()>
pub fn PreferenceHeaderFragmentCompat::on_pause(
  self : PreferenceHeaderFragmentCompat,
) -> Unit {
  self.as_fragment().on_pause()
}

///|
/// Called when the Fragment is no longer started.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onStop()>
pub fn PreferenceHeaderFragmentCompat::on_stop(
  self : PreferenceHeaderFragmentCompat,
) -> Unit {
  self.as_fragment().on_stop()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onLowMemory()>
pub fn PreferenceHeaderFragmentCompat::on_low_memory(
  self : PreferenceHeaderFragmentCompat,
) -> Unit {
  self.as_fragment().on_low_memory()
}

///|
/// Called when the view previously created by `#onCreateView` has been detached from the fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onDestroyView()>
pub fn PreferenceHeaderFragmentCompat::on_destroy_view(
  self : PreferenceHeaderFragmentCompat,
) -> Unit {
  self.as_fragment().on_destroy_view()
}

///|
/// Called when the fragment is no longer in use.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onDestroy()>
pub fn PreferenceHeaderFragmentCompat::on_destroy(
  self : PreferenceHeaderFragmentCompat,
) -> Unit {
  self.as_fragment().on_destroy()
}

///|
/// Called when the fragment is no longer attached to its activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onDetach()>
pub fn PreferenceHeaderFragmentCompat::on_detach(
  self : PreferenceHeaderFragmentCompat,
) -> Unit {
  self.as_fragment().on_detach()
}

///|
/// Initialize the contents of the Fragment host's standard options menu.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onCreateOptionsMenu(android.view.Menu,%20android.view.MenuInflater)>
pub fn[T0 : @AndroidView.IsMenu, T1 : @AndroidView.IsMenuInflater] PreferenceHeaderFragmentCompat::on_create_options_menu(
  self : PreferenceHeaderFragmentCompat,
  menu : T0,
  inflater : T1,
) -> Unit {
  self.as_fragment().on_create_options_menu(menu, inflater)
}

///|
/// Prepare the Fragment host's standard options menu to be displayed.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onPrepareOptionsMenu(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] PreferenceHeaderFragmentCompat::on_prepare_options_menu(
  self : PreferenceHeaderFragmentCompat,
  menu : T,
) -> Unit {
  self.as_fragment().on_prepare_options_menu(menu)
}

///|
/// Called when this fragment's option menu items are no longer being included in the overall options menu.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onDestroyOptionsMenu()>
pub fn PreferenceHeaderFragmentCompat::on_destroy_options_menu(
  self : PreferenceHeaderFragmentCompat,
) -> Unit {
  self.as_fragment().on_destroy_options_menu()
}

///|
/// This hook is called whenever an item in your options menu is selected.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onOptionsItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] PreferenceHeaderFragmentCompat::on_options_item_selected(
  self : PreferenceHeaderFragmentCompat,
  item : T,
) -> Bool {
  self.as_fragment().on_options_item_selected(item)
}

///|
/// This hook is called whenever the options menu is being closed (either by the user canceling the menu with the back/menu button, or when an item is selected).
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onOptionsMenuClosed(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] PreferenceHeaderFragmentCompat::on_options_menu_closed(
  self : PreferenceHeaderFragmentCompat,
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
] PreferenceHeaderFragmentCompat::on_create_context_menu(
  self : PreferenceHeaderFragmentCompat,
  menu : T0,
  v : T1,
  menu_info : T2?,
) -> Unit {
  self.as_fragment().on_create_context_menu(menu, v, menu_info)
}

///|
/// Registers a context menu to be shown for the given view (multiple views can show the context menu).
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#registerForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] PreferenceHeaderFragmentCompat::register_for_context_menu(
  self : PreferenceHeaderFragmentCompat,
  view : T,
) -> Unit {
  self.as_fragment().register_for_context_menu(view)
}

///|
/// Prevents a context menu to be shown for the given view.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#unregisterForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] PreferenceHeaderFragmentCompat::unregister_for_context_menu(
  self : PreferenceHeaderFragmentCompat,
  view : T,
) -> Unit {
  self.as_fragment().unregister_for_context_menu(view)
}

///|
/// This hook is called whenever an item in a context menu is selected.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onContextItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] PreferenceHeaderFragmentCompat::on_context_item_selected(
  self : PreferenceHeaderFragmentCompat,
  item : T,
) -> Bool {
  self.as_fragment().on_context_item_selected(item)
}

///|
/// When custom transitions are used with Fragments, the enter transition callback is called when this Fragment is attached or detached when not popping the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setEnterSharedElementCallback(androidx.core.app.SharedElementCallback)>
pub fn[T : @AndroidxCoreApp.IsSharedElementCallback] PreferenceHeaderFragmentCompat::set_enter_shared_element_callback(
  self : PreferenceHeaderFragmentCompat,
  callback : T?,
) -> Unit {
  self.as_fragment().set_enter_shared_element_callback(callback)
}

///|
/// When custom transitions are used with Fragments, the exit transition callback is called when this Fragment is attached or detached when popping the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setExitSharedElementCallback(androidx.core.app.SharedElementCallback)>
pub fn[T : @AndroidxCoreApp.IsSharedElementCallback] PreferenceHeaderFragmentCompat::set_exit_shared_element_callback(
  self : PreferenceHeaderFragmentCompat,
  callback : T?,
) -> Unit {
  self.as_fragment().set_exit_shared_element_callback(callback)
}

///|
/// Sets the Transition that will be used to move Views into the initial scene.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setEnterTransition(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PreferenceHeaderFragmentCompat::set_enter_transition(
  self : PreferenceHeaderFragmentCompat,
  transition : T?,
) -> Unit {
  self.as_fragment().set_enter_transition(transition)
}

///|
/// Returns the Transition that will be used to move Views into the initial scene.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getEnterTransition()>
pub fn PreferenceHeaderFragmentCompat::enter_transition(
  self : PreferenceHeaderFragmentCompat,
) -> @JavaLang.Object? {
  self.as_fragment().enter_transition()
}

///|
/// Sets the Transition that will be used to move Views out of the scene when the Fragment is preparing to be removed, hidden, or detached because of popping the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setReturnTransition(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PreferenceHeaderFragmentCompat::set_return_transition(
  self : PreferenceHeaderFragmentCompat,
  transition : T?,
) -> Unit {
  self.as_fragment().set_return_transition(transition)
}

///|
/// Returns the Transition that will be used to move Views out of the scene when the Fragment is preparing to be removed, hidden, or detached because of popping the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getReturnTransition()>
pub fn PreferenceHeaderFragmentCompat::return_transition(
  self : PreferenceHeaderFragmentCompat,
) -> @JavaLang.Object? {
  self.as_fragment().return_transition()
}

///|
/// Sets the Transition that will be used to move Views out of the scene when the fragment is removed, hidden, or detached when not popping the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setExitTransition(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PreferenceHeaderFragmentCompat::set_exit_transition(
  self : PreferenceHeaderFragmentCompat,
  transition : T?,
) -> Unit {
  self.as_fragment().set_exit_transition(transition)
}

///|
/// Returns the Transition that will be used to move Views out of the scene when the fragment is removed, hidden, or detached when not popping the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getExitTransition()>
pub fn PreferenceHeaderFragmentCompat::exit_transition(
  self : PreferenceHeaderFragmentCompat,
) -> @JavaLang.Object? {
  self.as_fragment().exit_transition()
}

///|
/// Sets the Transition that will be used to move Views in to the scene when returning due to popping a back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setReenterTransition(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PreferenceHeaderFragmentCompat::set_reenter_transition(
  self : PreferenceHeaderFragmentCompat,
  transition : T?,
) -> Unit {
  self.as_fragment().set_reenter_transition(transition)
}

///|
/// Returns the Transition that will be used to move Views in to the scene when returning due to popping a back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getReenterTransition()>
pub fn PreferenceHeaderFragmentCompat::reenter_transition(
  self : PreferenceHeaderFragmentCompat,
) -> @JavaLang.Object? {
  self.as_fragment().reenter_transition()
}

///|
/// Sets the Transition that will be used for shared elements transferred into the content Scene.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setSharedElementEnterTransition(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PreferenceHeaderFragmentCompat::set_shared_element_enter_transition(
  self : PreferenceHeaderFragmentCompat,
  transition : T?,
) -> Unit {
  self.as_fragment().set_shared_element_enter_transition(transition)
}

///|
/// Returns the Transition that will be used for shared elements transferred into the content Scene.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getSharedElementEnterTransition()>
pub fn PreferenceHeaderFragmentCompat::shared_element_enter_transition(
  self : PreferenceHeaderFragmentCompat,
) -> @JavaLang.Object? {
  self.as_fragment().shared_element_enter_transition()
}

///|
/// Sets the Transition that will be used for shared elements transferred back during a pop of the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setSharedElementReturnTransition(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PreferenceHeaderFragmentCompat::set_shared_element_return_transition(
  self : PreferenceHeaderFragmentCompat,
  transition : T?,
) -> Unit {
  self.as_fragment().set_shared_element_return_transition(transition)
}

///|
/// Return the Transition that will be used for shared elements transferred back during a pop of the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getSharedElementReturnTransition()>
pub fn PreferenceHeaderFragmentCompat::shared_element_return_transition(
  self : PreferenceHeaderFragmentCompat,
) -> @JavaLang.Object? {
  self.as_fragment().shared_element_return_transition()
}

///|
/// Sets whether the the exit transition and enter transition overlap or not.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setAllowEnterTransitionOverlap(boolean)>
pub fn PreferenceHeaderFragmentCompat::set_allow_enter_transition_overlap(
  self : PreferenceHeaderFragmentCompat,
  allow : Bool,
) -> Unit {
  self.as_fragment().set_allow_enter_transition_overlap(allow)
}

///|
/// Returns whether the the exit transition and enter transition overlap or not.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getAllowEnterTransitionOverlap()>
pub fn PreferenceHeaderFragmentCompat::allow_enter_transition_overlap(
  self : PreferenceHeaderFragmentCompat,
) -> Bool {
  self.as_fragment().allow_enter_transition_overlap()
}

///|
/// Sets whether the the return transition and reenter transition overlap or not.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setAllowReturnTransitionOverlap(boolean)>
pub fn PreferenceHeaderFragmentCompat::set_allow_return_transition_overlap(
  self : PreferenceHeaderFragmentCompat,
  allow : Bool,
) -> Unit {
  self.as_fragment().set_allow_return_transition_overlap(allow)
}

///|
/// Returns whether the the return transition and reenter transition overlap or not.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getAllowReturnTransitionOverlap()>
pub fn PreferenceHeaderFragmentCompat::allow_return_transition_overlap(
  self : PreferenceHeaderFragmentCompat,
) -> Bool {
  self.as_fragment().allow_return_transition_overlap()
}

///|
/// Postpone the entering Fragment transition until `#startPostponedEnterTransition()` or `FragmentManager#executePendingTransactions()` has been called.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#postponeEnterTransition()>
pub fn PreferenceHeaderFragmentCompat::postpone_enter_transition(
  self : PreferenceHeaderFragmentCompat,
) -> Unit {
  self.as_fragment().postpone_enter_transition()
}

///|
/// Postpone the entering Fragment transition for a given amount of time and then call `#startPostponedEnterTransition()`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#postponeEnterTransition(long,%20java.util.concurrent.TimeUnit)>
pub fn[T : @JavaUtilConcurrent.IsTimeUnit] PreferenceHeaderFragmentCompat::postpone_enter_transition_long_time_unit(
  self : PreferenceHeaderFragmentCompat,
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
pub fn PreferenceHeaderFragmentCompat::start_postponed_enter_transition(
  self : PreferenceHeaderFragmentCompat,
) -> Unit {
  self.as_fragment().start_postponed_enter_transition()
}

///|
/// Print the Fragments's state into the given stream.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#dump(java.lang.String,%20java.io.FileDescriptor,%20java.io.PrintWriter,%20java.lang.String[])>
pub fn[T1 : @JavaIo.IsFileDescriptor, T2 : @JavaIo.IsPrintWriter] PreferenceHeaderFragmentCompat::dump(
  self : PreferenceHeaderFragmentCompat,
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
pub fn[I, O, T : @AndroidxActivityResult.IsActivityResultCallback] PreferenceHeaderFragmentCompat::register_for_activity_result(
  self : PreferenceHeaderFragmentCompat,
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
] PreferenceHeaderFragmentCompat::register_for_activity_result_activity_result_registry_activity_result_callback(
  self : PreferenceHeaderFragmentCompat,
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
pub fn PreferenceHeaderFragmentCompat::peek_available_context(
  self : PreferenceHeaderFragmentCompat,
) -> @AndroidContent.Context? {
  self.as_fragment().peek_available_context()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#addOnContextAvailableListener(androidx.activity.contextaware.OnContextAvailableListener)>
pub fn[T : @AndroidxActivityContextaware.IsOnContextAvailableListener] PreferenceHeaderFragmentCompat::add_on_context_available_listener(
  self : PreferenceHeaderFragmentCompat,
  listener : T,
) -> Unit {
  self.as_fragment().add_on_context_available_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#removeOnContextAvailableListener(androidx.activity.contextaware.OnContextAvailableListener)>
pub fn[T : @AndroidxActivityContextaware.IsOnContextAvailableListener] PreferenceHeaderFragmentCompat::remove_on_context_available_listener(
  self : PreferenceHeaderFragmentCompat,
  listener : T,
) -> Unit {
  self.as_fragment().remove_on_context_available_listener(listener)
}
