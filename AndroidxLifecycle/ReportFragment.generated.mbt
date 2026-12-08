///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ReportFragment>
/// java: androidx.lifecycle.ReportFragment
pub struct ReportFragment(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ReportFragment with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ReportFragment with fn from_jobject(obj) {
  ReportFragment(obj)
}

///|
pub impl @JniRuntime.JavaObject for ReportFragment with fn static_class_name() {
  Some(b"androidx/lifecycle/ReportFragment")
}

///|
pub impl Eq for ReportFragment with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ReportFragment with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ReportFragment with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ReportFragment with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ReportFragment with Eq::{equal, not_equal}

///|
pub extend ReportFragment with Hash::{hash_combine, hash}

///|
pub extend ReportFragment with Show::{output, to_string}

///|
pub impl @debug.Debug for ReportFragment with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ReportFragment",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ReportFragment with @debug.Debug::{to_repr}

///|
pub(open) trait IsReportFragment {
  fn as_report_fragment(Self) -> ReportFragment
}

///|
pub impl IsReportFragment for ReportFragment with fn as_report_fragment(self) {
  self
}

///|
pub extend ReportFragment with IsReportFragment::{as_report_fragment}

///|
pub impl @AndroidApp.IsFragment for ReportFragment with fn as_fragment(self) {
  @AndroidApp.Fragment::from_jobject(self.0)
}

///|
pub extend ReportFragment with @AndroidApp.IsFragment::{as_fragment}

///|
pub impl @AndroidContent.IsComponentCallbacks for ReportFragment with fn as_component_callbacks(
  self,
) {
  @AndroidContent.ComponentCallbacks::from_jobject(self.0)
}

///|
pub extend ReportFragment with @AndroidContent.IsComponentCallbacks::{
  as_component_callbacks,
}

///|
pub impl @AndroidContent.IsComponentCallbacks2 for ReportFragment with fn as_component_callbacks2(
  self,
) {
  @AndroidContent.ComponentCallbacks2::from_jobject(self.0)
}

///|
pub extend ReportFragment with @AndroidContent.IsComponentCallbacks2::{
  as_component_callbacks2,
}

///|
pub impl @AndroidView.IsView_OnCreateContextMenuListener for ReportFragment with fn as_view_on_create_context_menu_listener(
  self,
) {
  @AndroidView.View_OnCreateContextMenuListener::from_jobject(self.0)
}

///|
pub extend ReportFragment with @AndroidView.IsView_OnCreateContextMenuListener::{
  as_view_on_create_context_menu_listener,
}

///|
pub impl @JavaLang.IsObject for ReportFragment with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ReportFragment with @JavaLang.IsObject::{as_object}

///|
let f_report_fragment__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/lifecycle/ReportFragment", b"Companion", b"Landroidx/lifecycle/ReportFragment$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ReportFragment#Companion>
pub fn ReportFragment::get_companion() -> ReportFragment_Companion {
  match f_report_fragment__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ReportFragment_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ReportFragment_Companion::from_jobject(obj)
  }
}

///|
let m_report_fragment__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ReportFragment", b"get", b"(Landroid/app/Activity;)Landroidx/lifecycle/ReportFragment;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ReportFragment#get(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] ReportFragment::get(
  receiver : T,
) -> ReportFragment {
  let value = m_report_fragment__get.invoke_static_obj_obj(
    receiver.as_activity().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ReportFragment::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ReportFragment::from_jobject(obj)
  }
}

///|
let m_report_fragment__inject_if_needed_in : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ReportFragment", b"injectIfNeededIn", b"(Landroid/app/Activity;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ReportFragment#injectIfNeededIn(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] ReportFragment::inject_if_needed_in(
  activity : T,
) -> Unit {
  m_report_fragment__inject_if_needed_in.invoke_static_void_obj(
    activity.as_activity().as_jobject(),
  )
}

