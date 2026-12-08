///|
/// Shows a hierarchy of `Preference` objects as lists.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragment>
/// java: androidx.preference.PreferenceFragment
pub struct PreferenceFragment(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PreferenceFragment with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PreferenceFragment with fn from_jobject(obj) {
  PreferenceFragment(obj)
}

///|
pub impl @JniRuntime.JavaObject for PreferenceFragment with fn static_class_name() {
  Some(b"androidx/preference/PreferenceFragment")
}

///|
pub impl Eq for PreferenceFragment with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PreferenceFragment with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PreferenceFragment with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PreferenceFragment with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PreferenceFragment with Eq::{equal, not_equal}

///|
pub extend PreferenceFragment with Hash::{hash_combine, hash}

///|
pub extend PreferenceFragment with Show::{output, to_string}

///|
pub impl @debug.Debug for PreferenceFragment with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PreferenceFragment",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PreferenceFragment with @debug.Debug::{to_repr}

///|
pub(open) trait IsPreferenceFragment {
  fn as_preference_fragment(Self) -> PreferenceFragment
}

///|
pub impl IsPreferenceFragment for PreferenceFragment with fn as_preference_fragment(
  self,
) {
  self
}

///|
pub extend PreferenceFragment with IsPreferenceFragment::{
  as_preference_fragment,
}

///|
pub impl @AndroidApp.IsFragment for PreferenceFragment with fn as_fragment(self) {
  @AndroidApp.Fragment::from_jobject(self.0)
}

///|
pub extend PreferenceFragment with @AndroidApp.IsFragment::{as_fragment}

///|
pub impl @AndroidContent.IsComponentCallbacks for PreferenceFragment with fn as_component_callbacks(
  self,
) {
  @AndroidContent.ComponentCallbacks::from_jobject(self.0)
}

///|
pub extend PreferenceFragment with @AndroidContent.IsComponentCallbacks::{
  as_component_callbacks,
}

///|
pub impl @AndroidContent.IsComponentCallbacks2 for PreferenceFragment with fn as_component_callbacks2(
  self,
) {
  @AndroidContent.ComponentCallbacks2::from_jobject(self.0)
}

///|
pub extend PreferenceFragment with @AndroidContent.IsComponentCallbacks2::{
  as_component_callbacks2,
}

///|
pub impl @AndroidView.IsView_OnCreateContextMenuListener for PreferenceFragment with fn as_view_on_create_context_menu_listener(
  self,
) {
  @AndroidView.View_OnCreateContextMenuListener::from_jobject(self.0)
}

///|
pub extend PreferenceFragment with @AndroidView.IsView_OnCreateContextMenuListener::{
  as_view_on_create_context_menu_listener,
}

///|
pub impl IsDialogPreference_TargetFragment for PreferenceFragment with fn as_dialog_preference_target_fragment(
  self,
) {
  DialogPreference_TargetFragment::from_jobject(self.0)
}

///|
pub extend PreferenceFragment with IsDialogPreference_TargetFragment::{
  as_dialog_preference_target_fragment,
}

///|
pub impl IsPreferenceManager_OnDisplayPreferenceDialogListener for PreferenceFragment with fn as_preference_manager_on_display_preference_dialog_listener(
  self,
) {
  PreferenceManager_OnDisplayPreferenceDialogListener::from_jobject(self.0)
}

///|
pub extend PreferenceFragment with IsPreferenceManager_OnDisplayPreferenceDialogListener::{
  as_preference_manager_on_display_preference_dialog_listener,
}

///|
pub impl IsPreferenceManager_OnNavigateToScreenListener for PreferenceFragment with fn as_preference_manager_on_navigate_to_screen_listener(
  self,
) {
  PreferenceManager_OnNavigateToScreenListener::from_jobject(self.0)
}

///|
pub extend PreferenceFragment with IsPreferenceManager_OnNavigateToScreenListener::{
  as_preference_manager_on_navigate_to_screen_listener,
}

///|
pub impl IsPreferenceManager_OnPreferenceTreeClickListener for PreferenceFragment with fn as_preference_manager_on_preference_tree_click_listener(
  self,
) {
  PreferenceManager_OnPreferenceTreeClickListener::from_jobject(self.0)
}

///|
pub extend PreferenceFragment with IsPreferenceManager_OnPreferenceTreeClickListener::{
  as_preference_manager_on_preference_tree_click_listener,
}

///|
pub impl @JavaLang.IsObject for PreferenceFragment with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PreferenceFragment with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragment#ARG_PREFERENCE_ROOT>
pub const PreferenceFragment_ARG_PREFERENCE_ROOT : String = "androidx.preference.PreferenceFragmentCompat.PREFERENCE_ROOT"

///|
let m_preference_fragment__add_preferences_from_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragment", b"addPreferencesFromResource", b"(I)V",
  false,
)

///|
/// Inflates the given XML resource and adds the preference hierarchy to the current preference hierarchy.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragment#addPreferencesFromResource(int)>
pub fn PreferenceFragment::add_preferences_from_resource(
  self : PreferenceFragment,
  preferences_res_id : Int32,
) -> Unit {
  m_preference_fragment__add_preferences_from_resource.invoke_void_i32(
    self.0,
    preferences_res_id,
  )
}

///|
let m_preference_fragment__callback_fragment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragment", b"getCallbackFragment", b"()Landroid/app/Fragment;",
  false,
)

///|
/// A wrapper for getParentFragment which is v17+.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragment#getCallbackFragment()>
pub fn PreferenceFragment::callback_fragment(
  self : PreferenceFragment,
) -> @AndroidApp.Fragment? {
  let value = m_preference_fragment__callback_fragment.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidApp.Fragment::from_jobject(obj))
  }
}

///|
let m_preference_fragment__find_preference : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragment", b"findPreference", b"(Ljava/lang/CharSequence;)Landroidx/preference/Preference;",
  false,
)

