///|
/// A PreferenceFragmentCompat is the entry point to using the Preference library.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragmentCompat>
/// java: androidx.preference.PreferenceFragmentCompat
pub struct PreferenceFragmentCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PreferenceFragmentCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PreferenceFragmentCompat with fn from_jobject(
  obj,
) {
  PreferenceFragmentCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for PreferenceFragmentCompat with fn static_class_name() {
  Some(b"androidx/preference/PreferenceFragmentCompat")
}

///|
pub impl Eq for PreferenceFragmentCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PreferenceFragmentCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PreferenceFragmentCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PreferenceFragmentCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PreferenceFragmentCompat with Eq::{equal, not_equal}

///|
pub extend PreferenceFragmentCompat with Hash::{hash_combine, hash}

///|
pub extend PreferenceFragmentCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for PreferenceFragmentCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PreferenceFragmentCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PreferenceFragmentCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsPreferenceFragmentCompat {
  fn as_preference_fragment_compat(Self) -> PreferenceFragmentCompat
}

///|
pub impl IsPreferenceFragmentCompat for PreferenceFragmentCompat with fn as_preference_fragment_compat(
  self,
) {
  self
}

///|
pub extend PreferenceFragmentCompat with IsPreferenceFragmentCompat::{
  as_preference_fragment_compat,
}

///|
pub impl @AndroidContent.IsComponentCallbacks for PreferenceFragmentCompat with fn as_component_callbacks(
  self,
) {
  @AndroidContent.ComponentCallbacks::from_jobject(self.0)
}

///|
pub extend PreferenceFragmentCompat with @AndroidContent.IsComponentCallbacks::{
  as_component_callbacks,
}

///|
pub impl @AndroidView.IsView_OnCreateContextMenuListener for PreferenceFragmentCompat with fn as_view_on_create_context_menu_listener(
  self,
) {
  @AndroidView.View_OnCreateContextMenuListener::from_jobject(self.0)
}

///|
pub extend PreferenceFragmentCompat with @AndroidView.IsView_OnCreateContextMenuListener::{
  as_view_on_create_context_menu_listener,
}

///|
pub impl @AndroidxActivityContextaware.IsContextAware for PreferenceFragmentCompat with fn as_context_aware(
  self,
) {
  @AndroidxActivityContextaware.ContextAware::from_jobject(self.0)
}

///|
pub extend PreferenceFragmentCompat with @AndroidxActivityContextaware.IsContextAware::{
  as_context_aware,
}

///|
pub impl @AndroidxActivityResult.IsActivityResultCaller for PreferenceFragmentCompat with fn as_activity_result_caller(
  self,
) {
  @AndroidxActivityResult.ActivityResultCaller::from_jobject(self.0)
}

///|
pub extend PreferenceFragmentCompat with @AndroidxActivityResult.IsActivityResultCaller::{
  as_activity_result_caller,
}

///|
pub impl @AndroidxFragmentApp.IsFragment for PreferenceFragmentCompat with fn as_fragment(
  self,
) {
  @AndroidxFragmentApp.Fragment::from_jobject(self.0)
}

///|
pub extend PreferenceFragmentCompat with @AndroidxFragmentApp.IsFragment::{
  as_fragment,
}

///|
pub impl @AndroidxLifecycle.IsHasDefaultViewModelProviderFactory for PreferenceFragmentCompat with fn as_has_default_view_model_provider_factory(
  self,
) {
  @AndroidxLifecycle.HasDefaultViewModelProviderFactory::from_jobject(self.0)
}

///|
pub extend PreferenceFragmentCompat with @AndroidxLifecycle.IsHasDefaultViewModelProviderFactory::{
  as_has_default_view_model_provider_factory,
}

///|
pub impl @AndroidxLifecycle.IsLifecycleOwner for PreferenceFragmentCompat with fn as_lifecycle_owner(
  self,
) {
  @AndroidxLifecycle.LifecycleOwner::from_jobject(self.0)
}

///|
pub extend PreferenceFragmentCompat with @AndroidxLifecycle.IsLifecycleOwner::{
  as_lifecycle_owner,
}

///|
pub impl @AndroidxLifecycle.IsViewModelStoreOwner for PreferenceFragmentCompat with fn as_view_model_store_owner(
  self,
) {
  @AndroidxLifecycle.ViewModelStoreOwner::from_jobject(self.0)
}

///|
pub extend PreferenceFragmentCompat with @AndroidxLifecycle.IsViewModelStoreOwner::{
  as_view_model_store_owner,
}

///|
pub impl IsDialogPreference_TargetFragment for PreferenceFragmentCompat with fn as_dialog_preference_target_fragment(
  self,
) {
  DialogPreference_TargetFragment::from_jobject(self.0)
}

///|
pub extend PreferenceFragmentCompat with IsDialogPreference_TargetFragment::{
  as_dialog_preference_target_fragment,
}

///|
pub impl IsPreferenceManager_OnDisplayPreferenceDialogListener for PreferenceFragmentCompat with fn as_preference_manager_on_display_preference_dialog_listener(
  self,
) {
  PreferenceManager_OnDisplayPreferenceDialogListener::from_jobject(self.0)
}

///|
pub extend PreferenceFragmentCompat with IsPreferenceManager_OnDisplayPreferenceDialogListener::{
  as_preference_manager_on_display_preference_dialog_listener,
}

///|
pub impl IsPreferenceManager_OnNavigateToScreenListener for PreferenceFragmentCompat with fn as_preference_manager_on_navigate_to_screen_listener(
  self,
) {
  PreferenceManager_OnNavigateToScreenListener::from_jobject(self.0)
}

///|
pub extend PreferenceFragmentCompat with IsPreferenceManager_OnNavigateToScreenListener::{
  as_preference_manager_on_navigate_to_screen_listener,
}

///|
pub impl IsPreferenceManager_OnPreferenceTreeClickListener for PreferenceFragmentCompat with fn as_preference_manager_on_preference_tree_click_listener(
  self,
) {
  PreferenceManager_OnPreferenceTreeClickListener::from_jobject(self.0)
}

///|
pub extend PreferenceFragmentCompat with IsPreferenceManager_OnPreferenceTreeClickListener::{
  as_preference_manager_on_preference_tree_click_listener,
}

///|
pub impl @AndroidxSavedstate.IsSavedStateRegistryOwner for PreferenceFragmentCompat with fn as_saved_state_registry_owner(
  self,
) {
  @AndroidxSavedstate.SavedStateRegistryOwner::from_jobject(self.0)
}

///|
pub extend PreferenceFragmentCompat with @AndroidxSavedstate.IsSavedStateRegistryOwner::{
  as_saved_state_registry_owner,
}

///|
pub impl @JavaLang.IsObject for PreferenceFragmentCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PreferenceFragmentCompat with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragmentCompat#ARG_PREFERENCE_ROOT>
pub const PreferenceFragmentCompat_ARG_PREFERENCE_ROOT : String = "androidx.preference.PreferenceFragmentCompat.PREFERENCE_ROOT"

///|
let m_preference_fragment_compat__add_preferences_from_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragmentCompat", b"addPreferencesFromResource",
  b"(I)V", false,
)

///|
/// Inflates the given XML resource and adds the preference hierarchy to the current preference hierarchy.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragmentCompat#addPreferencesFromResource(int)>
pub fn PreferenceFragmentCompat::add_preferences_from_resource(
  self : PreferenceFragmentCompat,
  preferences_res_id : Int32,
) -> Unit {
  m_preference_fragment_compat__add_preferences_from_resource.invoke_void_i32(
    self.0,
    preferences_res_id,
  )
}