///|
let m_report_fragment__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ReportFragment", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ReportFragment#ReportFragment()>
pub fn ReportFragment::new() -> ReportFragment {
  let made = m_report_fragment__new.invoke_new_0()
  match made {
    Some(obj) => ReportFragment::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ReportFragment::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_report_fragment__on_activity_created : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ReportFragment", b"onActivityCreated", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ReportFragment#onActivityCreated(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ReportFragment::on_activity_created(
  self : ReportFragment,
  saved_instance_state : T?,
) -> Unit {
  let held0 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_report_fragment__on_activity_created.invoke_void_obj(self.0, held0)
}

///|
let m_report_fragment__on_destroy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ReportFragment", b"onDestroy", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ReportFragment#onDestroy()>
pub fn ReportFragment::on_destroy(self : ReportFragment) -> Unit {
  m_report_fragment__on_destroy.invoke_void_0(self.0)
}

///|
let m_report_fragment__on_pause : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ReportFragment", b"onPause", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ReportFragment#onPause()>
pub fn ReportFragment::on_pause(self : ReportFragment) -> Unit {
  m_report_fragment__on_pause.invoke_void_0(self.0)
}

///|
let m_report_fragment__on_resume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ReportFragment", b"onResume", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ReportFragment#onResume()>
pub fn ReportFragment::on_resume(self : ReportFragment) -> Unit {
  m_report_fragment__on_resume.invoke_void_0(self.0)
}

///|
let m_report_fragment__on_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ReportFragment", b"onStart", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ReportFragment#onStart()>
pub fn ReportFragment::on_start(self : ReportFragment) -> Unit {
  m_report_fragment__on_start.invoke_void_0(self.0)
}

///|
let m_report_fragment__on_stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ReportFragment", b"onStop", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ReportFragment#onStop()>
pub fn ReportFragment::on_stop(self : ReportFragment) -> Unit {
  m_report_fragment__on_stop.invoke_void_0(self.0)
}

///|
let m_report_fragment__set_process_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ReportFragment", b"setProcessListener", b"(Landroidx/lifecycle/ReportFragment$ActivityInitializationListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ReportFragment#setProcessListener(androidx.lifecycle.ReportFragment.ActivityInitializationListener)>
pub fn[T : IsReportFragment_ActivityInitializationListener] ReportFragment::set_process_listener(
  self : ReportFragment,
  process_listener : T?,
) -> Unit {
  let held0 = match process_listener {
    None => @JniRuntime.null_object()
    Some(obj) =>
      obj.as_report_fragment_activity_initialization_listener().as_jobject()
  }
  m_report_fragment__set_process_listener.invoke_void_obj(self.0, held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] ReportFragment::cast(
  obj : T,
) -> ReportFragment? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Subclasses can not override equals().
/// Docs: <https://developer.android.com/reference/android/app/Fragment#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ReportFragment::equals(
  self : ReportFragment,
  o : T?,
) -> Bool {
  self.as_fragment().equals(o)
}

///|
/// Subclasses can not override hashCode().
/// Docs: <https://developer.android.com/reference/android/app/Fragment#hashCode()>
pub fn ReportFragment::hash_code(self : ReportFragment) -> Int32 {
  self.as_fragment().hash_code()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Fragment#toString()>
pub fn ReportFragment::to_string_(self : ReportFragment) -> String? {
  self.as_fragment().to_string_()
}

///|
/// Return the identifier this fragment is known by.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getId()>
pub fn ReportFragment::id(self : ReportFragment) -> Int32 {
  self.as_fragment().id()
}

///|
/// Get the tag name of the fragment, if specified.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getTag()>
pub fn ReportFragment::tag(self : ReportFragment) -> String? {
  self.as_fragment().tag()
}

///|
/// Supply the construction arguments for this fragment.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setArguments(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ReportFragment::set_arguments(
  self : ReportFragment,
  args_ : T,
) -> Unit {
  self.as_fragment().set_arguments(args_)
}

///|
/// Return the arguments supplied to `#setArguments`, if any.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getArguments()>
pub fn ReportFragment::arguments(self : ReportFragment) -> @AndroidOs.Bundle? {
  self.as_fragment().arguments()
}

///|
/// Returns true if this fragment is added and its state has already been saved by its host.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#isStateSaved()>
pub fn ReportFragment::is_state_saved(self : ReportFragment) -> Bool {
  self.as_fragment().is_state_saved()
}

///|
/// Set the initial saved state that this Fragment should restore itself from when first being constructed, as returned by `FragmentManager#saveFragmentInstanceState(Fragment)` FragmentManager.saveFragmentInstanceState}.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setInitialSavedState(android.app.Fragment.SavedState)>
pub fn[T : @AndroidApp.IsFragment_SavedState] ReportFragment::set_initial_saved_state(
  self : ReportFragment,
  state : T,
) -> Unit {
  self.as_fragment().set_initial_saved_state(state)
}

///|
/// Optional target for this fragment.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setTargetFragment(android.app.Fragment,%20int)>
pub fn[T : @AndroidApp.IsFragment] ReportFragment::set_target_fragment(
  self : ReportFragment,
  fragment : T,
  request_code : Int32,
) -> Unit {
  self.as_fragment().set_target_fragment(fragment, request_code)
}

///|
/// Return the target fragment set by `#setTargetFragment`.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getTargetFragment()>
pub fn ReportFragment::target_fragment(
  self : ReportFragment,
) -> @AndroidApp.Fragment? {
  self.as_fragment().target_fragment()
}

///|
/// Return the target request code set by `#setTargetFragment`.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getTargetRequestCode()>
pub fn ReportFragment::target_request_code(self : ReportFragment) -> Int32 {
  self.as_fragment().target_request_code()
}

///|
/// Return the `Context` this fragment is currently associated with.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getContext()>
pub fn ReportFragment::context(
  self : ReportFragment,
) -> @AndroidContent.Context? {
  self.as_fragment().context()
}

///|
/// Return the Activity this fragment is currently associated with.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getActivity()>
pub fn ReportFragment::activity(self : ReportFragment) -> @AndroidApp.Activity? {
  self.as_fragment().activity()
}

///|
/// Return the host object of this fragment.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getHost()>
pub fn ReportFragment::host(self : ReportFragment) -> @JavaLang.Object? {
  self.as_fragment().host()
}

///|
/// Return getActivity().getResources().
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getResources()>
pub fn ReportFragment::resources(
  self : ReportFragment,
) -> @AndroidContentRes.Resources? {
  self.as_fragment().resources()
}

///|
/// Return a localized, styled CharSequence from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getText(int)>
pub fn ReportFragment::get_text(
  self : ReportFragment,
  res_id : Int32,
) -> @JavaLang.CharSequence? {
  self.as_fragment().get_text(res_id)
}

///|
/// Return a localized string from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getString(int)>
pub fn ReportFragment::get_string(
  self : ReportFragment,
  res_id : Int32,
) -> String? {
  self.as_fragment().get_string(res_id)
}

///|
/// Return a localized formatted string from the application's package's default string table, substituting the format arguments as defined in `java.util.Formatter` and `java.lang.String#format`.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getString(int,%20java.lang.Object[])>
pub fn ReportFragment::get_string_array_object(
  self : ReportFragment,
  res_id : Int32,
  format_args : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> String? {
  self.as_fragment().get_string_array_object(res_id, format_args)
}

///|
/// Return the FragmentManager for interacting with fragments associated with this fragment's activity.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getFragmentManager()>
pub fn ReportFragment::fragment_manager(
  self : ReportFragment,
) -> @AndroidApp.FragmentManager? {
  self.as_fragment().fragment_manager()
}

///|
/// Return a private FragmentManager for placing and managing Fragments inside of this Fragment.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getChildFragmentManager()>
pub fn ReportFragment::child_fragment_manager(
  self : ReportFragment,
) -> @AndroidApp.FragmentManager? {
  self.as_fragment().child_fragment_manager()
}

///|
/// Returns the parent Fragment containing this Fragment.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getParentFragment()>
pub fn ReportFragment::parent_fragment(
  self : ReportFragment,
) -> @AndroidApp.Fragment? {
  self.as_fragment().parent_fragment()
}

///|
/// Return true if the fragment is currently added to its activity.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#isAdded()>
pub fn ReportFragment::is_added(self : ReportFragment) -> Bool {
  self.as_fragment().is_added()
}

///|
/// Return true if the fragment has been explicitly detached from the UI.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#isDetached()>
pub fn ReportFragment::is_detached(self : ReportFragment) -> Bool {
  self.as_fragment().is_detached()
}

///|
/// Return true if this fragment is currently being removed from its activity.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#isRemoving()>
pub fn ReportFragment::is_removing(self : ReportFragment) -> Bool {
  self.as_fragment().is_removing()
}

///|
/// Return true if the layout is included as part of an activity view hierarchy via the &lt;fragment&gt; tag.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#isInLayout()>
pub fn ReportFragment::is_in_layout(self : ReportFragment) -> Bool {
  self.as_fragment().is_in_layout()
}

///|
/// Return true if the fragment is in the resumed state.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#isResumed()>
pub fn ReportFragment::is_resumed(self : ReportFragment) -> Bool {
  self.as_fragment().is_resumed()
}

///|
/// Return true if the fragment is currently visible to the user.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#isVisible()>
pub fn ReportFragment::is_visible(self : ReportFragment) -> Bool {
  self.as_fragment().is_visible()
}

///|
/// Return true if the fragment has been hidden.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#isHidden()>
pub fn ReportFragment::is_hidden(self : ReportFragment) -> Bool {
  self.as_fragment().is_hidden()
}

///|
/// Called when the hidden state (as returned by `#isHidden()` of the fragment has changed.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onHiddenChanged(boolean)>
pub fn ReportFragment::on_hidden_changed(
  self : ReportFragment,
  hidden : Bool,
) -> Unit {
  self.as_fragment().on_hidden_changed(hidden)
}

///|
/// Control whether a fragment instance is retained across Activity re-creation (such as from a configuration change).
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setRetainInstance(boolean)>
pub fn ReportFragment::set_retain_instance(
  self : ReportFragment,
  retain : Bool,
) -> Unit {
  self.as_fragment().set_retain_instance(retain)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getRetainInstance()>
pub fn ReportFragment::retain_instance(self : ReportFragment) -> Bool {
  self.as_fragment().retain_instance()
}

///|
/// Report that this fragment would like to participate in populating the options menu by receiving a call to `#onCreateOptionsMenu` and related methods.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setHasOptionsMenu(boolean)>
pub fn ReportFragment::set_has_options_menu(
  self : ReportFragment,
  has_menu : Bool,
) -> Unit {
  self.as_fragment().set_has_options_menu(has_menu)
}

///|
/// Set a hint for whether this fragment's menu should be visible.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setMenuVisibility(boolean)>
pub fn ReportFragment::set_menu_visibility(
  self : ReportFragment,
  menu_visible : Bool,
) -> Unit {
  self.as_fragment().set_menu_visibility(menu_visible)
}

///|
/// Set a hint to the system about whether this fragment's UI is currently visible to the user.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setUserVisibleHint(boolean)>
pub fn ReportFragment::set_user_visible_hint(
  self : ReportFragment,
  is_visible_to_user : Bool,
) -> Unit {
  self.as_fragment().set_user_visible_hint(is_visible_to_user)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getUserVisibleHint()>
pub fn ReportFragment::user_visible_hint(self : ReportFragment) -> Bool {
  self.as_fragment().user_visible_hint()
}

///|
/// Return the LoaderManager for this fragment, creating it if needed.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getLoaderManager()>
pub fn ReportFragment::loader_manager(
  self : ReportFragment,
) -> @AndroidApp.LoaderManager? {
  self.as_fragment().loader_manager()
}

///|
/// Call `Activity#startActivity(Intent)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#startActivity(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ReportFragment::start_activity(
  self : ReportFragment,
  intent : T,
) -> Unit {
  self.as_fragment().start_activity(intent)
}

///|
/// Call `Activity#startActivity(Intent, Bundle)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#startActivity(android.content.Intent,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsBundle] ReportFragment::start_activity_bundle(
  self : ReportFragment,
  intent : T0,
  options : T1,
) -> Unit {
  self.as_fragment().start_activity_bundle(intent, options)
}

///|
/// Call `Activity#startActivityForResult(Intent, int)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#startActivityForResult(android.content.Intent,%20int)>
pub fn[T : @AndroidContent.IsIntent] ReportFragment::start_activity_for_result(
  self : ReportFragment,
  intent : T,
  request_code : Int32,
) -> Unit {
  self.as_fragment().start_activity_for_result(intent, request_code)
}

///|
/// Call `Activity#startActivityForResult(Intent, int, Bundle)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#startActivityForResult(android.content.Intent,%20int,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @AndroidOs.IsBundle] ReportFragment::start_activity_for_result_bundle(
  self : ReportFragment,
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
] ReportFragment::start_intent_sender_for_result(
  self : ReportFragment,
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
pub fn[T : @AndroidContent.IsIntent] ReportFragment::on_activity_result(
  self : ReportFragment,
  request_code : Int32,
  result_code : Int32,
  data : T,
) -> Unit {
  self.as_fragment().on_activity_result(request_code, result_code, data)
}

///|
/// Requests permissions to be granted to this application.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#requestPermissions(java.lang.String[],%20int)>
pub fn ReportFragment::request_permissions(
  self : ReportFragment,
  permissions : @JniRuntime.JObjectArray[@JavaLang.JString],
  request_code : Int32,
) -> Unit {
  self.as_fragment().request_permissions(permissions, request_code)
}

///|
/// Callback for the result from requesting permissions.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onRequestPermissionsResult(int,%20java.lang.String[],%20int[])>
pub fn ReportFragment::on_request_permissions_result(
  self : ReportFragment,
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
pub fn ReportFragment::should_show_request_permission_rationale(
  self : ReportFragment,
  permission : String,
) -> Bool {
  self.as_fragment().should_show_request_permission_rationale(permission)
}

///|
/// Returns the LayoutInflater used to inflate Views of this Fragment.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onGetLayoutInflater(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ReportFragment::on_get_layout_inflater(
  self : ReportFragment,
  saved_instance_state : T,
) -> @AndroidView.LayoutInflater? {
  self.as_fragment().on_get_layout_inflater(saved_instance_state)
}

///|
/// Returns the cached LayoutInflater used to inflate Views of this Fragment.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getLayoutInflater()>
pub fn ReportFragment::layout_inflater(
  self : ReportFragment,
) -> @AndroidView.LayoutInflater? {
  self.as_fragment().layout_inflater()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onInflate(android.util.AttributeSet,%20android.os.Bundle)>
pub fn[T0 : @AndroidUtil.IsAttributeSet, T1 : @AndroidOs.IsBundle] ReportFragment::on_inflate(
  self : ReportFragment,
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
] ReportFragment::on_inflate_context_attribute_set_bundle(
  self : ReportFragment,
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
] ReportFragment::on_inflate_activity_attribute_set_bundle(
  self : ReportFragment,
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
pub fn[T : @AndroidApp.IsFragment] ReportFragment::on_attach_fragment(
  self : ReportFragment,
  child_fragment : T,
) -> Unit {
  self.as_fragment().on_attach_fragment(child_fragment)
}

///|
/// Called when a fragment is first attached to its context.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onAttach(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] ReportFragment::on_attach_context(
  self : ReportFragment,
  context : T,
) -> Unit {
  self.as_fragment().on_attach_context(context)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onAttach(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] ReportFragment::on_attach(
  self : ReportFragment,
  activity : T,
) -> Unit {
  self.as_fragment().on_attach(activity)
}

///|
/// Called when a fragment loads an animation.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onCreateAnimator(int,%20boolean,%20int)>
pub fn ReportFragment::on_create_animator(
  self : ReportFragment,
  transit : Int32,
  enter : Bool,
  next_anim : Int32,
) -> @AndroidAnimation.Animator? {
  self.as_fragment().on_create_animator(transit, enter, next_anim)
}

///|
/// Called to do initial creation of a fragment.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onCreate(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ReportFragment::on_create(
  self : ReportFragment,
  saved_instance_state : T?,
) -> Unit {
  self.as_fragment().on_create(saved_instance_state)
}

///|
/// Called to have the fragment instantiate its user interface view.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onCreateView(android.view.LayoutInflater,%20android.view.ViewGroup,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidView.IsLayoutInflater,
  T1 : @AndroidView.IsViewGroup,
  T2 : @AndroidOs.IsBundle,
] ReportFragment::on_create_view(
  self : ReportFragment,
  inflater : T0,
  container : T1?,
  saved_instance_state : T2,
) -> @AndroidView.View? {
  self.as_fragment().on_create_view(inflater, container, saved_instance_state)
}

///|
/// Called immediately after `#onCreateView(LayoutInflater, ViewGroup, Bundle)` has returned, but before any saved state has been restored in to the view.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onViewCreated(android.view.View,%20android.os.Bundle)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidOs.IsBundle] ReportFragment::on_view_created(
  self : ReportFragment,
  view : T0,
  saved_instance_state : T1?,
) -> Unit {
  self.as_fragment().on_view_created(view, saved_instance_state)
}

///|
/// Get the root view for the fragment's layout (the one returned by `#onCreateView`), if provided.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getView()>
pub fn ReportFragment::view(self : ReportFragment) -> @AndroidView.View? {
  self.as_fragment().view()
}

///|
/// Called when all saved state has been restored into the view hierarchy of the fragment.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onViewStateRestored(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ReportFragment::on_view_state_restored(
  self : ReportFragment,
  saved_instance_state : T,
) -> Unit {
  self.as_fragment().on_view_state_restored(saved_instance_state)
}

///|
/// Called to ask the fragment to save its current dynamic state, so it can later be reconstructed in a new instance of its process is restarted.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onSaveInstanceState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ReportFragment::on_save_instance_state(
  self : ReportFragment,
  out_state : T,
) -> Unit {
  self.as_fragment().on_save_instance_state(out_state)
}