///|
/// Finds a `Preference` based on its key.
/// signature: <T:Landroidx/preference/Preference;>(Ljava/lang/CharSequence;)TT;
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragment#findPreference(java.lang.CharSequence)>
pub fn[W : @JavaLang.ToCharSequence] PreferenceFragment::find_preference(
  self : PreferenceFragment,
  key : W,
) -> Preference? {
  let value = m_preference_fragment__find_preference.invoke_obj_obj(
    self.0,
    key.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(Preference::from_jobject(obj))
  }
}

///|
let m_preference_fragment__list_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragment", b"getListView", b"()Landroidx/recyclerview/widget/RecyclerView;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragment#getListView()>
pub fn PreferenceFragment::list_view(
  self : PreferenceFragment,
) -> @AndroidxRecyclerviewWidget.RecyclerView? {
  let value = m_preference_fragment__list_view.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxRecyclerviewWidget.RecyclerView::from_jobject(obj))
  }
}

///|
let m_preference_fragment__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragment", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragment#PreferenceFragment()>
pub fn PreferenceFragment::new() -> PreferenceFragment {
  let made = m_preference_fragment__new.invoke_new_0()
  match made {
    Some(obj) => PreferenceFragment::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PreferenceFragment::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_preference_fragment__on_bind_preferences : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragment", b"onBindPreferences", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragment#onBindPreferences()>
pub fn PreferenceFragment::on_bind_preferences(
  self : PreferenceFragment,
) -> Unit {
  m_preference_fragment__on_bind_preferences.invoke_void_0(self.0)
}

///|
let m_preference_fragment__on_create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragment", b"onCreate", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragment#onCreate(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PreferenceFragment::on_create(
  self : PreferenceFragment,
  saved_instance_state : T?,
) -> Unit {
  let held0 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_preference_fragment__on_create.invoke_void_obj(self.0, held0)
}

///|
let m_preference_fragment__on_create_adapter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragment", b"onCreateAdapter", b"(Landroidx/preference/PreferenceScreen;)Landroidx/recyclerview/widget/RecyclerView$Adapter;",
  false,
)