///|
let m_preference_fragment_compat__callback_fragment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragmentCompat", b"getCallbackFragment", b"()Landroidx/fragment/app/Fragment;",
  false,
)

///|
/// A wrapper for getParentFragment which is v17+.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragmentCompat#getCallbackFragment()>
pub fn PreferenceFragmentCompat::callback_fragment(
  self : PreferenceFragmentCompat,
) -> @AndroidxFragmentApp.Fragment? {
  let value = m_preference_fragment_compat__callback_fragment.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidxFragmentApp.Fragment::from_jobject(obj))
  }
}

///|
let m_preference_fragment_compat__find_preference : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragmentCompat", b"findPreference", b"(Ljava/lang/CharSequence;)Landroidx/preference/Preference;",
  false,
)

///|
/// signature: <T:Landroidx/preference/Preference;>(Ljava/lang/CharSequence;)TT;
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragmentCompat#findPreference(java.lang.CharSequence)>
pub fn[W : @JavaLang.ToCharSequence] PreferenceFragmentCompat::find_preference(
  self : PreferenceFragmentCompat,
  key : W,
) -> Preference? {
  let value = m_preference_fragment_compat__find_preference.invoke_obj_obj(
    self.0,
    key.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(Preference::from_jobject(obj))
  }
}

///|
let m_preference_fragment_compat__list_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragmentCompat", b"getListView", b"()Landroidx/recyclerview/widget/RecyclerView;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragmentCompat#getListView()>
pub fn PreferenceFragmentCompat::list_view(
  self : PreferenceFragmentCompat,
) -> @AndroidxRecyclerviewWidget.RecyclerView? {
  let value = m_preference_fragment_compat__list_view.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxRecyclerviewWidget.RecyclerView::from_jobject(obj))
  }
}

///|
let m_preference_fragment_compat__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragmentCompat", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragmentCompat#PreferenceFragmentCompat()>
pub fn PreferenceFragmentCompat::new() -> PreferenceFragmentCompat {
  let made = m_preference_fragment_compat__new.invoke_new_0()
  match made {
    Some(obj) => PreferenceFragmentCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PreferenceFragmentCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_preference_fragment_compat__on_bind_preferences : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragmentCompat", b"onBindPreferences", b"()V",
  false,
)

///|
/// Used by Settings.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragmentCompat#onBindPreferences()>
pub fn PreferenceFragmentCompat::on_bind_preferences(
  self : PreferenceFragmentCompat,
) -> Unit {
  m_preference_fragment_compat__on_bind_preferences.invoke_void_0(self.0)
}

///|
let m_preference_fragment_compat__on_create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragmentCompat", b"onCreate", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragmentCompat#onCreate(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PreferenceFragmentCompat::on_create(
  self : PreferenceFragmentCompat,
  saved_instance_state : T?,
) -> Unit {
  let held0 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_preference_fragment_compat__on_create.invoke_void_obj(self.0, held0)
}

///|
let m_preference_fragment_compat__on_create_adapter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragmentCompat", b"onCreateAdapter", b"(Landroidx/preference/PreferenceScreen;)Landroidx/recyclerview/widget/RecyclerView$Adapter;",
  false,
)

///|
/// Creates the root adapter.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragmentCompat#onCreateAdapter(androidx.preference.PreferenceScreen)>
pub fn[T : IsPreferenceScreen] PreferenceFragmentCompat::on_create_adapter(
  self : PreferenceFragmentCompat,
  preference_screen : T,
) -> @AndroidxRecyclerviewWidget.RecyclerView_Adapter[@JniRuntime.JObject] {
  let value = m_preference_fragment_compat__on_create_adapter.invoke_obj_obj(
    self.0,
    preference_screen.as_preference_screen().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxRecyclerviewWidget.RecyclerView_Adapter::from_jobject(obj)
  }
}

///|
let m_preference_fragment_compat__on_create_layout_manager : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragmentCompat", b"onCreateLayoutManager", b"()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;",
  false,
)

///|
/// Called from `#onCreateRecyclerView` to create the `RecyclerView.LayoutManager` for the created `RecyclerView`.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragmentCompat#onCreateLayoutManager()>
pub fn PreferenceFragmentCompat::on_create_layout_manager(
  self : PreferenceFragmentCompat,
) -> @AndroidxRecyclerviewWidget.RecyclerView_LayoutManager {
  let value = m_preference_fragment_compat__on_create_layout_manager.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxRecyclerviewWidget.RecyclerView_LayoutManager::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxRecyclerviewWidget.RecyclerView_LayoutManager::from_jobject(obj)
  }
}

///|
let m_preference_fragment_compat__on_create_preferences : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragmentCompat", b"onCreatePreferences", b"(Landroid/os/Bundle;Ljava/lang/String;)V",
  false,
)

///|
/// Called during `#onCreate(Bundle)` to supply the preferences for this fragment.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragmentCompat#onCreatePreferences(android.os.Bundle,%20java.lang.String)>
pub fn[T : @AndroidOs.IsBundle] PreferenceFragmentCompat::on_create_preferences(
  self : PreferenceFragmentCompat,
  saved_instance_state : T?,
  root_key : String?,
) -> Unit {
  let args = m_preference_fragment_compat__on_create_preferences.borrow_args(2)
  let held0 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_string_opt(1, root_key)
  m_preference_fragment_compat__on_create_preferences.invoke_void(self.0, args)
  args.drop_locals()
  m_preference_fragment_compat__on_create_preferences.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_preference_fragment_compat__on_create_recycler_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragmentCompat", b"onCreateRecyclerView", b"(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroidx/recyclerview/widget/RecyclerView;",
  false,
)

///|
/// Creates the `RecyclerView` used to display the preferences.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragmentCompat#onCreateRecyclerView(android.view.LayoutInflater,%20android.view.ViewGroup,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidView.IsLayoutInflater,
  T1 : @AndroidView.IsViewGroup,
  T2 : @AndroidOs.IsBundle,
] PreferenceFragmentCompat::on_create_recycler_view(
  self : PreferenceFragmentCompat,
  inflater : T0,
  parent : T1,
  saved_instance_state : T2?,
) -> @AndroidxRecyclerviewWidget.RecyclerView {
  let args = m_preference_fragment_compat__on_create_recycler_view.borrow_args(
    3,
  )
  let held0 = inflater.as_layout_inflater().as_jobject()
  args.set_obj(0, held0)
  let held1 = parent.as_view_group().as_jobject()
  args.set_obj(1, held1)
  let held2 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_preference_fragment_compat__on_create_recycler_view.invoke_obj(
    self.0,
    args,
  )
  m_preference_fragment_compat__on_create_recycler_view.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxRecyclerviewWidget.RecyclerView::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidxRecyclerviewWidget.RecyclerView::from_jobject(obj)
  }
}

///|
let m_preference_fragment_compat__on_create_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragmentCompat", b"onCreateView", b"(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragmentCompat#onCreateView(android.view.LayoutInflater,%20android.view.ViewGroup,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidView.IsLayoutInflater,
  T1 : @AndroidView.IsViewGroup,
  T2 : @AndroidOs.IsBundle,
] PreferenceFragmentCompat::on_create_view(
  self : PreferenceFragmentCompat,
  inflater : T0,
  container : T1?,
  saved_instance_state : T2?,
) -> @AndroidView.View {
  let args = m_preference_fragment_compat__on_create_view.borrow_args(3)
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
  let value = m_preference_fragment_compat__on_create_view.invoke_obj(
    self.0,
    args,
  )
  m_preference_fragment_compat__on_create_view.release_args()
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
let m_preference_fragment_compat__on_destroy_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragmentCompat", b"onDestroyView", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragmentCompat#onDestroyView()>
pub fn PreferenceFragmentCompat::on_destroy_view(
  self : PreferenceFragmentCompat,
) -> Unit {
  m_preference_fragment_compat__on_destroy_view.invoke_void_0(self.0)
}

///|
let m_preference_fragment_compat__on_display_preference_dialog : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragmentCompat", b"onDisplayPreferenceDialog",
  b"(Landroidx/preference/Preference;)V", false,
)