///|
/// Called when the Fragment's activity changes from fullscreen mode to multi-window mode and visa-versa.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onMultiWindowModeChanged(boolean,%20android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] ReportFragment::on_multi_window_mode_changed_configuration(
  self : ReportFragment,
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
pub fn ReportFragment::on_multi_window_mode_changed(
  self : ReportFragment,
  is_in_multi_window_mode : Bool,
) -> Unit {
  self.as_fragment().on_multi_window_mode_changed(is_in_multi_window_mode)
}

///|
/// Called by the system when the activity changes to and from picture-in-picture mode.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onPictureInPictureModeChanged(boolean,%20android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] ReportFragment::on_picture_in_picture_mode_changed_configuration(
  self : ReportFragment,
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
pub fn ReportFragment::on_picture_in_picture_mode_changed(
  self : ReportFragment,
  is_in_picture_in_picture_mode : Bool,
) -> Unit {
  self
  .as_fragment()
  .on_picture_in_picture_mode_changed(is_in_picture_in_picture_mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] ReportFragment::on_configuration_changed(
  self : ReportFragment,
  new_config : T,
) -> Unit {
  self.as_fragment().on_configuration_changed(new_config)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onLowMemory()>
pub fn ReportFragment::on_low_memory(self : ReportFragment) -> Unit {
  self.as_fragment().on_low_memory()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onTrimMemory(int)>
pub fn ReportFragment::on_trim_memory(
  self : ReportFragment,
  level : Int32,
) -> Unit {
  self.as_fragment().on_trim_memory(level)
}

///|
/// Called when the view previously created by `#onCreateView` has been detached from the fragment.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onDestroyView()>
pub fn ReportFragment::on_destroy_view(self : ReportFragment) -> Unit {
  self.as_fragment().on_destroy_view()
}

///|
/// Called when the fragment is no longer attached to its activity.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onDetach()>
pub fn ReportFragment::on_detach(self : ReportFragment) -> Unit {
  self.as_fragment().on_detach()
}

///|
/// Initialize the contents of the Activity's standard options menu.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onCreateOptionsMenu(android.view.Menu,%20android.view.MenuInflater)>
pub fn[T0 : @AndroidView.IsMenu, T1 : @AndroidView.IsMenuInflater] ReportFragment::on_create_options_menu(
  self : ReportFragment,
  menu : T0,
  inflater : T1,
) -> Unit {
  self.as_fragment().on_create_options_menu(menu, inflater)
}

///|
/// Prepare the Screen's standard options menu to be displayed.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onPrepareOptionsMenu(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] ReportFragment::on_prepare_options_menu(
  self : ReportFragment,
  menu : T,
) -> Unit {
  self.as_fragment().on_prepare_options_menu(menu)
}

///|
/// Called when this fragment's option menu items are no longer being included in the overall options menu.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onDestroyOptionsMenu()>
pub fn ReportFragment::on_destroy_options_menu(self : ReportFragment) -> Unit {
  self.as_fragment().on_destroy_options_menu()
}

///|
/// This hook is called whenever an item in your options menu is selected.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onOptionsItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] ReportFragment::on_options_item_selected(
  self : ReportFragment,
  item : T,
) -> Bool {
  self.as_fragment().on_options_item_selected(item)
}

///|
/// This hook is called whenever the options menu is being closed (either by the user canceling the menu with the back/menu button, or when an item is selected).
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onOptionsMenuClosed(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] ReportFragment::on_options_menu_closed(
  self : ReportFragment,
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
] ReportFragment::on_create_context_menu(
  self : ReportFragment,
  menu : T0,
  v : T1,
  menu_info : T2,
) -> Unit {
  self.as_fragment().on_create_context_menu(menu, v, menu_info)
}

///|
/// Registers a context menu to be shown for the given view (multiple views can show the context menu).
/// Docs: <https://developer.android.com/reference/android/app/Fragment#registerForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] ReportFragment::register_for_context_menu(
  self : ReportFragment,
  view : T,
) -> Unit {
  self.as_fragment().register_for_context_menu(view)
}