///|
/// Creates the root adapter.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragment#onCreateAdapter(androidx.preference.PreferenceScreen)>
pub fn[T : IsPreferenceScreen] PreferenceFragment::on_create_adapter(
  self : PreferenceFragment,
  preference_screen : T,
) -> @AndroidxRecyclerviewWidget.RecyclerView_Adapter[@JniRuntime.JObject] {
  let value = m_preference_fragment__on_create_adapter.invoke_obj_obj(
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
let m_preference_fragment__on_create_layout_manager : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragment", b"onCreateLayoutManager", b"()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;",
  false,
)

///|
/// Called from `#onCreateRecyclerView` to create the `RecyclerView.LayoutManager` for the created `RecyclerView`.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragment#onCreateLayoutManager()>
pub fn PreferenceFragment::on_create_layout_manager(
  self : PreferenceFragment,
) -> @AndroidxRecyclerviewWidget.RecyclerView_LayoutManager {
  let value = m_preference_fragment__on_create_layout_manager.invoke_obj_0(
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
let m_preference_fragment__on_create_preferences : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragment", b"onCreatePreferences", b"(Landroid/os/Bundle;Ljava/lang/String;)V",
  false,
)

///|
/// Called during `#onCreate(Bundle)` to supply the preferences for this fragment.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragment#onCreatePreferences(android.os.Bundle,%20java.lang.String)>
pub fn[T : @AndroidOs.IsBundle] PreferenceFragment::on_create_preferences(
  self : PreferenceFragment,
  saved_instance_state : T?,
  root_key : String,
) -> Unit {
  let args = m_preference_fragment__on_create_preferences.borrow_args(2)
  let held0 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_string(1, root_key)
  m_preference_fragment__on_create_preferences.invoke_void(self.0, args)
  args.drop_locals()
  m_preference_fragment__on_create_preferences.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_preference_fragment__on_create_recycler_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragment", b"onCreateRecyclerView", b"(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroidx/recyclerview/widget/RecyclerView;",
  false,
)

///|
/// Creates the `RecyclerView` used to display the preferences.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragment#onCreateRecyclerView(android.view.LayoutInflater,%20android.view.ViewGroup,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidView.IsLayoutInflater,
  T1 : @AndroidView.IsViewGroup,
  T2 : @AndroidOs.IsBundle,
] PreferenceFragment::on_create_recycler_view(
  self : PreferenceFragment,
  inflater : T0,
  parent : T1,
  saved_instance_state : T2?,
) -> @AndroidxRecyclerviewWidget.RecyclerView {
  let args = m_preference_fragment__on_create_recycler_view.borrow_args(3)
  let held0 = inflater.as_layout_inflater().as_jobject()
  args.set_obj(0, held0)
  let held1 = parent.as_view_group().as_jobject()
  args.set_obj(1, held1)
  let held2 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_preference_fragment__on_create_recycler_view.invoke_obj(
    self.0,
    args,
  )
  m_preference_fragment__on_create_recycler_view.release_args()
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
let m_preference_fragment__on_create_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragment", b"onCreateView", b"(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragment#onCreateView(android.view.LayoutInflater,%20android.view.ViewGroup,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidView.IsLayoutInflater,
  T1 : @AndroidView.IsViewGroup,
  T2 : @AndroidOs.IsBundle,
] PreferenceFragment::on_create_view(
  self : PreferenceFragment,
  inflater : T0,
  container : T1?,
  saved_instance_state : T2?,
) -> @AndroidView.View {
  let args = m_preference_fragment__on_create_view.borrow_args(3)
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
  let value = m_preference_fragment__on_create_view.invoke_obj(self.0, args)
  m_preference_fragment__on_create_view.release_args()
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
let m_preference_fragment__on_destroy_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragment", b"onDestroyView", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragment#onDestroyView()>
pub fn PreferenceFragment::on_destroy_view(self : PreferenceFragment) -> Unit {
  m_preference_fragment__on_destroy_view.invoke_void_0(self.0)
}

///|
let m_preference_fragment__on_display_preference_dialog : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragment", b"onDisplayPreferenceDialog", b"(Landroidx/preference/Preference;)V",
  false,
)

///|
/// Called when a preference in the tree requests to display a dialog.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragment#onDisplayPreferenceDialog(androidx.preference.Preference)>
pub fn[T : IsPreference] PreferenceFragment::on_display_preference_dialog(
  self : PreferenceFragment,
  preference : T,
) -> Unit {
  m_preference_fragment__on_display_preference_dialog.invoke_void_obj(
    self.0,
    preference.as_preference().as_jobject(),
  )
}

///|
let m_preference_fragment__on_navigate_to_screen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragment", b"onNavigateToScreen", b"(Landroidx/preference/PreferenceScreen;)V",
  false,
)

///|
/// Called by `PreferenceScreen#onClick()` in order to navigate to a new screen of preferences.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragment#onNavigateToScreen(androidx.preference.PreferenceScreen)>
pub fn[T : IsPreferenceScreen] PreferenceFragment::on_navigate_to_screen(
  self : PreferenceFragment,
  preference_screen : T,
) -> Unit {
  m_preference_fragment__on_navigate_to_screen.invoke_void_obj(
    self.0,
    preference_screen.as_preference_screen().as_jobject(),
  )
}

///|
let m_preference_fragment__on_preference_tree_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragment", b"onPreferenceTreeClick", b"(Landroidx/preference/Preference;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragment#onPreferenceTreeClick(androidx.preference.Preference)>
pub fn[T : IsPreference] PreferenceFragment::on_preference_tree_click(
  self : PreferenceFragment,
  preference : T,
) -> Bool {
  let value = m_preference_fragment__on_preference_tree_click.invoke_bool_obj(
    self.0,
    preference.as_preference().as_jobject(),
  )
  value
}

///|
let m_preference_fragment__on_save_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragment", b"onSaveInstanceState", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragment#onSaveInstanceState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PreferenceFragment::on_save_instance_state(
  self : PreferenceFragment,
  out_state : T,
) -> Unit {
  m_preference_fragment__on_save_instance_state.invoke_void_obj(
    self.0,
    out_state.as_bundle().as_jobject(),
  )
}

///|
let m_preference_fragment__on_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragment", b"onStart", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragment#onStart()>
pub fn PreferenceFragment::on_start(self : PreferenceFragment) -> Unit {
  m_preference_fragment__on_start.invoke_void_0(self.0)
}

///|
let m_preference_fragment__on_stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragment", b"onStop", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragment#onStop()>
pub fn PreferenceFragment::on_stop(self : PreferenceFragment) -> Unit {
  m_preference_fragment__on_stop.invoke_void_0(self.0)
}

///|
let m_preference_fragment__on_unbind_preferences : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragment", b"onUnbindPreferences", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragment#onUnbindPreferences()>
pub fn PreferenceFragment::on_unbind_preferences(
  self : PreferenceFragment,
) -> Unit {
  m_preference_fragment__on_unbind_preferences.invoke_void_0(self.0)
}

///|
let m_preference_fragment__on_view_created : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragment", b"onViewCreated", b"(Landroid/view/View;Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragment#onViewCreated(android.view.View,%20android.os.Bundle)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidOs.IsBundle] PreferenceFragment::on_view_created(
  self : PreferenceFragment,
  view : T0,
  saved_instance_state : T1?,
) -> Unit {
  let held1 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_preference_fragment__on_view_created.invoke_void_obj_obj(
    self.0,
    view.as_view().as_jobject(),
    held1,
  )
}

///|
let m_preference_fragment__preference_manager : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragment", b"getPreferenceManager", b"()Landroidx/preference/PreferenceManager;",
  false,
)

///|
/// Returns the `PreferenceManager` used by this fragment.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragment#getPreferenceManager()>
pub fn PreferenceFragment::preference_manager(
  self : PreferenceFragment,
) -> PreferenceManager? {
  let value = m_preference_fragment__preference_manager.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(PreferenceManager::from_jobject(obj))
  }
}

///|
let m_preference_fragment__preference_screen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragment", b"getPreferenceScreen", b"()Landroidx/preference/PreferenceScreen;",
  false,
)

///|
/// Gets the root of the preference hierarchy that this fragment is showing.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragment#getPreferenceScreen()>
pub fn PreferenceFragment::preference_screen(
  self : PreferenceFragment,
) -> PreferenceScreen? {
  let value = m_preference_fragment__preference_screen.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(PreferenceScreen::from_jobject(obj))
  }
}

///|
let m_preference_fragment__scroll_to_preference : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragment", b"scrollToPreference", b"(Landroidx/preference/Preference;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragment#scrollToPreference(androidx.preference.Preference)>
pub fn[T : IsPreference] PreferenceFragment::scroll_to_preference(
  self : PreferenceFragment,
  preference : T,
) -> Unit {
  m_preference_fragment__scroll_to_preference.invoke_void_obj(
    self.0,
    preference.as_preference().as_jobject(),
  )
}

///|
let m_preference_fragment__scroll_to_preference_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragment", b"scrollToPreference", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragment#scrollToPreference(java.lang.String)>
pub fn PreferenceFragment::scroll_to_preference_string(
  self : PreferenceFragment,
  key : String,
) -> Unit {
  let args = m_preference_fragment__scroll_to_preference_string.borrow_args(1)
  args.set_string(0, key)
  m_preference_fragment__scroll_to_preference_string.invoke_void(self.0, args)
  args.drop_locals()
  m_preference_fragment__scroll_to_preference_string.release_args()
}

///|
let m_preference_fragment__set_divider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragment", b"setDivider", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Sets the `Drawable` that will be drawn between each item in the list.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragment#setDivider(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] PreferenceFragment::set_divider(
  self : PreferenceFragment,
  divider : T?,
) -> Unit {
  let held0 = match divider {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  m_preference_fragment__set_divider.invoke_void_obj(self.0, held0)
}

///|
let m_preference_fragment__set_divider_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragment", b"setDividerHeight", b"(I)V", false,
)