///|
/// Called when a preference in the tree requests to display a dialog.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragmentCompat#onDisplayPreferenceDialog(androidx.preference.Preference)>
pub fn[T : IsPreference] PreferenceFragmentCompat::on_display_preference_dialog(
  self : PreferenceFragmentCompat,
  preference : T,
) -> Unit {
  m_preference_fragment_compat__on_display_preference_dialog.invoke_void_obj(
    self.0,
    preference.as_preference().as_jobject(),
  )
}

///|
let m_preference_fragment_compat__on_navigate_to_screen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragmentCompat", b"onNavigateToScreen", b"(Landroidx/preference/PreferenceScreen;)V",
  false,
)

///|
/// Called by `PreferenceScreen#onClick()` in order to navigate to a new screen of preferences.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragmentCompat#onNavigateToScreen(androidx.preference.PreferenceScreen)>
pub fn[T : IsPreferenceScreen] PreferenceFragmentCompat::on_navigate_to_screen(
  self : PreferenceFragmentCompat,
  preference_screen : T,
) -> Unit {
  m_preference_fragment_compat__on_navigate_to_screen.invoke_void_obj(
    self.0,
    preference_screen.as_preference_screen().as_jobject(),
  )
}

///|
let m_preference_fragment_compat__on_preference_tree_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragmentCompat", b"onPreferenceTreeClick", b"(Landroidx/preference/Preference;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragmentCompat#onPreferenceTreeClick(androidx.preference.Preference)>
pub fn[T : IsPreference] PreferenceFragmentCompat::on_preference_tree_click(
  self : PreferenceFragmentCompat,
  preference : T,
) -> Bool {
  let value = m_preference_fragment_compat__on_preference_tree_click.invoke_bool_obj(
    self.0,
    preference.as_preference().as_jobject(),
  )
  value
}

///|
let m_preference_fragment_compat__on_save_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragmentCompat", b"onSaveInstanceState", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragmentCompat#onSaveInstanceState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PreferenceFragmentCompat::on_save_instance_state(
  self : PreferenceFragmentCompat,
  out_state : T,
) -> Unit {
  m_preference_fragment_compat__on_save_instance_state.invoke_void_obj(
    self.0,
    out_state.as_bundle().as_jobject(),
  )
}

///|
let m_preference_fragment_compat__on_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragmentCompat", b"onStart", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragmentCompat#onStart()>
pub fn PreferenceFragmentCompat::on_start(
  self : PreferenceFragmentCompat,
) -> Unit {
  m_preference_fragment_compat__on_start.invoke_void_0(self.0)
}

///|
let m_preference_fragment_compat__on_stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragmentCompat", b"onStop", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragmentCompat#onStop()>
pub fn PreferenceFragmentCompat::on_stop(
  self : PreferenceFragmentCompat,
) -> Unit {
  m_preference_fragment_compat__on_stop.invoke_void_0(self.0)
}

///|
let m_preference_fragment_compat__on_unbind_preferences : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragmentCompat", b"onUnbindPreferences", b"()V",
  false,
)

///|
/// Used by Settings.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragmentCompat#onUnbindPreferences()>
pub fn PreferenceFragmentCompat::on_unbind_preferences(
  self : PreferenceFragmentCompat,
) -> Unit {
  m_preference_fragment_compat__on_unbind_preferences.invoke_void_0(self.0)
}

///|
let m_preference_fragment_compat__on_view_created : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragmentCompat", b"onViewCreated", b"(Landroid/view/View;Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragmentCompat#onViewCreated(android.view.View,%20android.os.Bundle)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidOs.IsBundle] PreferenceFragmentCompat::on_view_created(
  self : PreferenceFragmentCompat,
  view : T0,
  saved_instance_state : T1?,
) -> Unit {
  let held1 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_preference_fragment_compat__on_view_created.invoke_void_obj_obj(
    self.0,
    view.as_view().as_jobject(),
    held1,
  )
}

///|
let m_preference_fragment_compat__preference_manager : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragmentCompat", b"getPreferenceManager", b"()Landroidx/preference/PreferenceManager;",
  false,
)

///|
/// Returns the `PreferenceManager` used by this fragment.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragmentCompat#getPreferenceManager()>
pub fn PreferenceFragmentCompat::preference_manager(
  self : PreferenceFragmentCompat,
) -> PreferenceManager? {
  let value = m_preference_fragment_compat__preference_manager.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(PreferenceManager::from_jobject(obj))
  }
}

///|
let m_preference_fragment_compat__preference_screen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragmentCompat", b"getPreferenceScreen", b"()Landroidx/preference/PreferenceScreen;",
  false,
)

///|
/// Gets the root of the preference hierarchy that this fragment is showing.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragmentCompat#getPreferenceScreen()>
pub fn PreferenceFragmentCompat::preference_screen(
  self : PreferenceFragmentCompat,
) -> PreferenceScreen? {
  let value = m_preference_fragment_compat__preference_screen.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(PreferenceScreen::from_jobject(obj))
  }
}

///|
let m_preference_fragment_compat__scroll_to_preference : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragmentCompat", b"scrollToPreference", b"(Landroidx/preference/Preference;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragmentCompat#scrollToPreference(androidx.preference.Preference)>
pub fn[T : IsPreference] PreferenceFragmentCompat::scroll_to_preference(
  self : PreferenceFragmentCompat,
  preference : T,
) -> Unit {
  m_preference_fragment_compat__scroll_to_preference.invoke_void_obj(
    self.0,
    preference.as_preference().as_jobject(),
  )
}

///|
let m_preference_fragment_compat__scroll_to_preference_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragmentCompat", b"scrollToPreference", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragmentCompat#scrollToPreference(java.lang.String)>
pub fn PreferenceFragmentCompat::scroll_to_preference_string(
  self : PreferenceFragmentCompat,
  key : String,
) -> Unit {
  let args = m_preference_fragment_compat__scroll_to_preference_string.borrow_args(
    1,
  )
  args.set_string(0, key)
  m_preference_fragment_compat__scroll_to_preference_string.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_preference_fragment_compat__scroll_to_preference_string.release_args()
}

///|
let m_preference_fragment_compat__set_divider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragmentCompat", b"setDivider", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Sets the `Drawable` that will be drawn between each item in the list.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragmentCompat#setDivider(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] PreferenceFragmentCompat::set_divider(
  self : PreferenceFragmentCompat,
  divider : T?,
) -> Unit {
  let held0 = match divider {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  m_preference_fragment_compat__set_divider.invoke_void_obj(self.0, held0)
}

///|
let m_preference_fragment_compat__set_divider_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragmentCompat", b"setDividerHeight", b"(I)V",
  false,
)

///|
/// Sets the height of the divider that will be drawn between each item in the list.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragmentCompat#setDividerHeight(int)>
pub fn PreferenceFragmentCompat::set_divider_height(
  self : PreferenceFragmentCompat,
  height : Int32,
) -> Unit {
  m_preference_fragment_compat__set_divider_height.invoke_void_i32(
    self.0,
    height,
  )
}