///|
/// Prevents a context menu to be shown for the given view.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#unregisterForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] ReportFragment::unregister_for_context_menu(
  self : ReportFragment,
  view : T,
) -> Unit {
  self.as_fragment().unregister_for_context_menu(view)
}

///|
/// This hook is called whenever an item in a context menu is selected.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onContextItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] ReportFragment::on_context_item_selected(
  self : ReportFragment,
  item : T,
) -> Bool {
  self.as_fragment().on_context_item_selected(item)
}

///|
/// When custom transitions are used with Fragments, the enter transition callback is called when this Fragment is attached or detached when not popping the back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setEnterSharedElementCallback(android.app.SharedElementCallback)>
pub fn[T : @AndroidApp.IsSharedElementCallback] ReportFragment::set_enter_shared_element_callback(
  self : ReportFragment,
  callback : T,
) -> Unit {
  self.as_fragment().set_enter_shared_element_callback(callback)
}

///|
/// When custom transitions are used with Fragments, the exit transition callback is called when this Fragment is attached or detached when popping the back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setExitSharedElementCallback(android.app.SharedElementCallback)>
pub fn[T : @AndroidApp.IsSharedElementCallback] ReportFragment::set_exit_shared_element_callback(
  self : ReportFragment,
  callback : T,
) -> Unit {
  self.as_fragment().set_exit_shared_element_callback(callback)
}