///|
/// Sets the height of the divider that will be drawn between each item in the list.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragment#setDividerHeight(int)>
pub fn PreferenceFragment::set_divider_height(
  self : PreferenceFragment,
  height : Int32,
) -> Unit {
  m_preference_fragment__set_divider_height.invoke_void_i32(self.0, height)
}

///|
let m_preference_fragment__set_preference_screen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragment", b"setPreferenceScreen", b"(Landroidx/preference/PreferenceScreen;)V",
  false,
)

///|
/// Sets the root of the preference hierarchy that this fragment is showing.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragment#setPreferenceScreen(androidx.preference.PreferenceScreen)>
pub fn[T : IsPreferenceScreen] PreferenceFragment::set_preference_screen(
  self : PreferenceFragment,
  preference_screen : T,
) -> Unit {
  m_preference_fragment__set_preference_screen.invoke_void_obj(
    self.0,
    preference_screen.as_preference_screen().as_jobject(),
  )
}

///|
let m_preference_fragment__set_preferences_from_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragment", b"setPreferencesFromResource", b"(ILjava/lang/String;)V",
  false,
)

///|
/// Inflates the given XML resource and replaces the current preference hierarchy (if any) with the preference hierarchy rooted at `key`.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragment#setPreferencesFromResource(int,%20java.lang.String)>
pub fn PreferenceFragment::set_preferences_from_resource(
  self : PreferenceFragment,
  preferences_res_id : Int32,
  key : String?,
) -> Unit {
  let args = m_preference_fragment__set_preferences_from_resource.borrow_args(2)
  args.set_i32(0, preferences_res_id)
  args.set_string_opt(1, key)
  m_preference_fragment__set_preferences_from_resource.invoke_void(self.0, args)
  args.drop_locals()
  m_preference_fragment__set_preferences_from_resource.release_args()
}

///|
pub fn[T : @JniRuntime.JavaObject] PreferenceFragment::cast(
  obj : T,
) -> PreferenceFragment? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Subclasses can not override equals().
/// Docs: <https://developer.android.com/reference/android/app/Fragment#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PreferenceFragment::equals(
  self : PreferenceFragment,
  o : T?,
) -> Bool {
  self.as_fragment().equals(o)
}

///|
/// Subclasses can not override hashCode().
/// Docs: <https://developer.android.com/reference/android/app/Fragment#hashCode()>
pub fn PreferenceFragment::hash_code(self : PreferenceFragment) -> Int32 {
  self.as_fragment().hash_code()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Fragment#toString()>
pub fn PreferenceFragment::to_string_(self : PreferenceFragment) -> String? {
  self.as_fragment().to_string_()
}

///|
/// Return the identifier this fragment is known by.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getId()>
pub fn PreferenceFragment::id(self : PreferenceFragment) -> Int32 {
  self.as_fragment().id()
}

///|
/// Get the tag name of the fragment, if specified.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getTag()>
pub fn PreferenceFragment::tag(self : PreferenceFragment) -> String? {
  self.as_fragment().tag()
}

///|
/// Supply the construction arguments for this fragment.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setArguments(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PreferenceFragment::set_arguments(
  self : PreferenceFragment,
  args_ : T,
) -> Unit {
  self.as_fragment().set_arguments(args_)
}

///|
/// Return the arguments supplied to `#setArguments`, if any.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getArguments()>
pub fn PreferenceFragment::arguments(
  self : PreferenceFragment,
) -> @AndroidOs.Bundle? {
  self.as_fragment().arguments()
}

///|
/// Returns true if this fragment is added and its state has already been saved by its host.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#isStateSaved()>
pub fn PreferenceFragment::is_state_saved(self : PreferenceFragment) -> Bool {
  self.as_fragment().is_state_saved()
}

///|
/// Set the initial saved state that this Fragment should restore itself from when first being constructed, as returned by `FragmentManager#saveFragmentInstanceState(Fragment)` FragmentManager.saveFragmentInstanceState}.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setInitialSavedState(android.app.Fragment.SavedState)>
pub fn[T : @AndroidApp.IsFragment_SavedState] PreferenceFragment::set_initial_saved_state(
  self : PreferenceFragment,
  state : T,
) -> Unit {
  self.as_fragment().set_initial_saved_state(state)
}

///|
/// Optional target for this fragment.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setTargetFragment(android.app.Fragment,%20int)>
pub fn[T : @AndroidApp.IsFragment] PreferenceFragment::set_target_fragment(
  self : PreferenceFragment,
  fragment : T,
  request_code : Int32,
) -> Unit {
  self.as_fragment().set_target_fragment(fragment, request_code)
}

///|
/// Return the target fragment set by `#setTargetFragment`.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getTargetFragment()>
pub fn PreferenceFragment::target_fragment(
  self : PreferenceFragment,
) -> @AndroidApp.Fragment? {
  self.as_fragment().target_fragment()
}

///|
/// Return the target request code set by `#setTargetFragment`.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getTargetRequestCode()>
pub fn PreferenceFragment::target_request_code(
  self : PreferenceFragment,
) -> Int32 {
  self.as_fragment().target_request_code()
}

///|
/// Return the `Context` this fragment is currently associated with.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getContext()>
pub fn PreferenceFragment::context(
  self : PreferenceFragment,
) -> @AndroidContent.Context? {
  self.as_fragment().context()
}

///|
/// Return the Activity this fragment is currently associated with.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getActivity()>
pub fn PreferenceFragment::activity(
  self : PreferenceFragment,
) -> @AndroidApp.Activity? {
  self.as_fragment().activity()
}

///|
/// Return the host object of this fragment.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getHost()>
pub fn PreferenceFragment::host(self : PreferenceFragment) -> @JavaLang.Object? {
  self.as_fragment().host()
}