///|
let m_preference_fragment_compat__set_preference_screen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragmentCompat", b"setPreferenceScreen", b"(Landroidx/preference/PreferenceScreen;)V",
  false,
)

///|
/// Sets the root of the preference hierarchy that this fragment is showing.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragmentCompat#setPreferenceScreen(androidx.preference.PreferenceScreen)>
pub fn[T : IsPreferenceScreen] PreferenceFragmentCompat::set_preference_screen(
  self : PreferenceFragmentCompat,
  preference_screen : T,
) -> Unit {
  m_preference_fragment_compat__set_preference_screen.invoke_void_obj(
    self.0,
    preference_screen.as_preference_screen().as_jobject(),
  )
}

///|
let m_preference_fragment_compat__set_preferences_from_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragmentCompat", b"setPreferencesFromResource",
  b"(ILjava/lang/String;)V", false,
)

///|
/// Inflates the given XML resource and replaces the current preference hierarchy (if any) with the preference hierarchy rooted at `key`.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragmentCompat#setPreferencesFromResource(int,%20java.lang.String)>
pub fn PreferenceFragmentCompat::set_preferences_from_resource(
  self : PreferenceFragmentCompat,
  preferences_res_id : Int32,
  key : String?,
) -> Unit {
  let args = m_preference_fragment_compat__set_preferences_from_resource.borrow_args(
    2,
  )
  args.set_i32(0, preferences_res_id)
  args.set_string_opt(1, key)
  m_preference_fragment_compat__set_preferences_from_resource.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_preference_fragment_compat__set_preferences_from_resource.release_args()
}

///|
pub fn[T : @JniRuntime.JavaObject] PreferenceFragmentCompat::cast(
  obj : T,
) -> PreferenceFragmentCompat? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Overriding this method is no longer supported and this method will be made final in a future version of Fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getLifecycle()>
pub fn PreferenceFragmentCompat::lifecycle(
  self : PreferenceFragmentCompat,
) -> @AndroidxLifecycle.Lifecycle {
  self.as_fragment().lifecycle()
}

///|
/// Get a `LifecycleOwner` that represents the `#getView() Fragment's View` lifecycle.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getViewLifecycleOwner()>
pub fn PreferenceFragmentCompat::view_lifecycle_owner(
  self : PreferenceFragmentCompat,
) -> @AndroidxLifecycle.LifecycleOwner {
  self.as_fragment().view_lifecycle_owner()
}

///|
/// Retrieve a `LiveData` which allows you to observe the `#getViewLifecycleOwner() lifecycle of the Fragment's View`.
/// signature: ()Landroidx/lifecycle/LiveData<Landroidx/lifecycle/LifecycleOwner;>;
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getViewLifecycleOwnerLiveData()>
pub fn PreferenceFragmentCompat::view_lifecycle_owner_live_data(
  self : PreferenceFragmentCompat,
) -> @AndroidxLifecycle.LiveData[@AndroidxLifecycle.LifecycleOwner] {
  self.as_fragment().view_lifecycle_owner_live_data()
}