///|
/// Sets the Transition that will be used to move Views into the initial scene.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setEnterTransition(android.transition.Transition)>
pub fn[T : @AndroidTransition.IsTransition] ReportFragment::set_enter_transition(
  self : ReportFragment,
  transition : T,
) -> Unit {
  self.as_fragment().set_enter_transition(transition)
}

///|
/// Returns the Transition that will be used to move Views into the initial scene.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getEnterTransition()>
pub fn ReportFragment::enter_transition(
  self : ReportFragment,
) -> @AndroidTransition.Transition? {
  self.as_fragment().enter_transition()
}

///|
/// Sets the Transition that will be used to move Views out of the scene when the Fragment is preparing to be removed, hidden, or detached because of popping the back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setReturnTransition(android.transition.Transition)>
pub fn[T : @AndroidTransition.IsTransition] ReportFragment::set_return_transition(
  self : ReportFragment,
  transition : T,
) -> Unit {
  self.as_fragment().set_return_transition(transition)
}

///|
/// Returns the Transition that will be used to move Views out of the scene when the Fragment is preparing to be removed, hidden, or detached because of popping the back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getReturnTransition()>
pub fn ReportFragment::return_transition(
  self : ReportFragment,
) -> @AndroidTransition.Transition? {
  self.as_fragment().return_transition()
}