///|
/// Return getActivity().getResources().
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getResources()>
pub fn PreferenceFragment::resources(
  self : PreferenceFragment,
) -> @AndroidContentRes.Resources? {
  self.as_fragment().resources()
}

///|
/// Return a localized, styled CharSequence from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getText(int)>
pub fn PreferenceFragment::get_text(
  self : PreferenceFragment,
  res_id : Int32,
) -> @JavaLang.CharSequence? {
  self.as_fragment().get_text(res_id)
}

///|
/// Return a localized string from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getString(int)>
pub fn PreferenceFragment::get_string(
  self : PreferenceFragment,
  res_id : Int32,
) -> String? {
  self.as_fragment().get_string(res_id)
}

///|
/// Return a localized formatted string from the application's package's default string table, substituting the format arguments as defined in `java.util.Formatter` and `java.lang.String#format`.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getString(int,%20java.lang.Object[])>
pub fn PreferenceFragment::get_string_array_object(
  self : PreferenceFragment,
  res_id : Int32,
  format_args : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> String? {
  self.as_fragment().get_string_array_object(res_id, format_args)
}

///|
/// Return the FragmentManager for interacting with fragments associated with this fragment's activity.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getFragmentManager()>
pub fn PreferenceFragment::fragment_manager(
  self : PreferenceFragment,
) -> @AndroidApp.FragmentManager? {
  self.as_fragment().fragment_manager()
}

///|
/// Return a private FragmentManager for placing and managing Fragments inside of this Fragment.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getChildFragmentManager()>
pub fn PreferenceFragment::child_fragment_manager(
  self : PreferenceFragment,
) -> @AndroidApp.FragmentManager? {
  self.as_fragment().child_fragment_manager()
}

///|
/// Returns the parent Fragment containing this Fragment.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getParentFragment()>
pub fn PreferenceFragment::parent_fragment(
  self : PreferenceFragment,
) -> @AndroidApp.Fragment? {
  self.as_fragment().parent_fragment()
}

///|
/// Return true if the fragment is currently added to its activity.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#isAdded()>
pub fn PreferenceFragment::is_added(self : PreferenceFragment) -> Bool {
  self.as_fragment().is_added()
}

///|
/// Return true if the fragment has been explicitly detached from the UI.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#isDetached()>
pub fn PreferenceFragment::is_detached(self : PreferenceFragment) -> Bool {
  self.as_fragment().is_detached()
}

///|
/// Return true if this fragment is currently being removed from its activity.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#isRemoving()>
pub fn PreferenceFragment::is_removing(self : PreferenceFragment) -> Bool {
  self.as_fragment().is_removing()
}

///|
/// Return true if the layout is included as part of an activity view hierarchy via the &lt;fragment&gt; tag.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#isInLayout()>
pub fn PreferenceFragment::is_in_layout(self : PreferenceFragment) -> Bool {
  self.as_fragment().is_in_layout()
}

///|
/// Return true if the fragment is in the resumed state.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#isResumed()>
pub fn PreferenceFragment::is_resumed(self : PreferenceFragment) -> Bool {
  self.as_fragment().is_resumed()
}

///|
/// Return true if the fragment is currently visible to the user.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#isVisible()>
pub fn PreferenceFragment::is_visible(self : PreferenceFragment) -> Bool {
  self.as_fragment().is_visible()
}

///|
/// Return true if the fragment has been hidden.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#isHidden()>
pub fn PreferenceFragment::is_hidden(self : PreferenceFragment) -> Bool {
  self.as_fragment().is_hidden()
}

///|
/// Called when the hidden state (as returned by `#isHidden()` of the fragment has changed.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onHiddenChanged(boolean)>
pub fn PreferenceFragment::on_hidden_changed(
  self : PreferenceFragment,
  hidden : Bool,
) -> Unit {
  self.as_fragment().on_hidden_changed(hidden)
}

///|
/// Control whether a fragment instance is retained across Activity re-creation (such as from a configuration change).
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setRetainInstance(boolean)>
pub fn PreferenceFragment::set_retain_instance(
  self : PreferenceFragment,
  retain : Bool,
) -> Unit {
  self.as_fragment().set_retain_instance(retain)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getRetainInstance()>
pub fn PreferenceFragment::retain_instance(self : PreferenceFragment) -> Bool {
  self.as_fragment().retain_instance()
}

///|
/// Report that this fragment would like to participate in populating the options menu by receiving a call to `#onCreateOptionsMenu` and related methods.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setHasOptionsMenu(boolean)>
pub fn PreferenceFragment::set_has_options_menu(
  self : PreferenceFragment,
  has_menu : Bool,
) -> Unit {
  self.as_fragment().set_has_options_menu(has_menu)
}

///|
/// Set a hint for whether this fragment's menu should be visible.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setMenuVisibility(boolean)>
pub fn PreferenceFragment::set_menu_visibility(
  self : PreferenceFragment,
  menu_visible : Bool,
) -> Unit {
  self.as_fragment().set_menu_visibility(menu_visible)
}

///|
/// Set a hint to the system about whether this fragment's UI is currently visible to the user.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setUserVisibleHint(boolean)>
pub fn PreferenceFragment::set_user_visible_hint(
  self : PreferenceFragment,
  is_visible_to_user : Bool,
) -> Unit {
  self.as_fragment().set_user_visible_hint(is_visible_to_user)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getUserVisibleHint()>
pub fn PreferenceFragment::user_visible_hint(self : PreferenceFragment) -> Bool {
  self.as_fragment().user_visible_hint()
}

///|
/// Return the LoaderManager for this fragment, creating it if needed.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getLoaderManager()>
pub fn PreferenceFragment::loader_manager(
  self : PreferenceFragment,
) -> @AndroidApp.LoaderManager? {
  self.as_fragment().loader_manager()
}

///|
/// Call `Activity#startActivity(Intent)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#startActivity(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] PreferenceFragment::start_activity(
  self : PreferenceFragment,
  intent : T,
) -> Unit {
  self.as_fragment().start_activity(intent)
}

///|
/// Call `Activity#startActivity(Intent, Bundle)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#startActivity(android.content.Intent,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsBundle] PreferenceFragment::start_activity_bundle(
  self : PreferenceFragment,
  intent : T0,
  options : T1,
) -> Unit {
  self.as_fragment().start_activity_bundle(intent, options)
}

///|
/// Call `Activity#startActivityForResult(Intent, int)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#startActivityForResult(android.content.Intent,%20int)>
pub fn[T : @AndroidContent.IsIntent] PreferenceFragment::start_activity_for_result(
  self : PreferenceFragment,
  intent : T,
  request_code : Int32,
) -> Unit {
  self.as_fragment().start_activity_for_result(intent, request_code)
}

///|
/// Call `Activity#startActivityForResult(Intent, int, Bundle)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#startActivityForResult(android.content.Intent,%20int,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @AndroidOs.IsBundle] PreferenceFragment::start_activity_for_result_bundle(
  self : PreferenceFragment,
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
] PreferenceFragment::start_intent_sender_for_result(
  self : PreferenceFragment,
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
pub fn[T : @AndroidContent.IsIntent] PreferenceFragment::on_activity_result(
  self : PreferenceFragment,
  request_code : Int32,
  result_code : Int32,
  data : T,
) -> Unit {
  self.as_fragment().on_activity_result(request_code, result_code, data)
}

///|
/// Requests permissions to be granted to this application.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#requestPermissions(java.lang.String[],%20int)>
pub fn PreferenceFragment::request_permissions(
  self : PreferenceFragment,
  permissions : @JniRuntime.JObjectArray[@JavaLang.JString],
  request_code : Int32,
) -> Unit {
  self.as_fragment().request_permissions(permissions, request_code)
}

///|
/// Callback for the result from requesting permissions.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onRequestPermissionsResult(int,%20java.lang.String[],%20int[])>
pub fn PreferenceFragment::on_request_permissions_result(
  self : PreferenceFragment,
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
pub fn PreferenceFragment::should_show_request_permission_rationale(
  self : PreferenceFragment,
  permission : String,
) -> Bool {
  self.as_fragment().should_show_request_permission_rationale(permission)
}

///|
/// Returns the LayoutInflater used to inflate Views of this Fragment.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onGetLayoutInflater(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PreferenceFragment::on_get_layout_inflater(
  self : PreferenceFragment,
  saved_instance_state : T,
) -> @AndroidView.LayoutInflater? {
  self.as_fragment().on_get_layout_inflater(saved_instance_state)
}

///|
/// Returns the cached LayoutInflater used to inflate Views of this Fragment.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getLayoutInflater()>
pub fn PreferenceFragment::layout_inflater(
  self : PreferenceFragment,
) -> @AndroidView.LayoutInflater? {
  self.as_fragment().layout_inflater()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onInflate(android.util.AttributeSet,%20android.os.Bundle)>
pub fn[T0 : @AndroidUtil.IsAttributeSet, T1 : @AndroidOs.IsBundle] PreferenceFragment::on_inflate(
  self : PreferenceFragment,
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
] PreferenceFragment::on_inflate_context_attribute_set_bundle(
  self : PreferenceFragment,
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
  T0 : @AndroidApp.IsActivity,
  T1 : @AndroidUtil.IsAttributeSet,
  T2 : @AndroidOs.IsBundle,
] PreferenceFragment::on_inflate_activity_attribute_set_bundle(
  self : PreferenceFragment,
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
pub fn[T : @AndroidApp.IsFragment] PreferenceFragment::on_attach_fragment(
  self : PreferenceFragment,
  child_fragment : T,
) -> Unit {
  self.as_fragment().on_attach_fragment(child_fragment)
}

///|
/// Called when a fragment is first attached to its context.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onAttach(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] PreferenceFragment::on_attach_context(
  self : PreferenceFragment,
  context : T,
) -> Unit {
  self.as_fragment().on_attach_context(context)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onAttach(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] PreferenceFragment::on_attach(
  self : PreferenceFragment,
  activity : T,
) -> Unit {
  self.as_fragment().on_attach(activity)
}

///|
/// Called when a fragment loads an animation.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onCreateAnimator(int,%20boolean,%20int)>
pub fn PreferenceFragment::on_create_animator(
  self : PreferenceFragment,
  transit : Int32,
  enter : Bool,
  next_anim : Int32,
) -> @AndroidAnimation.Animator? {
  self.as_fragment().on_create_animator(transit, enter, next_anim)
}

///|
/// Get the root view for the fragment's layout (the one returned by `#onCreateView`), if provided.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getView()>
pub fn PreferenceFragment::view(
  self : PreferenceFragment,
) -> @AndroidView.View? {
  self.as_fragment().view()
}

///|
/// Called when the fragment's activity has been created and this fragment's view hierarchy instantiated.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onActivityCreated(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PreferenceFragment::on_activity_created(
  self : PreferenceFragment,
  saved_instance_state : T?,
) -> Unit {
  self.as_fragment().on_activity_created(saved_instance_state)
}

///|
/// Called when all saved state has been restored into the view hierarchy of the fragment.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onViewStateRestored(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PreferenceFragment::on_view_state_restored(
  self : PreferenceFragment,
  saved_instance_state : T,
) -> Unit {
  self.as_fragment().on_view_state_restored(saved_instance_state)
}

///|
/// Called when the fragment is visible to the user and actively running.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onResume()>
pub fn PreferenceFragment::on_resume(self : PreferenceFragment) -> Unit {
  self.as_fragment().on_resume()
}

///|
/// Called when the Fragment's activity changes from fullscreen mode to multi-window mode and visa-versa.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onMultiWindowModeChanged(boolean,%20android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] PreferenceFragment::on_multi_window_mode_changed_configuration(
  self : PreferenceFragment,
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
pub fn PreferenceFragment::on_multi_window_mode_changed(
  self : PreferenceFragment,
  is_in_multi_window_mode : Bool,
) -> Unit {
  self.as_fragment().on_multi_window_mode_changed(is_in_multi_window_mode)
}

///|
/// Called by the system when the activity changes to and from picture-in-picture mode.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onPictureInPictureModeChanged(boolean,%20android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] PreferenceFragment::on_picture_in_picture_mode_changed_configuration(
  self : PreferenceFragment,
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
pub fn PreferenceFragment::on_picture_in_picture_mode_changed(
  self : PreferenceFragment,
  is_in_picture_in_picture_mode : Bool,
) -> Unit {
  self
  .as_fragment()
  .on_picture_in_picture_mode_changed(is_in_picture_in_picture_mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] PreferenceFragment::on_configuration_changed(
  self : PreferenceFragment,
  new_config : T,
) -> Unit {
  self.as_fragment().on_configuration_changed(new_config)
}

///|
/// Called when the Fragment is no longer resumed.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onPause()>
pub fn PreferenceFragment::on_pause(self : PreferenceFragment) -> Unit {
  self.as_fragment().on_pause()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onLowMemory()>
pub fn PreferenceFragment::on_low_memory(self : PreferenceFragment) -> Unit {
  self.as_fragment().on_low_memory()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onTrimMemory(int)>
pub fn PreferenceFragment::on_trim_memory(
  self : PreferenceFragment,
  level : Int32,
) -> Unit {
  self.as_fragment().on_trim_memory(level)
}

///|
/// Called when the fragment is no longer in use.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onDestroy()>
pub fn PreferenceFragment::on_destroy(self : PreferenceFragment) -> Unit {
  self.as_fragment().on_destroy()
}

///|
/// Called when the fragment is no longer attached to its activity.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onDetach()>
pub fn PreferenceFragment::on_detach(self : PreferenceFragment) -> Unit {
  self.as_fragment().on_detach()
}

///|
/// Initialize the contents of the Activity's standard options menu.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onCreateOptionsMenu(android.view.Menu,%20android.view.MenuInflater)>
pub fn[T0 : @AndroidView.IsMenu, T1 : @AndroidView.IsMenuInflater] PreferenceFragment::on_create_options_menu(
  self : PreferenceFragment,
  menu : T0,
  inflater : T1,
) -> Unit {
  self.as_fragment().on_create_options_menu(menu, inflater)
}

///|
/// Prepare the Screen's standard options menu to be displayed.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onPrepareOptionsMenu(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] PreferenceFragment::on_prepare_options_menu(
  self : PreferenceFragment,
  menu : T,
) -> Unit {
  self.as_fragment().on_prepare_options_menu(menu)
}

///|
/// Called when this fragment's option menu items are no longer being included in the overall options menu.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onDestroyOptionsMenu()>
pub fn PreferenceFragment::on_destroy_options_menu(
  self : PreferenceFragment,
) -> Unit {
  self.as_fragment().on_destroy_options_menu()
}

///|
/// This hook is called whenever an item in your options menu is selected.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onOptionsItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] PreferenceFragment::on_options_item_selected(
  self : PreferenceFragment,
  item : T,
) -> Bool {
  self.as_fragment().on_options_item_selected(item)
}

///|
/// This hook is called whenever the options menu is being closed (either by the user canceling the menu with the back/menu button, or when an item is selected).
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onOptionsMenuClosed(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] PreferenceFragment::on_options_menu_closed(
  self : PreferenceFragment,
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
] PreferenceFragment::on_create_context_menu(
  self : PreferenceFragment,
  menu : T0,
  v : T1,
  menu_info : T2,
) -> Unit {
  self.as_fragment().on_create_context_menu(menu, v, menu_info)
}

///|
/// Registers a context menu to be shown for the given view (multiple views can show the context menu).
/// Docs: <https://developer.android.com/reference/android/app/Fragment#registerForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] PreferenceFragment::register_for_context_menu(
  self : PreferenceFragment,
  view : T,
) -> Unit {
  self.as_fragment().register_for_context_menu(view)
}

///|
/// Prevents a context menu to be shown for the given view.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#unregisterForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] PreferenceFragment::unregister_for_context_menu(
  self : PreferenceFragment,
  view : T,
) -> Unit {
  self.as_fragment().unregister_for_context_menu(view)
}