///|
/// Returns the `ViewModelStore` associated with this Fragment
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getViewModelStore()>
pub fn PreferenceFragmentCompat::view_model_store(
  self : PreferenceFragmentCompat,
) -> @AndroidxLifecycle.ViewModelStore {
  self.as_fragment().view_model_store()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getDefaultViewModelProviderFactory()>
pub fn PreferenceFragmentCompat::default_view_model_provider_factory(
  self : PreferenceFragmentCompat,
) -> @AndroidxLifecycle.ViewModelProvider_Factory {
  self.as_fragment().default_view_model_provider_factory()
}

///|
/// The `#getArguments() Fragment's arguments` when this is first called will be used as the defaults to any `androidx.lifecycle.SavedStateHandle` passed to a view model created using this
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getDefaultViewModelCreationExtras()>
pub fn PreferenceFragmentCompat::default_view_model_creation_extras(
  self : PreferenceFragmentCompat,
) -> @AndroidxLifecycleViewmodel.CreationExtras {
  self.as_fragment().default_view_model_creation_extras()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getSavedStateRegistry()>
pub fn PreferenceFragmentCompat::saved_state_registry(
  self : PreferenceFragmentCompat,
) -> @AndroidxSavedstate.SavedStateRegistry {
  self.as_fragment().saved_state_registry()
}

///|
/// Subclasses can not override equals().
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PreferenceFragmentCompat::equals(
  self : PreferenceFragmentCompat,
  o : T?,
) -> Bool {
  self.as_fragment().equals(o)
}

///|
/// Subclasses can not override hashCode().
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#hashCode()>
pub fn PreferenceFragmentCompat::hash_code(
  self : PreferenceFragmentCompat,
) -> Int32 {
  self.as_fragment().hash_code()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#toString()>
pub fn PreferenceFragmentCompat::to_string_(
  self : PreferenceFragmentCompat,
) -> String {
  self.as_fragment().to_string_()
}

///|
/// Return the identifier this fragment is known by.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getId()>
pub fn PreferenceFragmentCompat::id(self : PreferenceFragmentCompat) -> Int32 {
  self.as_fragment().id()
}

///|
/// Get the tag name of the fragment, if specified.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getTag()>
pub fn PreferenceFragmentCompat::tag(
  self : PreferenceFragmentCompat,
) -> String? {
  self.as_fragment().tag()
}

///|
/// Supply the construction arguments for this fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setArguments(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PreferenceFragmentCompat::set_arguments(
  self : PreferenceFragmentCompat,
  args_ : T?,
) -> Unit {
  self.as_fragment().set_arguments(args_)
}

///|
/// Return the arguments supplied when the fragment was instantiated, if any.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getArguments()>
pub fn PreferenceFragmentCompat::arguments(
  self : PreferenceFragmentCompat,
) -> @AndroidOs.Bundle? {
  self.as_fragment().arguments()
}

///|
/// Return the arguments supplied when the fragment was instantiated.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireArguments()>
pub fn PreferenceFragmentCompat::require_arguments(
  self : PreferenceFragmentCompat,
) -> @AndroidOs.Bundle {
  self.as_fragment().require_arguments()
}

///|
/// Returns true if this fragment is added and its state has already been saved by its host.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isStateSaved()>
pub fn PreferenceFragmentCompat::is_state_saved(
  self : PreferenceFragmentCompat,
) -> Bool {
  self.as_fragment().is_state_saved()
}

///|
/// Set the initial saved state that this Fragment should restore itself from when first being constructed, as returned by `FragmentManager#saveFragmentInstanceState(Fragment)` FragmentManager.saveFragmentInstanceState}.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setInitialSavedState(androidx.fragment.app.Fragment.SavedState)>
pub fn[T : @AndroidxFragmentApp.IsFragment_SavedState] PreferenceFragmentCompat::set_initial_saved_state(
  self : PreferenceFragmentCompat,
  state : T,
) -> Unit {
  self.as_fragment().set_initial_saved_state(state)
}

///|
/// Optional target for this fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setTargetFragment(androidx.fragment.app.Fragment,%20int)>
pub fn[T : @AndroidxFragmentApp.IsFragment] PreferenceFragmentCompat::set_target_fragment(
  self : PreferenceFragmentCompat,
  fragment : T?,
  request_code : Int32,
) -> Unit {
  self.as_fragment().set_target_fragment(fragment, request_code)
}

///|
/// Return the target fragment set by `#setTargetFragment`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getTargetFragment()>
pub fn PreferenceFragmentCompat::target_fragment(
  self : PreferenceFragmentCompat,
) -> @AndroidxFragmentApp.Fragment? {
  self.as_fragment().target_fragment()
}

///|
/// Return the target request code set by `#setTargetFragment`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getTargetRequestCode()>
pub fn PreferenceFragmentCompat::target_request_code(
  self : PreferenceFragmentCompat,
) -> Int32 {
  self.as_fragment().target_request_code()
}

///|
/// Return the `Context` this fragment is currently associated with.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getContext()>
pub fn PreferenceFragmentCompat::context(
  self : PreferenceFragmentCompat,
) -> @AndroidContent.Context? {
  self.as_fragment().context()
}

///|
/// Return the `Context` this fragment is currently associated with.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireContext()>
pub fn PreferenceFragmentCompat::require_context(
  self : PreferenceFragmentCompat,
) -> @AndroidContent.Context {
  self.as_fragment().require_context()
}

///|
/// Return the `FragmentActivity` this fragment is currently associated with.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getActivity()>
pub fn PreferenceFragmentCompat::activity(
  self : PreferenceFragmentCompat,
) -> @AndroidxFragmentApp.FragmentActivity? {
  self.as_fragment().activity()
}

///|
/// Return the `FragmentActivity` this fragment is currently associated with.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireActivity()>
pub fn PreferenceFragmentCompat::require_activity(
  self : PreferenceFragmentCompat,
) -> @AndroidxFragmentApp.FragmentActivity {
  self.as_fragment().require_activity()
}

///|
/// Return the host object of this fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getHost()>
pub fn PreferenceFragmentCompat::host(
  self : PreferenceFragmentCompat,
) -> @JavaLang.Object? {
  self.as_fragment().host()
}

///|
/// Return the host object of this fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireHost()>
pub fn PreferenceFragmentCompat::require_host(
  self : PreferenceFragmentCompat,
) -> @JavaLang.Object {
  self.as_fragment().require_host()
}

///|
/// Return requireActivity().getResources().
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getResources()>
pub fn PreferenceFragmentCompat::resources(
  self : PreferenceFragmentCompat,
) -> @AndroidContentRes.Resources {
  self.as_fragment().resources()
}

///|
/// Return a localized, styled CharSequence from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getText(int)>
pub fn PreferenceFragmentCompat::get_text(
  self : PreferenceFragmentCompat,
  res_id : Int32,
) -> @JavaLang.CharSequence {
  self.as_fragment().get_text(res_id)
}

///|
/// Return a localized string from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getString(int)>
pub fn PreferenceFragmentCompat::get_string(
  self : PreferenceFragmentCompat,
  res_id : Int32,
) -> String {
  self.as_fragment().get_string(res_id)
}

///|
/// Return a localized formatted string from the application's package's default string table, substituting the format arguments as defined in `java.util.Formatter` and `java.lang.String#format`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getString(int,%20java.lang.Object[])>
pub fn PreferenceFragmentCompat::get_string_array_object(
  self : PreferenceFragmentCompat,
  res_id : Int32,
  format_args : @JniRuntime.JObjectArray[@JavaLang.Object]?,
) -> String {
  self.as_fragment().get_string_array_object(res_id, format_args)
}

///|
/// Return the FragmentManager for interacting with fragments associated with this fragment's activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getFragmentManager()>
pub fn PreferenceFragmentCompat::fragment_manager(
  self : PreferenceFragmentCompat,
) -> @AndroidxFragmentApp.FragmentManager? {
  self.as_fragment().fragment_manager()
}

///|
/// Return the FragmentManager for interacting with fragments associated with this fragment's activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getParentFragmentManager()>
pub fn PreferenceFragmentCompat::parent_fragment_manager(
  self : PreferenceFragmentCompat,
) -> @AndroidxFragmentApp.FragmentManager {
  self.as_fragment().parent_fragment_manager()
}

///|
/// Return the FragmentManager for interacting with fragments associated with this fragment's activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireFragmentManager()>
pub fn PreferenceFragmentCompat::require_fragment_manager(
  self : PreferenceFragmentCompat,
) -> @AndroidxFragmentApp.FragmentManager {
  self.as_fragment().require_fragment_manager()
}

///|
/// Return a private FragmentManager for placing and managing Fragments inside of this Fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getChildFragmentManager()>
pub fn PreferenceFragmentCompat::child_fragment_manager(
  self : PreferenceFragmentCompat,
) -> @AndroidxFragmentApp.FragmentManager {
  self.as_fragment().child_fragment_manager()
}

///|
/// Returns the parent Fragment containing this Fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getParentFragment()>
pub fn PreferenceFragmentCompat::parent_fragment(
  self : PreferenceFragmentCompat,
) -> @AndroidxFragmentApp.Fragment? {
  self.as_fragment().parent_fragment()
}

///|
/// Returns the parent Fragment containing this Fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireParentFragment()>
pub fn PreferenceFragmentCompat::require_parent_fragment(
  self : PreferenceFragmentCompat,
) -> @AndroidxFragmentApp.Fragment {
  self.as_fragment().require_parent_fragment()
}

///|
/// Return true if the fragment is currently added to its activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isAdded()>
pub fn PreferenceFragmentCompat::is_added(
  self : PreferenceFragmentCompat,
) -> Bool {
  self.as_fragment().is_added()
}

///|
/// Return true if the fragment has been explicitly detached from the UI.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isDetached()>
pub fn PreferenceFragmentCompat::is_detached(
  self : PreferenceFragmentCompat,
) -> Bool {
  self.as_fragment().is_detached()
}

///|
/// Return true if this fragment is currently being removed from its activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isRemoving()>
pub fn PreferenceFragmentCompat::is_removing(
  self : PreferenceFragmentCompat,
) -> Bool {
  self.as_fragment().is_removing()
}

///|
/// Return true if the layout is included as part of an activity view hierarchy via the &lt;fragment&gt; tag.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isInLayout()>
pub fn PreferenceFragmentCompat::is_in_layout(
  self : PreferenceFragmentCompat,
) -> Bool {
  self.as_fragment().is_in_layout()
}

///|
/// Return true if the fragment is in the resumed state.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isResumed()>
pub fn PreferenceFragmentCompat::is_resumed(
  self : PreferenceFragmentCompat,
) -> Bool {
  self.as_fragment().is_resumed()
}

///|
/// Return true if the fragment is currently visible to the user.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isVisible()>
pub fn PreferenceFragmentCompat::is_visible(
  self : PreferenceFragmentCompat,
) -> Bool {
  self.as_fragment().is_visible()
}

///|
/// Return true if the fragment has been hidden.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isHidden()>
pub fn PreferenceFragmentCompat::is_hidden(
  self : PreferenceFragmentCompat,
) -> Bool {
  self.as_fragment().is_hidden()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#hasOptionsMenu()>
pub fn PreferenceFragmentCompat::has_options_menu(
  self : PreferenceFragmentCompat,
) -> Bool {
  self.as_fragment().has_options_menu()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isMenuVisible()>
pub fn PreferenceFragmentCompat::is_menu_visible(
  self : PreferenceFragmentCompat,
) -> Bool {
  self.as_fragment().is_menu_visible()
}

///|
/// Called when the hidden state (as returned by `#isHidden()` of the fragment or another fragment in its hierarchy has changed.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onHiddenChanged(boolean)>
pub fn PreferenceFragmentCompat::on_hidden_changed(
  self : PreferenceFragmentCompat,
  hidden : Bool,
) -> Unit {
  self.as_fragment().on_hidden_changed(hidden)
}

///|
/// Control whether a fragment instance is retained across Activity re-creation (such as from a configuration change).
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setRetainInstance(boolean)>
pub fn PreferenceFragmentCompat::set_retain_instance(
  self : PreferenceFragmentCompat,
  retain : Bool,
) -> Unit {
  self.as_fragment().set_retain_instance(retain)
}

///|
/// Returns true if this fragment instance's state will be retained across configuration changes, and false if it will not.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getRetainInstance()>
pub fn PreferenceFragmentCompat::retain_instance(
  self : PreferenceFragmentCompat,
) -> Bool {
  self.as_fragment().retain_instance()
}

///|
/// Report that this fragment would like to participate in populating the options menu by receiving a call to `#onCreateOptionsMenu` and related methods.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setHasOptionsMenu(boolean)>
pub fn PreferenceFragmentCompat::set_has_options_menu(
  self : PreferenceFragmentCompat,
  has_menu : Bool,
) -> Unit {
  self.as_fragment().set_has_options_menu(has_menu)
}

///|
/// Set a hint for whether this fragment's menu should be visible.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setMenuVisibility(boolean)>
pub fn PreferenceFragmentCompat::set_menu_visibility(
  self : PreferenceFragmentCompat,
  menu_visible : Bool,
) -> Unit {
  self.as_fragment().set_menu_visibility(menu_visible)
}

///|
/// Set a hint to the system about whether this fragment's UI is currently visible to the user.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setUserVisibleHint(boolean)>
pub fn PreferenceFragmentCompat::set_user_visible_hint(
  self : PreferenceFragmentCompat,
  is_visible_to_user : Bool,
) -> Unit {
  self.as_fragment().set_user_visible_hint(is_visible_to_user)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getUserVisibleHint()>
pub fn PreferenceFragmentCompat::user_visible_hint(
  self : PreferenceFragmentCompat,
) -> Bool {
  self.as_fragment().user_visible_hint()
}

///|
/// Return the LoaderManager for this fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getLoaderManager()>
pub fn PreferenceFragmentCompat::loader_manager(
  self : PreferenceFragmentCompat,
) -> @AndroidxLoaderApp.LoaderManager {
  self.as_fragment().loader_manager()
}

///|
/// Call `Activity#startActivity(Intent)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#startActivity(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] PreferenceFragmentCompat::start_activity(
  self : PreferenceFragmentCompat,
  intent : T,
) -> Unit {
  self.as_fragment().start_activity(intent)
}

///|
/// Call `Activity#startActivity(Intent, Bundle)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#startActivity(android.content.Intent,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsBundle] PreferenceFragmentCompat::start_activity_bundle(
  self : PreferenceFragmentCompat,
  intent : T0,
  options : T1?,
) -> Unit {
  self.as_fragment().start_activity_bundle(intent, options)
}

///|
/// Call `Activity#startActivityForResult(Intent, int)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#startActivityForResult(android.content.Intent,%20int)>
pub fn[T : @AndroidContent.IsIntent] PreferenceFragmentCompat::start_activity_for_result(
  self : PreferenceFragmentCompat,
  intent : T,
  request_code : Int32,
) -> Unit {
  self.as_fragment().start_activity_for_result(intent, request_code)
}

///|
/// Call `Activity#startActivityForResult(Intent, int, Bundle)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#startActivityForResult(android.content.Intent,%20int,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @AndroidOs.IsBundle] PreferenceFragmentCompat::start_activity_for_result_bundle(
  self : PreferenceFragmentCompat,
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
] PreferenceFragmentCompat::start_intent_sender_for_result(
  self : PreferenceFragmentCompat,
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
pub fn[T : @AndroidContent.IsIntent] PreferenceFragmentCompat::on_activity_result(
  self : PreferenceFragmentCompat,
  request_code : Int32,
  result_code : Int32,
  data : T?,
) -> Unit {
  self.as_fragment().on_activity_result(request_code, result_code, data)
}

///|
/// Requests permissions to be granted to this application.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requestPermissions(java.lang.String[],%20int)>
pub fn PreferenceFragmentCompat::request_permissions(
  self : PreferenceFragmentCompat,
  permissions : @JniRuntime.JObjectArray[@JavaLang.JString],
  request_code : Int32,
) -> Unit {
  self.as_fragment().request_permissions(permissions, request_code)
}

///|
/// Callback for the result from requesting permissions.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onRequestPermissionsResult(int,%20java.lang.String[],%20int[])>
pub fn PreferenceFragmentCompat::on_request_permissions_result(
  self : PreferenceFragmentCompat,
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
pub fn PreferenceFragmentCompat::should_show_request_permission_rationale(
  self : PreferenceFragmentCompat,
  permission : String,
) -> Bool {
  self.as_fragment().should_show_request_permission_rationale(permission)
}

///|
/// Returns the LayoutInflater used to inflate Views of this Fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onGetLayoutInflater(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PreferenceFragmentCompat::on_get_layout_inflater(
  self : PreferenceFragmentCompat,
  saved_instance_state : T?,
) -> @AndroidView.LayoutInflater {
  self.as_fragment().on_get_layout_inflater(saved_instance_state)
}

///|
/// Returns the cached LayoutInflater used to inflate Views of this Fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getLayoutInflater()>
pub fn PreferenceFragmentCompat::layout_inflater(
  self : PreferenceFragmentCompat,
) -> @AndroidView.LayoutInflater {
  self.as_fragment().layout_inflater()
}

///|
/// Override `#onGetLayoutInflater(Bundle)` when you need to change the LayoutInflater or call `#getLayoutInflater()` when you want to retrieve the current LayoutInflater.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getLayoutInflater(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PreferenceFragmentCompat::get_layout_inflater(
  self : PreferenceFragmentCompat,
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
] PreferenceFragmentCompat::on_inflate_context_attribute_set_bundle(
  self : PreferenceFragmentCompat,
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
] PreferenceFragmentCompat::on_inflate(
  self : PreferenceFragmentCompat,
  activity : T0,
  attrs : T1,
  saved_instance_state : T2?,
) -> Unit {
  self.as_fragment().on_inflate(activity, attrs, saved_instance_state)
}

///|
/// Called when a fragment is attached as a child of this fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onAttachFragment(androidx.fragment.app.Fragment)>
pub fn[T : @AndroidxFragmentApp.IsFragment] PreferenceFragmentCompat::on_attach_fragment(
  self : PreferenceFragmentCompat,
  child_fragment : T,
) -> Unit {
  self.as_fragment().on_attach_fragment(child_fragment)
}

///|
/// Called when a fragment is first attached to its context.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onAttach(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] PreferenceFragmentCompat::on_attach_context(
  self : PreferenceFragmentCompat,
  context : T,
) -> Unit {
  self.as_fragment().on_attach_context(context)
}

///|
/// Called when a fragment is first attached to its activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onAttach(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] PreferenceFragmentCompat::on_attach(
  self : PreferenceFragmentCompat,
  activity : T,
) -> Unit {
  self.as_fragment().on_attach(activity)
}