///|
/// Sets the Transition that will be used to move Views out of the scene when the fragment is removed, hidden, or detached when not popping the back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setExitTransition(android.transition.Transition)>
pub fn[T : @AndroidTransition.IsTransition] ReportFragment::set_exit_transition(
  self : ReportFragment,
  transition : T,
) -> Unit {
  self.as_fragment().set_exit_transition(transition)
}

///|
/// Returns the Transition that will be used to move Views out of the scene when the fragment is removed, hidden, or detached when not popping the back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getExitTransition()>
pub fn ReportFragment::exit_transition(
  self : ReportFragment,
) -> @AndroidTransition.Transition? {
  self.as_fragment().exit_transition()
}

///|
/// Sets the Transition that will be used to move Views in to the scene when returning due to popping a back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setReenterTransition(android.transition.Transition)>
pub fn[T : @AndroidTransition.IsTransition] ReportFragment::set_reenter_transition(
  self : ReportFragment,
  transition : T,
) -> Unit {
  self.as_fragment().set_reenter_transition(transition)
}

///|
/// Returns the Transition that will be used to move Views in to the scene when returning due to popping a back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getReenterTransition()>
pub fn ReportFragment::reenter_transition(
  self : ReportFragment,
) -> @AndroidTransition.Transition? {
  self.as_fragment().reenter_transition()
}