///|
/// This hook is called whenever an item in a context menu is selected.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onContextItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] PreferenceFragment::on_context_item_selected(
  self : PreferenceFragment,
  item : T,
) -> Bool {
  self.as_fragment().on_context_item_selected(item)
}

///|
/// When custom transitions are used with Fragments, the enter transition callback is called when this Fragment is attached or detached when not popping the back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setEnterSharedElementCallback(android.app.SharedElementCallback)>
pub fn[T : @AndroidApp.IsSharedElementCallback] PreferenceFragment::set_enter_shared_element_callback(
  self : PreferenceFragment,
  callback : T,
) -> Unit {
  self.as_fragment().set_enter_shared_element_callback(callback)
}

///|
/// When custom transitions are used with Fragments, the exit transition callback is called when this Fragment is attached or detached when popping the back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setExitSharedElementCallback(android.app.SharedElementCallback)>
pub fn[T : @AndroidApp.IsSharedElementCallback] PreferenceFragment::set_exit_shared_element_callback(
  self : PreferenceFragment,
  callback : T,
) -> Unit {
  self.as_fragment().set_exit_shared_element_callback(callback)
}

///|
/// Sets the Transition that will be used to move Views into the initial scene.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setEnterTransition(android.transition.Transition)>
pub fn[T : @AndroidTransition.IsTransition] PreferenceFragment::set_enter_transition(
  self : PreferenceFragment,
  transition : T,
) -> Unit {
  self.as_fragment().set_enter_transition(transition)
}