///|
/// Called when a fragment loads an animation.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onCreateAnimation(int,%20boolean,%20int)>
pub fn PreferenceFragmentCompat::on_create_animation(
  self : PreferenceFragmentCompat,
  transit : Int32,
  enter : Bool,
  next_anim : Int32,
) -> @AndroidViewAnimation.Animation? {
  self.as_fragment().on_create_animation(transit, enter, next_anim)
}

///|
/// Called when a fragment loads an animator.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onCreateAnimator(int,%20boolean,%20int)>
pub fn PreferenceFragmentCompat::on_create_animator(
  self : PreferenceFragmentCompat,
  transit : Int32,
  enter : Bool,
  next_anim : Int32,
) -> @AndroidAnimation.Animator? {
  self.as_fragment().on_create_animator(transit, enter, next_anim)
}

///|
/// Get the root view for the fragment's layout (the one returned by `#onCreateView`), if provided.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getView()>
pub fn PreferenceFragmentCompat::view(
  self : PreferenceFragmentCompat,
) -> @AndroidView.View? {
  self.as_fragment().view()
}

///|
/// Get the root view for the fragment's layout (the one returned by `#onCreateView`).
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireView()>
pub fn PreferenceFragmentCompat::require_view(
  self : PreferenceFragmentCompat,
) -> @AndroidView.View {
  self.as_fragment().require_view()
}