///|
/// Sets the Transition that will be used for shared elements transferred into the content Scene.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setSharedElementEnterTransition(android.transition.Transition)>
pub fn[T : @AndroidTransition.IsTransition] ReportFragment::set_shared_element_enter_transition(
  self : ReportFragment,
  transition : T,
) -> Unit {
  self.as_fragment().set_shared_element_enter_transition(transition)
}

///|
/// Returns the Transition that will be used for shared elements transferred into the content Scene.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getSharedElementEnterTransition()>
pub fn ReportFragment::shared_element_enter_transition(
  self : ReportFragment,
) -> @AndroidTransition.Transition? {
  self.as_fragment().shared_element_enter_transition()
}

///|
/// Sets the Transition that will be used for shared elements transferred back during a pop of the back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setSharedElementReturnTransition(android.transition.Transition)>
pub fn[T : @AndroidTransition.IsTransition] ReportFragment::set_shared_element_return_transition(
  self : ReportFragment,
  transition : T,
) -> Unit {
  self.as_fragment().set_shared_element_return_transition(transition)
}

///|
/// Return the Transition that will be used for shared elements transferred back during a pop of the back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getSharedElementReturnTransition()>
pub fn ReportFragment::shared_element_return_transition(
  self : ReportFragment,
) -> @AndroidTransition.Transition? {
  self.as_fragment().shared_element_return_transition()
}