///|
/// Returns the Transition that will be used to move Views into the initial scene.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getEnterTransition()>
pub fn PreferenceFragment::enter_transition(
  self : PreferenceFragment,
) -> @AndroidTransition.Transition? {
  self.as_fragment().enter_transition()
}

///|
/// Sets the Transition that will be used to move Views out of the scene when the Fragment is preparing to be removed, hidden, or detached because of popping the back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setReturnTransition(android.transition.Transition)>
pub fn[T : @AndroidTransition.IsTransition] PreferenceFragment::set_return_transition(
  self : PreferenceFragment,
  transition : T,
) -> Unit {
  self.as_fragment().set_return_transition(transition)
}

///|
/// Returns the Transition that will be used to move Views out of the scene when the Fragment is preparing to be removed, hidden, or detached because of popping the back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getReturnTransition()>
pub fn PreferenceFragment::return_transition(
  self : PreferenceFragment,
) -> @AndroidTransition.Transition? {
  self.as_fragment().return_transition()
}

///|
/// Sets the Transition that will be used to move Views out of the scene when the fragment is removed, hidden, or detached when not popping the back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setExitTransition(android.transition.Transition)>
pub fn[T : @AndroidTransition.IsTransition] PreferenceFragment::set_exit_transition(
  self : PreferenceFragment,
  transition : T,
) -> Unit {
  self.as_fragment().set_exit_transition(transition)
}