///|
/// Called when the fragment's activity has been created and this fragment's view hierarchy instantiated.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onActivityCreated(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PreferenceFragmentCompat::on_activity_created(
  self : PreferenceFragmentCompat,
  saved_instance_state : T?,
) -> Unit {
  self.as_fragment().on_activity_created(saved_instance_state)
}

///|
/// Called when all saved state has been restored into the view hierarchy of the fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onViewStateRestored(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PreferenceFragmentCompat::on_view_state_restored(
  self : PreferenceFragmentCompat,
  saved_instance_state : T?,
) -> Unit {
  self.as_fragment().on_view_state_restored(saved_instance_state)
}

///|
/// Called when the fragment is visible to the user and actively running.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onResume()>
pub fn PreferenceFragmentCompat::on_resume(
  self : PreferenceFragmentCompat,
) -> Unit {
  self.as_fragment().on_resume()
}

///|
/// Called when the Fragment's activity changes from fullscreen mode to multi-window mode and visa-versa.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onMultiWindowModeChanged(boolean)>
pub fn PreferenceFragmentCompat::on_multi_window_mode_changed(
  self : PreferenceFragmentCompat,
  is_in_multi_window_mode : Bool,
) -> Unit {
  self.as_fragment().on_multi_window_mode_changed(is_in_multi_window_mode)
}

///|
/// Called by the system when the activity changes to and from picture-in-picture mode.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onPictureInPictureModeChanged(boolean)>
pub fn PreferenceFragmentCompat::on_picture_in_picture_mode_changed(
  self : PreferenceFragmentCompat,
  is_in_picture_in_picture_mode : Bool,
) -> Unit {
  self
  .as_fragment()
  .on_picture_in_picture_mode_changed(is_in_picture_in_picture_mode)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] PreferenceFragmentCompat::on_configuration_changed(
  self : PreferenceFragmentCompat,
  new_config : T,
) -> Unit {
  self.as_fragment().on_configuration_changed(new_config)
}

///|
/// Callback for when the primary navigation state of this Fragment has changed.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onPrimaryNavigationFragmentChanged(boolean)>
pub fn PreferenceFragmentCompat::on_primary_navigation_fragment_changed(
  self : PreferenceFragmentCompat,
  is_primary_navigation_fragment : Bool,
) -> Unit {
  self
  .as_fragment()
  .on_primary_navigation_fragment_changed(is_primary_navigation_fragment)
}

///|
/// Called when the Fragment is no longer resumed.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onPause()>
pub fn PreferenceFragmentCompat::on_pause(
  self : PreferenceFragmentCompat,
) -> Unit {
  self.as_fragment().on_pause()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onLowMemory()>
pub fn PreferenceFragmentCompat::on_low_memory(
  self : PreferenceFragmentCompat,
) -> Unit {
  self.as_fragment().on_low_memory()
}

///|
/// Called when the fragment is no longer in use.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onDestroy()>
pub fn PreferenceFragmentCompat::on_destroy(
  self : PreferenceFragmentCompat,
) -> Unit {
  self.as_fragment().on_destroy()
}

///|
/// Called when the fragment is no longer attached to its activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onDetach()>
pub fn PreferenceFragmentCompat::on_detach(
  self : PreferenceFragmentCompat,
) -> Unit {
  self.as_fragment().on_detach()
}

///|
/// Initialize the contents of the Fragment host's standard options menu.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onCreateOptionsMenu(android.view.Menu,%20android.view.MenuInflater)>
pub fn[T0 : @AndroidView.IsMenu, T1 : @AndroidView.IsMenuInflater] PreferenceFragmentCompat::on_create_options_menu(
  self : PreferenceFragmentCompat,
  menu : T0,
  inflater : T1,
) -> Unit {
  self.as_fragment().on_create_options_menu(menu, inflater)
}

///|
/// Prepare the Fragment host's standard options menu to be displayed.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onPrepareOptionsMenu(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] PreferenceFragmentCompat::on_prepare_options_menu(
  self : PreferenceFragmentCompat,
  menu : T,
) -> Unit {
  self.as_fragment().on_prepare_options_menu(menu)
}

///|
/// Called when this fragment's option menu items are no longer being included in the overall options menu.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onDestroyOptionsMenu()>
pub fn PreferenceFragmentCompat::on_destroy_options_menu(
  self : PreferenceFragmentCompat,
) -> Unit {
  self.as_fragment().on_destroy_options_menu()
}

///|
/// This hook is called whenever an item in your options menu is selected.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onOptionsItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] PreferenceFragmentCompat::on_options_item_selected(
  self : PreferenceFragmentCompat,
  item : T,
) -> Bool {
  self.as_fragment().on_options_item_selected(item)
}

///|
/// This hook is called whenever the options menu is being closed (either by the user canceling the menu with the back/menu button, or when an item is selected).
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onOptionsMenuClosed(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] PreferenceFragmentCompat::on_options_menu_closed(
  self : PreferenceFragmentCompat,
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
] PreferenceFragmentCompat::on_create_context_menu(
  self : PreferenceFragmentCompat,
  menu : T0,
  v : T1,
  menu_info : T2?,
) -> Unit {
  self.as_fragment().on_create_context_menu(menu, v, menu_info)
}

///|
/// Registers a context menu to be shown for the given view (multiple views can show the context menu).
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#registerForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] PreferenceFragmentCompat::register_for_context_menu(
  self : PreferenceFragmentCompat,
  view : T,
) -> Unit {
  self.as_fragment().register_for_context_menu(view)
}

///|
/// Prevents a context menu to be shown for the given view.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#unregisterForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] PreferenceFragmentCompat::unregister_for_context_menu(
  self : PreferenceFragmentCompat,
  view : T,
) -> Unit {
  self.as_fragment().unregister_for_context_menu(view)
}

///|
/// This hook is called whenever an item in a context menu is selected.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onContextItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] PreferenceFragmentCompat::on_context_item_selected(
  self : PreferenceFragmentCompat,
  item : T,
) -> Bool {
  self.as_fragment().on_context_item_selected(item)
}

///|
/// When custom transitions are used with Fragments, the enter transition callback is called when this Fragment is attached or detached when not popping the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setEnterSharedElementCallback(androidx.core.app.SharedElementCallback)>
pub fn[T : @AndroidxCoreApp.IsSharedElementCallback] PreferenceFragmentCompat::set_enter_shared_element_callback(
  self : PreferenceFragmentCompat,
  callback : T?,
) -> Unit {
  self.as_fragment().set_enter_shared_element_callback(callback)
}

///|
/// When custom transitions are used with Fragments, the exit transition callback is called when this Fragment is attached or detached when popping the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setExitSharedElementCallback(androidx.core.app.SharedElementCallback)>
pub fn[T : @AndroidxCoreApp.IsSharedElementCallback] PreferenceFragmentCompat::set_exit_shared_element_callback(
  self : PreferenceFragmentCompat,
  callback : T?,
) -> Unit {
  self.as_fragment().set_exit_shared_element_callback(callback)
}

///|
/// Sets the Transition that will be used to move Views into the initial scene.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setEnterTransition(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PreferenceFragmentCompat::set_enter_transition(
  self : PreferenceFragmentCompat,
  transition : T?,
) -> Unit {
  self.as_fragment().set_enter_transition(transition)
}