///|
/// Sets whether the exit transition and enter transition overlap or not.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setAllowEnterTransitionOverlap(boolean)>
pub fn ReportFragment::set_allow_enter_transition_overlap(
  self : ReportFragment,
  allow : Bool,
) -> Unit {
  self.as_fragment().set_allow_enter_transition_overlap(allow)
}

///|
/// Returns whether the exit transition and enter transition overlap or not.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getAllowEnterTransitionOverlap()>
pub fn ReportFragment::allow_enter_transition_overlap(
  self : ReportFragment,
) -> Bool {
  self.as_fragment().allow_enter_transition_overlap()
}

///|
/// Sets whether the return transition and reenter transition overlap or not.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setAllowReturnTransitionOverlap(boolean)>
pub fn ReportFragment::set_allow_return_transition_overlap(
  self : ReportFragment,
  allow : Bool,
) -> Unit {
  self.as_fragment().set_allow_return_transition_overlap(allow)
}

///|
/// Returns whether the return transition and reenter transition overlap or not.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getAllowReturnTransitionOverlap()>
pub fn ReportFragment::allow_return_transition_overlap(
  self : ReportFragment,
) -> Bool {
  self.as_fragment().allow_return_transition_overlap()
}

///|
/// Postpone the entering Fragment transition until `#startPostponedEnterTransition()` or `FragmentManager#executePendingTransactions()` has been called.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#postponeEnterTransition()>
pub fn ReportFragment::postpone_enter_transition(self : ReportFragment) -> Unit {
  self.as_fragment().postpone_enter_transition()
}

///|
/// Begin postponed transitions after `#postponeEnterTransition()` was called.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#startPostponedEnterTransition()>
pub fn ReportFragment::start_postponed_enter_transition(
  self : ReportFragment,
) -> Unit {
  self.as_fragment().start_postponed_enter_transition()
}

///|
/// Print the Fragments's state into the given stream.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#dump(java.lang.String,%20java.io.FileDescriptor,%20java.io.PrintWriter,%20java.lang.String[])>
pub fn[T1 : @JavaIo.IsFileDescriptor, T2 : @JavaIo.IsPrintWriter] ReportFragment::dump(
  self : ReportFragment,
  prefix : String,
  fd : T1,
  writer : T2,
  args_ : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  self.as_fragment().dump(prefix, fd, writer, args_)
}