///|
/// Returns the Transition that will be used to move Views out of the scene when the fragment is removed, hidden, or detached when not popping the back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getExitTransition()>
pub fn PreferenceFragment::exit_transition(
  self : PreferenceFragment,
) -> @AndroidTransition.Transition? {
  self.as_fragment().exit_transition()
}

///|
/// Sets the Transition that will be used to move Views in to the scene when returning due to popping a back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setReenterTransition(android.transition.Transition)>
pub fn[T : @AndroidTransition.IsTransition] PreferenceFragment::set_reenter_transition(
  self : PreferenceFragment,
  transition : T,
) -> Unit {
  self.as_fragment().set_reenter_transition(transition)
}

///|
/// Returns the Transition that will be used to move Views in to the scene when returning due to popping a back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getReenterTransition()>
pub fn PreferenceFragment::reenter_transition(
  self : PreferenceFragment,
) -> @AndroidTransition.Transition? {
  self.as_fragment().reenter_transition()
}

///|
/// Sets the Transition that will be used for shared elements transferred into the content Scene.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setSharedElementEnterTransition(android.transition.Transition)>
pub fn[T : @AndroidTransition.IsTransition] PreferenceFragment::set_shared_element_enter_transition(
  self : PreferenceFragment,
  transition : T,
) -> Unit {
  self.as_fragment().set_shared_element_enter_transition(transition)
}

///|
/// Returns the Transition that will be used for shared elements transferred into the content Scene.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getSharedElementEnterTransition()>
pub fn PreferenceFragment::shared_element_enter_transition(
  self : PreferenceFragment,
) -> @AndroidTransition.Transition? {
  self.as_fragment().shared_element_enter_transition()
}

///|
/// Sets the Transition that will be used for shared elements transferred back during a pop of the back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setSharedElementReturnTransition(android.transition.Transition)>
pub fn[T : @AndroidTransition.IsTransition] PreferenceFragment::set_shared_element_return_transition(
  self : PreferenceFragment,
  transition : T,
) -> Unit {
  self.as_fragment().set_shared_element_return_transition(transition)
}

///|
/// Return the Transition that will be used for shared elements transferred back during a pop of the back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getSharedElementReturnTransition()>
pub fn PreferenceFragment::shared_element_return_transition(
  self : PreferenceFragment,
) -> @AndroidTransition.Transition? {
  self.as_fragment().shared_element_return_transition()
}

///|
/// Sets whether the exit transition and enter transition overlap or not.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setAllowEnterTransitionOverlap(boolean)>
pub fn PreferenceFragment::set_allow_enter_transition_overlap(
  self : PreferenceFragment,
  allow : Bool,
) -> Unit {
  self.as_fragment().set_allow_enter_transition_overlap(allow)
}

///|
/// Returns whether the exit transition and enter transition overlap or not.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getAllowEnterTransitionOverlap()>
pub fn PreferenceFragment::allow_enter_transition_overlap(
  self : PreferenceFragment,
) -> Bool {
  self.as_fragment().allow_enter_transition_overlap()
}

///|
/// Sets whether the return transition and reenter transition overlap or not.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setAllowReturnTransitionOverlap(boolean)>
pub fn PreferenceFragment::set_allow_return_transition_overlap(
  self : PreferenceFragment,
  allow : Bool,
) -> Unit {
  self.as_fragment().set_allow_return_transition_overlap(allow)
}

///|
/// Returns whether the return transition and reenter transition overlap or not.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getAllowReturnTransitionOverlap()>
pub fn PreferenceFragment::allow_return_transition_overlap(
  self : PreferenceFragment,
) -> Bool {
  self.as_fragment().allow_return_transition_overlap()
}

///|
/// Postpone the entering Fragment transition until `#startPostponedEnterTransition()` or `FragmentManager#executePendingTransactions()` has been called.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#postponeEnterTransition()>
pub fn PreferenceFragment::postpone_enter_transition(
  self : PreferenceFragment,
) -> Unit {
  self.as_fragment().postpone_enter_transition()
}

///|
/// Begin postponed transitions after `#postponeEnterTransition()` was called.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#startPostponedEnterTransition()>
pub fn PreferenceFragment::start_postponed_enter_transition(
  self : PreferenceFragment,
) -> Unit {
  self.as_fragment().start_postponed_enter_transition()
}

///|
/// Print the Fragments's state into the given stream.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#dump(java.lang.String,%20java.io.FileDescriptor,%20java.io.PrintWriter,%20java.lang.String[])>
pub fn[T1 : @JavaIo.IsFileDescriptor, T2 : @JavaIo.IsPrintWriter] PreferenceFragment::dump(
  self : PreferenceFragment,
  prefix : String,
  fd : T1,
  writer : T2,
  args_ : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  self.as_fragment().dump(prefix, fd, writer, args_)
}