///|
/// Returns the Transition that will be used to move Views into the initial scene.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getEnterTransition()>
pub fn PreferenceFragmentCompat::enter_transition(
  self : PreferenceFragmentCompat,
) -> @JavaLang.Object? {
  self.as_fragment().enter_transition()
}

///|
/// Sets the Transition that will be used to move Views out of the scene when the Fragment is preparing to be removed, hidden, or detached because of popping the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setReturnTransition(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PreferenceFragmentCompat::set_return_transition(
  self : PreferenceFragmentCompat,
  transition : T?,
) -> Unit {
  self.as_fragment().set_return_transition(transition)
}

///|
/// Returns the Transition that will be used to move Views out of the scene when the Fragment is preparing to be removed, hidden, or detached because of popping the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getReturnTransition()>
pub fn PreferenceFragmentCompat::return_transition(
  self : PreferenceFragmentCompat,
) -> @JavaLang.Object? {
  self.as_fragment().return_transition()
}

///|
/// Sets the Transition that will be used to move Views out of the scene when the fragment is removed, hidden, or detached when not popping the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setExitTransition(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PreferenceFragmentCompat::set_exit_transition(
  self : PreferenceFragmentCompat,
  transition : T?,
) -> Unit {
  self.as_fragment().set_exit_transition(transition)
}

///|
/// Returns the Transition that will be used to move Views out of the scene when the fragment is removed, hidden, or detached when not popping the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getExitTransition()>
pub fn PreferenceFragmentCompat::exit_transition(
  self : PreferenceFragmentCompat,
) -> @JavaLang.Object? {
  self.as_fragment().exit_transition()
}

///|
/// Sets the Transition that will be used to move Views in to the scene when returning due to popping a back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setReenterTransition(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PreferenceFragmentCompat::set_reenter_transition(
  self : PreferenceFragmentCompat,
  transition : T?,
) -> Unit {
  self.as_fragment().set_reenter_transition(transition)
}

///|
/// Returns the Transition that will be used to move Views in to the scene when returning due to popping a back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getReenterTransition()>
pub fn PreferenceFragmentCompat::reenter_transition(
  self : PreferenceFragmentCompat,
) -> @JavaLang.Object? {
  self.as_fragment().reenter_transition()
}

///|
/// Sets the Transition that will be used for shared elements transferred into the content Scene.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setSharedElementEnterTransition(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PreferenceFragmentCompat::set_shared_element_enter_transition(
  self : PreferenceFragmentCompat,
  transition : T?,
) -> Unit {
  self.as_fragment().set_shared_element_enter_transition(transition)
}

///|
/// Returns the Transition that will be used for shared elements transferred into the content Scene.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getSharedElementEnterTransition()>
pub fn PreferenceFragmentCompat::shared_element_enter_transition(
  self : PreferenceFragmentCompat,
) -> @JavaLang.Object? {
  self.as_fragment().shared_element_enter_transition()
}

///|
/// Sets the Transition that will be used for shared elements transferred back during a pop of the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setSharedElementReturnTransition(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PreferenceFragmentCompat::set_shared_element_return_transition(
  self : PreferenceFragmentCompat,
  transition : T?,
) -> Unit {
  self.as_fragment().set_shared_element_return_transition(transition)
}

///|
/// Return the Transition that will be used for shared elements transferred back during a pop of the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getSharedElementReturnTransition()>
pub fn PreferenceFragmentCompat::shared_element_return_transition(
  self : PreferenceFragmentCompat,
) -> @JavaLang.Object? {
  self.as_fragment().shared_element_return_transition()
}

///|
/// Sets whether the the exit transition and enter transition overlap or not.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setAllowEnterTransitionOverlap(boolean)>
pub fn PreferenceFragmentCompat::set_allow_enter_transition_overlap(
  self : PreferenceFragmentCompat,
  allow : Bool,
) -> Unit {
  self.as_fragment().set_allow_enter_transition_overlap(allow)
}

///|
/// Returns whether the the exit transition and enter transition overlap or not.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getAllowEnterTransitionOverlap()>
pub fn PreferenceFragmentCompat::allow_enter_transition_overlap(
  self : PreferenceFragmentCompat,
) -> Bool {
  self.as_fragment().allow_enter_transition_overlap()
}

///|
/// Sets whether the the return transition and reenter transition overlap or not.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setAllowReturnTransitionOverlap(boolean)>
pub fn PreferenceFragmentCompat::set_allow_return_transition_overlap(
  self : PreferenceFragmentCompat,
  allow : Bool,
) -> Unit {
  self.as_fragment().set_allow_return_transition_overlap(allow)
}

///|
/// Returns whether the the return transition and reenter transition overlap or not.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getAllowReturnTransitionOverlap()>
pub fn PreferenceFragmentCompat::allow_return_transition_overlap(
  self : PreferenceFragmentCompat,
) -> Bool {
  self.as_fragment().allow_return_transition_overlap()
}

///|
/// Postpone the entering Fragment transition until `#startPostponedEnterTransition()` or `FragmentManager#executePendingTransactions()` has been called.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#postponeEnterTransition()>
pub fn PreferenceFragmentCompat::postpone_enter_transition(
  self : PreferenceFragmentCompat,
) -> Unit {
  self.as_fragment().postpone_enter_transition()
}

///|
/// Postpone the entering Fragment transition for a given amount of time and then call `#startPostponedEnterTransition()`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#postponeEnterTransition(long,%20java.util.concurrent.TimeUnit)>
pub fn[T : @JavaUtilConcurrent.IsTimeUnit] PreferenceFragmentCompat::postpone_enter_transition_long_time_unit(
  self : PreferenceFragmentCompat,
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
pub fn PreferenceFragmentCompat::start_postponed_enter_transition(
  self : PreferenceFragmentCompat,
) -> Unit {
  self.as_fragment().start_postponed_enter_transition()
}

///|
/// Print the Fragments's state into the given stream.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#dump(java.lang.String,%20java.io.FileDescriptor,%20java.io.PrintWriter,%20java.lang.String[])>
pub fn[T1 : @JavaIo.IsFileDescriptor, T2 : @JavaIo.IsPrintWriter] PreferenceFragmentCompat::dump(
  self : PreferenceFragmentCompat,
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
pub fn[I, O, T : @AndroidxActivityResult.IsActivityResultCallback] PreferenceFragmentCompat::register_for_activity_result(
  self : PreferenceFragmentCompat,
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
] PreferenceFragmentCompat::register_for_activity_result_activity_result_registry_activity_result_callback(
  self : PreferenceFragmentCompat,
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
pub fn PreferenceFragmentCompat::peek_available_context(
  self : PreferenceFragmentCompat,
) -> @AndroidContent.Context? {
  self.as_fragment().peek_available_context()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#addOnContextAvailableListener(androidx.activity.contextaware.OnContextAvailableListener)>
pub fn[T : @AndroidxActivityContextaware.IsOnContextAvailableListener] PreferenceFragmentCompat::add_on_context_available_listener(
  self : PreferenceFragmentCompat,
  listener : T,
) -> Unit {
  self.as_fragment().add_on_context_available_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#removeOnContextAvailableListener(androidx.activity.contextaware.OnContextAvailableListener)>
pub fn[T : @AndroidxActivityContextaware.IsOnContextAvailableListener] PreferenceFragmentCompat::remove_on_context_available_listener(
  self : PreferenceFragmentCompat,
  listener : T,
) -> Unit {
  self.as_fragment().remove_on_context_available_listener(listener)
}
