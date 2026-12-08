///|
/// Docs: <https://developer.android.com/reference/androidx/preference/EditTextPreferenceDialogFragment>
/// java: androidx.preference.EditTextPreferenceDialogFragment
pub struct EditTextPreferenceDialogFragment(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EditTextPreferenceDialogFragment with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EditTextPreferenceDialogFragment with fn from_jobject(
  obj,
) {
  EditTextPreferenceDialogFragment(obj)
}

///|
pub impl @JniRuntime.JavaObject for EditTextPreferenceDialogFragment with fn static_class_name() {
  Some(b"androidx/preference/EditTextPreferenceDialogFragment")
}

///|
pub impl Eq for EditTextPreferenceDialogFragment with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EditTextPreferenceDialogFragment with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EditTextPreferenceDialogFragment with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EditTextPreferenceDialogFragment with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EditTextPreferenceDialogFragment with Eq::{equal, not_equal}

///|
pub extend EditTextPreferenceDialogFragment with Hash::{hash_combine, hash}

///|
pub extend EditTextPreferenceDialogFragment with Show::{output, to_string}

///|
pub impl @debug.Debug for EditTextPreferenceDialogFragment with fn to_repr(self) {
  @debug.Repr::opaque_(
    "EditTextPreferenceDialogFragment",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EditTextPreferenceDialogFragment with @debug.Debug::{to_repr}

///|
pub(open) trait IsEditTextPreferenceDialogFragment {
  fn as_edit_text_preference_dialog_fragment(Self) -> EditTextPreferenceDialogFragment
}

///|
pub impl IsEditTextPreferenceDialogFragment for EditTextPreferenceDialogFragment with fn as_edit_text_preference_dialog_fragment(
  self,
) {
  self
}

///|
pub extend EditTextPreferenceDialogFragment with IsEditTextPreferenceDialogFragment::{
  as_edit_text_preference_dialog_fragment,
}

///|
pub impl @AndroidApp.IsDialogFragment for EditTextPreferenceDialogFragment with fn as_dialog_fragment(
  self,
) {
  @AndroidApp.DialogFragment::from_jobject(self.0)
}

///|
pub extend EditTextPreferenceDialogFragment with @AndroidApp.IsDialogFragment::{
  as_dialog_fragment,
}

///|
pub impl @AndroidApp.IsFragment for EditTextPreferenceDialogFragment with fn as_fragment(
  self,
) {
  @AndroidApp.Fragment::from_jobject(self.0)
}

///|
pub extend EditTextPreferenceDialogFragment with @AndroidApp.IsFragment::{
  as_fragment,
}

///|
pub impl @AndroidContent.IsComponentCallbacks for EditTextPreferenceDialogFragment with fn as_component_callbacks(
  self,
) {
  @AndroidContent.ComponentCallbacks::from_jobject(self.0)
}

///|
pub extend EditTextPreferenceDialogFragment with @AndroidContent.IsComponentCallbacks::{
  as_component_callbacks,
}

///|
pub impl @AndroidContent.IsComponentCallbacks2 for EditTextPreferenceDialogFragment with fn as_component_callbacks2(
  self,
) {
  @AndroidContent.ComponentCallbacks2::from_jobject(self.0)
}

///|
pub extend EditTextPreferenceDialogFragment with @AndroidContent.IsComponentCallbacks2::{
  as_component_callbacks2,
}

///|
pub impl @AndroidContent.IsDialogInterface_OnCancelListener for EditTextPreferenceDialogFragment with fn as_dialog_interface_on_cancel_listener(
  self,
) {
  @AndroidContent.DialogInterface_OnCancelListener::from_jobject(self.0)
}

///|
pub extend EditTextPreferenceDialogFragment with @AndroidContent.IsDialogInterface_OnCancelListener::{
  as_dialog_interface_on_cancel_listener,
}

///|
pub impl @AndroidContent.IsDialogInterface_OnClickListener for EditTextPreferenceDialogFragment with fn as_dialog_interface_on_click_listener(
  self,
) {
  @AndroidContent.DialogInterface_OnClickListener::from_jobject(self.0)
}

///|
pub extend EditTextPreferenceDialogFragment with @AndroidContent.IsDialogInterface_OnClickListener::{
  as_dialog_interface_on_click_listener,
}

///|
pub impl @AndroidContent.IsDialogInterface_OnDismissListener for EditTextPreferenceDialogFragment with fn as_dialog_interface_on_dismiss_listener(
  self,
) {
  @AndroidContent.DialogInterface_OnDismissListener::from_jobject(self.0)
}

///|
pub extend EditTextPreferenceDialogFragment with @AndroidContent.IsDialogInterface_OnDismissListener::{
  as_dialog_interface_on_dismiss_listener,
}

///|
pub impl @AndroidView.IsView_OnCreateContextMenuListener for EditTextPreferenceDialogFragment with fn as_view_on_create_context_menu_listener(
  self,
) {
  @AndroidView.View_OnCreateContextMenuListener::from_jobject(self.0)
}

///|
pub extend EditTextPreferenceDialogFragment with @AndroidView.IsView_OnCreateContextMenuListener::{
  as_view_on_create_context_menu_listener,
}

///|
pub impl IsPreferenceDialogFragment for EditTextPreferenceDialogFragment with fn as_preference_dialog_fragment(
  self,
) {
  PreferenceDialogFragment::from_jobject(self.0)
}

///|
pub extend EditTextPreferenceDialogFragment with IsPreferenceDialogFragment::{
  as_preference_dialog_fragment,
}

///|
pub impl @JavaLang.IsObject for EditTextPreferenceDialogFragment with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EditTextPreferenceDialogFragment with @JavaLang.IsObject::{as_object}

///|
let m_edit_text_preference_dialog_fragment__need_input_method : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/EditTextPreferenceDialogFragment", b"needInputMethod", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/EditTextPreferenceDialogFragment#needInputMethod()>
pub fn EditTextPreferenceDialogFragment::need_input_method(
  self : EditTextPreferenceDialogFragment,
) -> Bool {
  let value = m_edit_text_preference_dialog_fragment__need_input_method.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_edit_text_preference_dialog_fragment__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/EditTextPreferenceDialogFragment", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/EditTextPreferenceDialogFragment#EditTextPreferenceDialogFragment()>
pub fn EditTextPreferenceDialogFragment::new() -> EditTextPreferenceDialogFragment {
  let made = m_edit_text_preference_dialog_fragment__new.invoke_new_0()
  match made {
    Some(obj) => EditTextPreferenceDialogFragment::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      EditTextPreferenceDialogFragment::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_edit_text_preference_dialog_fragment__new_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/EditTextPreferenceDialogFragment", b"newInstance", b"(Ljava/lang/String;)Landroidx/preference/EditTextPreferenceDialogFragment;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/EditTextPreferenceDialogFragment#newInstance(java.lang.String)>
pub fn EditTextPreferenceDialogFragment::new_instance(
  key : String,
) -> EditTextPreferenceDialogFragment {
  let args = m_edit_text_preference_dialog_fragment__new_instance.borrow_args(1)
  args.set_string(0, key)
  let value = m_edit_text_preference_dialog_fragment__new_instance.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_edit_text_preference_dialog_fragment__new_instance.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      EditTextPreferenceDialogFragment::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => EditTextPreferenceDialogFragment::from_jobject(obj)
  }
}

///|
let m_edit_text_preference_dialog_fragment__on_bind_dialog_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/EditTextPreferenceDialogFragment", b"onBindDialogView", b"(Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/EditTextPreferenceDialogFragment#onBindDialogView(android.view.View)>
pub fn[T : @AndroidView.IsView] EditTextPreferenceDialogFragment::on_bind_dialog_view(
  self : EditTextPreferenceDialogFragment,
  view : T,
) -> Unit {
  m_edit_text_preference_dialog_fragment__on_bind_dialog_view.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_edit_text_preference_dialog_fragment__on_create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/EditTextPreferenceDialogFragment", b"onCreate", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/EditTextPreferenceDialogFragment#onCreate(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] EditTextPreferenceDialogFragment::on_create(
  self : EditTextPreferenceDialogFragment,
  saved_instance_state : T?,
) -> Unit {
  let held0 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_edit_text_preference_dialog_fragment__on_create.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_edit_text_preference_dialog_fragment__on_dialog_closed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/EditTextPreferenceDialogFragment", b"onDialogClosed", b"(Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/EditTextPreferenceDialogFragment#onDialogClosed(boolean)>
pub fn EditTextPreferenceDialogFragment::on_dialog_closed(
  self : EditTextPreferenceDialogFragment,
  positive_result : Bool,
) -> Unit {
  m_edit_text_preference_dialog_fragment__on_dialog_closed.invoke_void_bool(
    self.0,
    positive_result,
  )
}

///|
let m_edit_text_preference_dialog_fragment__on_save_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/EditTextPreferenceDialogFragment", b"onSaveInstanceState",
  b"(Landroid/os/Bundle;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/EditTextPreferenceDialogFragment#onSaveInstanceState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] EditTextPreferenceDialogFragment::on_save_instance_state(
  self : EditTextPreferenceDialogFragment,
  out_state : T,
) -> Unit {
  m_edit_text_preference_dialog_fragment__on_save_instance_state.invoke_void_obj(
    self.0,
    out_state.as_bundle().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] EditTextPreferenceDialogFragment::cast(
  obj : T,
) -> EditTextPreferenceDialogFragment? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceDialogFragment#onCreateDialog(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] EditTextPreferenceDialogFragment::on_create_dialog(
  self : EditTextPreferenceDialogFragment,
  saved_instance_state : T?,
) -> @AndroidApp.Dialog {
  self.as_preference_dialog_fragment().on_create_dialog(saved_instance_state)
}

///|
/// Get the preference that requested this dialog.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceDialogFragment#getPreference()>
pub fn EditTextPreferenceDialogFragment::preference(
  self : EditTextPreferenceDialogFragment,
) -> DialogPreference? {
  self.as_preference_dialog_fragment().preference()
}

///|
/// Prepares the dialog builder to be shown when the preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceDialogFragment#onPrepareDialogBuilder(android.app.AlertDialog.Builder)>
pub fn[T : @AndroidApp.IsAlertDialog_Builder] EditTextPreferenceDialogFragment::on_prepare_dialog_builder(
  self : EditTextPreferenceDialogFragment,
  builder : T,
) -> Unit {
  self.as_preference_dialog_fragment().on_prepare_dialog_builder(builder)
}

///|
/// Creates the content view for the dialog (if a custom content view is required).
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceDialogFragment#onCreateDialogView(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] EditTextPreferenceDialogFragment::on_create_dialog_view(
  self : EditTextPreferenceDialogFragment,
  context : T,
) -> @AndroidView.View? {
  self.as_preference_dialog_fragment().on_create_dialog_view(context)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceDialogFragment#onClick(android.content.DialogInterface,%20int)>
pub fn[T : @AndroidContent.IsDialogInterface] EditTextPreferenceDialogFragment::on_click(
  self : EditTextPreferenceDialogFragment,
  dialog : T,
  which : Int32,
) -> Unit {
  self.as_preference_dialog_fragment().on_click(dialog, which)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceDialogFragment#onDismiss(android.content.DialogInterface)>
pub fn[T : @AndroidContent.IsDialogInterface] EditTextPreferenceDialogFragment::on_dismiss(
  self : EditTextPreferenceDialogFragment,
  dialog : T,
) -> Unit {
  self.as_preference_dialog_fragment().on_dismiss(dialog)
}

///|
/// Call to customize the basic appearance and behavior of the fragment's dialog.
/// Docs: <https://developer.android.com/reference/android/app/DialogFragment#setStyle(int,%20int)>
pub fn EditTextPreferenceDialogFragment::set_style(
  self : EditTextPreferenceDialogFragment,
  style : Int32,
  theme : Int32,
) -> Unit {
  self.as_dialog_fragment().set_style(style, theme)
}

///|
/// Display the dialog, adding the fragment to the given FragmentManager.
/// Docs: <https://developer.android.com/reference/android/app/DialogFragment#show(android.app.FragmentManager,%20java.lang.String)>
pub fn[T : @AndroidApp.IsFragmentManager] EditTextPreferenceDialogFragment::show(
  self : EditTextPreferenceDialogFragment,
  manager : T,
  tag : String,
) -> Unit {
  self.as_dialog_fragment().show(manager, tag)
}

///|
/// Display the dialog, adding the fragment using an existing transaction and then committing the transaction.
/// Docs: <https://developer.android.com/reference/android/app/DialogFragment#show(android.app.FragmentTransaction,%20java.lang.String)>
pub fn[T : @AndroidApp.IsFragmentTransaction] EditTextPreferenceDialogFragment::show_fragment_transaction_string(
  self : EditTextPreferenceDialogFragment,
  transaction : T,
  tag : String,
) -> Int32 {
  self.as_dialog_fragment().show_fragment_transaction_string(transaction, tag)
}

///|
/// Dismiss the fragment and its dialog.
/// Docs: <https://developer.android.com/reference/android/app/DialogFragment#dismiss()>
pub fn EditTextPreferenceDialogFragment::dismiss(
  self : EditTextPreferenceDialogFragment,
) -> Unit {
  self.as_dialog_fragment().dismiss()
}

///|
/// Version of `#dismiss()` that uses `FragmentTransaction#commitAllowingStateLoss()` FragmentTransaction.commitAllowingStateLoss()}.
/// Docs: <https://developer.android.com/reference/android/app/DialogFragment#dismissAllowingStateLoss()>
pub fn EditTextPreferenceDialogFragment::dismiss_allowing_state_loss(
  self : EditTextPreferenceDialogFragment,
) -> Unit {
  self.as_dialog_fragment().dismiss_allowing_state_loss()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/DialogFragment#getDialog()>
pub fn EditTextPreferenceDialogFragment::dialog(
  self : EditTextPreferenceDialogFragment,
) -> @AndroidApp.Dialog? {
  self.as_dialog_fragment().dialog()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/DialogFragment#getTheme()>
pub fn EditTextPreferenceDialogFragment::theme(
  self : EditTextPreferenceDialogFragment,
) -> Int32 {
  self.as_dialog_fragment().theme()
}

///|
/// Control whether the shown Dialog is cancelable.
/// Docs: <https://developer.android.com/reference/android/app/DialogFragment#setCancelable(boolean)>
pub fn EditTextPreferenceDialogFragment::set_cancelable(
  self : EditTextPreferenceDialogFragment,
  cancelable : Bool,
) -> Unit {
  self.as_dialog_fragment().set_cancelable(cancelable)
}

///|
/// Return the current value of `#setCancelable(boolean)`.
/// Docs: <https://developer.android.com/reference/android/app/DialogFragment#isCancelable()>
pub fn EditTextPreferenceDialogFragment::is_cancelable(
  self : EditTextPreferenceDialogFragment,
) -> Bool {
  self.as_dialog_fragment().is_cancelable()
}

///|
/// Controls whether this fragment should be shown in a dialog.
/// Docs: <https://developer.android.com/reference/android/app/DialogFragment#setShowsDialog(boolean)>
pub fn EditTextPreferenceDialogFragment::set_shows_dialog(
  self : EditTextPreferenceDialogFragment,
  shows_dialog : Bool,
) -> Unit {
  self.as_dialog_fragment().set_shows_dialog(shows_dialog)
}

///|
/// Return the current value of `#setShowsDialog(boolean)`.
/// Docs: <https://developer.android.com/reference/android/app/DialogFragment#getShowsDialog()>
pub fn EditTextPreferenceDialogFragment::shows_dialog(
  self : EditTextPreferenceDialogFragment,
) -> Bool {
  self.as_dialog_fragment().shows_dialog()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/DialogFragment#onAttach(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] EditTextPreferenceDialogFragment::on_attach_context(
  self : EditTextPreferenceDialogFragment,
  context : T,
) -> Unit {
  self.as_dialog_fragment().on_attach_context(context)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/DialogFragment#onDetach()>
pub fn EditTextPreferenceDialogFragment::on_detach(
  self : EditTextPreferenceDialogFragment,
) -> Unit {
  self.as_dialog_fragment().on_detach()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/DialogFragment#onGetLayoutInflater(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] EditTextPreferenceDialogFragment::on_get_layout_inflater(
  self : EditTextPreferenceDialogFragment,
  saved_instance_state : T,
) -> @AndroidView.LayoutInflater? {
  self.as_dialog_fragment().on_get_layout_inflater(saved_instance_state)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/DialogFragment#onCancel(android.content.DialogInterface)>
pub fn[T : @AndroidContent.IsDialogInterface] EditTextPreferenceDialogFragment::on_cancel(
  self : EditTextPreferenceDialogFragment,
  dialog : T,
) -> Unit {
  self.as_dialog_fragment().on_cancel(dialog)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/DialogFragment#onActivityCreated(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] EditTextPreferenceDialogFragment::on_activity_created(
  self : EditTextPreferenceDialogFragment,
  saved_instance_state : T,
) -> Unit {
  self.as_dialog_fragment().on_activity_created(saved_instance_state)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/DialogFragment#onStart()>
pub fn EditTextPreferenceDialogFragment::on_start(
  self : EditTextPreferenceDialogFragment,
) -> Unit {
  self.as_dialog_fragment().on_start()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/DialogFragment#onStop()>
pub fn EditTextPreferenceDialogFragment::on_stop(
  self : EditTextPreferenceDialogFragment,
) -> Unit {
  self.as_dialog_fragment().on_stop()
}

///|
/// Remove dialog.
/// Docs: <https://developer.android.com/reference/android/app/DialogFragment#onDestroyView()>
pub fn EditTextPreferenceDialogFragment::on_destroy_view(
  self : EditTextPreferenceDialogFragment,
) -> Unit {
  self.as_dialog_fragment().on_destroy_view()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/DialogFragment#dump(java.lang.String,%20java.io.FileDescriptor,%20java.io.PrintWriter,%20java.lang.String[])>
pub fn[T1 : @JavaIo.IsFileDescriptor, T2 : @JavaIo.IsPrintWriter] EditTextPreferenceDialogFragment::dump(
  self : EditTextPreferenceDialogFragment,
  prefix : String,
  fd : T1,
  writer : T2,
  args_ : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  self.as_dialog_fragment().dump(prefix, fd, writer, args_)
}

///|
/// Subclasses can not override equals().
/// Docs: <https://developer.android.com/reference/android/app/Fragment#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] EditTextPreferenceDialogFragment::equals(
  self : EditTextPreferenceDialogFragment,
  o : T?,
) -> Bool {
  self.as_fragment().equals(o)
}

///|
/// Subclasses can not override hashCode().
/// Docs: <https://developer.android.com/reference/android/app/Fragment#hashCode()>
pub fn EditTextPreferenceDialogFragment::hash_code(
  self : EditTextPreferenceDialogFragment,
) -> Int32 {
  self.as_fragment().hash_code()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Fragment#toString()>
pub fn EditTextPreferenceDialogFragment::to_string_(
  self : EditTextPreferenceDialogFragment,
) -> String? {
  self.as_fragment().to_string_()
}

///|
/// Return the identifier this fragment is known by.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getId()>
pub fn EditTextPreferenceDialogFragment::id(
  self : EditTextPreferenceDialogFragment,
) -> Int32 {
  self.as_fragment().id()
}

///|
/// Get the tag name of the fragment, if specified.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getTag()>
pub fn EditTextPreferenceDialogFragment::tag(
  self : EditTextPreferenceDialogFragment,
) -> String? {
  self.as_fragment().tag()
}

///|
/// Supply the construction arguments for this fragment.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setArguments(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] EditTextPreferenceDialogFragment::set_arguments(
  self : EditTextPreferenceDialogFragment,
  args_ : T,
) -> Unit {
  self.as_fragment().set_arguments(args_)
}

///|
/// Return the arguments supplied to `#setArguments`, if any.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getArguments()>
pub fn EditTextPreferenceDialogFragment::arguments(
  self : EditTextPreferenceDialogFragment,
) -> @AndroidOs.Bundle? {
  self.as_fragment().arguments()
}

///|
/// Returns true if this fragment is added and its state has already been saved by its host.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#isStateSaved()>
pub fn EditTextPreferenceDialogFragment::is_state_saved(
  self : EditTextPreferenceDialogFragment,
) -> Bool {
  self.as_fragment().is_state_saved()
}

///|
/// Set the initial saved state that this Fragment should restore itself from when first being constructed, as returned by `FragmentManager#saveFragmentInstanceState(Fragment)` FragmentManager.saveFragmentInstanceState}.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setInitialSavedState(android.app.Fragment.SavedState)>
pub fn[T : @AndroidApp.IsFragment_SavedState] EditTextPreferenceDialogFragment::set_initial_saved_state(
  self : EditTextPreferenceDialogFragment,
  state : T,
) -> Unit {
  self.as_fragment().set_initial_saved_state(state)
}

///|
/// Optional target for this fragment.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setTargetFragment(android.app.Fragment,%20int)>
pub fn[T : @AndroidApp.IsFragment] EditTextPreferenceDialogFragment::set_target_fragment(
  self : EditTextPreferenceDialogFragment,
  fragment : T,
  request_code : Int32,
) -> Unit {
  self.as_fragment().set_target_fragment(fragment, request_code)
}

///|
/// Return the target fragment set by `#setTargetFragment`.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getTargetFragment()>
pub fn EditTextPreferenceDialogFragment::target_fragment(
  self : EditTextPreferenceDialogFragment,
) -> @AndroidApp.Fragment? {
  self.as_fragment().target_fragment()
}

///|
/// Return the target request code set by `#setTargetFragment`.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getTargetRequestCode()>
pub fn EditTextPreferenceDialogFragment::target_request_code(
  self : EditTextPreferenceDialogFragment,
) -> Int32 {
  self.as_fragment().target_request_code()
}

///|
/// Return the `Context` this fragment is currently associated with.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getContext()>
pub fn EditTextPreferenceDialogFragment::context(
  self : EditTextPreferenceDialogFragment,
) -> @AndroidContent.Context? {
  self.as_fragment().context()
}

///|
/// Return the Activity this fragment is currently associated with.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getActivity()>
pub fn EditTextPreferenceDialogFragment::activity(
  self : EditTextPreferenceDialogFragment,
) -> @AndroidApp.Activity? {
  self.as_fragment().activity()
}

///|
/// Return the host object of this fragment.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getHost()>
pub fn EditTextPreferenceDialogFragment::host(
  self : EditTextPreferenceDialogFragment,
) -> @JavaLang.Object? {
  self.as_fragment().host()
}

///|
/// Return getActivity().getResources().
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getResources()>
pub fn EditTextPreferenceDialogFragment::resources(
  self : EditTextPreferenceDialogFragment,
) -> @AndroidContentRes.Resources? {
  self.as_fragment().resources()
}

///|
/// Return a localized, styled CharSequence from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getText(int)>
pub fn EditTextPreferenceDialogFragment::get_text(
  self : EditTextPreferenceDialogFragment,
  res_id : Int32,
) -> @JavaLang.CharSequence? {
  self.as_fragment().get_text(res_id)
}

///|
/// Return a localized string from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getString(int)>
pub fn EditTextPreferenceDialogFragment::get_string(
  self : EditTextPreferenceDialogFragment,
  res_id : Int32,
) -> String? {
  self.as_fragment().get_string(res_id)
}

///|
/// Return a localized formatted string from the application's package's default string table, substituting the format arguments as defined in `java.util.Formatter` and `java.lang.String#format`.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getString(int,%20java.lang.Object[])>
pub fn EditTextPreferenceDialogFragment::get_string_array_object(
  self : EditTextPreferenceDialogFragment,
  res_id : Int32,
  format_args : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> String? {
  self.as_fragment().get_string_array_object(res_id, format_args)
}

///|
/// Return the FragmentManager for interacting with fragments associated with this fragment's activity.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getFragmentManager()>
pub fn EditTextPreferenceDialogFragment::fragment_manager(
  self : EditTextPreferenceDialogFragment,
) -> @AndroidApp.FragmentManager? {
  self.as_fragment().fragment_manager()
}

///|
/// Return a private FragmentManager for placing and managing Fragments inside of this Fragment.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getChildFragmentManager()>
pub fn EditTextPreferenceDialogFragment::child_fragment_manager(
  self : EditTextPreferenceDialogFragment,
) -> @AndroidApp.FragmentManager? {
  self.as_fragment().child_fragment_manager()
}

///|
/// Returns the parent Fragment containing this Fragment.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getParentFragment()>
pub fn EditTextPreferenceDialogFragment::parent_fragment(
  self : EditTextPreferenceDialogFragment,
) -> @AndroidApp.Fragment? {
  self.as_fragment().parent_fragment()
}

///|
/// Return true if the fragment is currently added to its activity.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#isAdded()>
pub fn EditTextPreferenceDialogFragment::is_added(
  self : EditTextPreferenceDialogFragment,
) -> Bool {
  self.as_fragment().is_added()
}

///|
/// Return true if the fragment has been explicitly detached from the UI.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#isDetached()>
pub fn EditTextPreferenceDialogFragment::is_detached(
  self : EditTextPreferenceDialogFragment,
) -> Bool {
  self.as_fragment().is_detached()
}

///|
/// Return true if this fragment is currently being removed from its activity.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#isRemoving()>
pub fn EditTextPreferenceDialogFragment::is_removing(
  self : EditTextPreferenceDialogFragment,
) -> Bool {
  self.as_fragment().is_removing()
}

///|
/// Return true if the layout is included as part of an activity view hierarchy via the &lt;fragment&gt; tag.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#isInLayout()>
pub fn EditTextPreferenceDialogFragment::is_in_layout(
  self : EditTextPreferenceDialogFragment,
) -> Bool {
  self.as_fragment().is_in_layout()
}

///|
/// Return true if the fragment is in the resumed state.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#isResumed()>
pub fn EditTextPreferenceDialogFragment::is_resumed(
  self : EditTextPreferenceDialogFragment,
) -> Bool {
  self.as_fragment().is_resumed()
}

///|
/// Return true if the fragment is currently visible to the user.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#isVisible()>
pub fn EditTextPreferenceDialogFragment::is_visible(
  self : EditTextPreferenceDialogFragment,
) -> Bool {
  self.as_fragment().is_visible()
}

///|
/// Return true if the fragment has been hidden.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#isHidden()>
pub fn EditTextPreferenceDialogFragment::is_hidden(
  self : EditTextPreferenceDialogFragment,
) -> Bool {
  self.as_fragment().is_hidden()
}

///|
/// Called when the hidden state (as returned by `#isHidden()` of the fragment has changed.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onHiddenChanged(boolean)>
pub fn EditTextPreferenceDialogFragment::on_hidden_changed(
  self : EditTextPreferenceDialogFragment,
  hidden : Bool,
) -> Unit {
  self.as_fragment().on_hidden_changed(hidden)
}

///|
/// Control whether a fragment instance is retained across Activity re-creation (such as from a configuration change).
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setRetainInstance(boolean)>
pub fn EditTextPreferenceDialogFragment::set_retain_instance(
  self : EditTextPreferenceDialogFragment,
  retain : Bool,
) -> Unit {
  self.as_fragment().set_retain_instance(retain)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getRetainInstance()>
pub fn EditTextPreferenceDialogFragment::retain_instance(
  self : EditTextPreferenceDialogFragment,
) -> Bool {
  self.as_fragment().retain_instance()
}

///|
/// Report that this fragment would like to participate in populating the options menu by receiving a call to `#onCreateOptionsMenu` and related methods.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setHasOptionsMenu(boolean)>
pub fn EditTextPreferenceDialogFragment::set_has_options_menu(
  self : EditTextPreferenceDialogFragment,
  has_menu : Bool,
) -> Unit {
  self.as_fragment().set_has_options_menu(has_menu)
}

///|
/// Set a hint for whether this fragment's menu should be visible.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setMenuVisibility(boolean)>
pub fn EditTextPreferenceDialogFragment::set_menu_visibility(
  self : EditTextPreferenceDialogFragment,
  menu_visible : Bool,
) -> Unit {
  self.as_fragment().set_menu_visibility(menu_visible)
}

///|
/// Set a hint to the system about whether this fragment's UI is currently visible to the user.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setUserVisibleHint(boolean)>
pub fn EditTextPreferenceDialogFragment::set_user_visible_hint(
  self : EditTextPreferenceDialogFragment,
  is_visible_to_user : Bool,
) -> Unit {
  self.as_fragment().set_user_visible_hint(is_visible_to_user)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getUserVisibleHint()>
pub fn EditTextPreferenceDialogFragment::user_visible_hint(
  self : EditTextPreferenceDialogFragment,
) -> Bool {
  self.as_fragment().user_visible_hint()
}

///|
/// Return the LoaderManager for this fragment, creating it if needed.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getLoaderManager()>
pub fn EditTextPreferenceDialogFragment::loader_manager(
  self : EditTextPreferenceDialogFragment,
) -> @AndroidApp.LoaderManager? {
  self.as_fragment().loader_manager()
}

///|
/// Call `Activity#startActivity(Intent)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#startActivity(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] EditTextPreferenceDialogFragment::start_activity(
  self : EditTextPreferenceDialogFragment,
  intent : T,
) -> Unit {
  self.as_fragment().start_activity(intent)
}

///|
/// Call `Activity#startActivity(Intent, Bundle)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#startActivity(android.content.Intent,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsBundle] EditTextPreferenceDialogFragment::start_activity_bundle(
  self : EditTextPreferenceDialogFragment,
  intent : T0,
  options : T1,
) -> Unit {
  self.as_fragment().start_activity_bundle(intent, options)
}

///|
/// Call `Activity#startActivityForResult(Intent, int)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#startActivityForResult(android.content.Intent,%20int)>
pub fn[T : @AndroidContent.IsIntent] EditTextPreferenceDialogFragment::start_activity_for_result(
  self : EditTextPreferenceDialogFragment,
  intent : T,
  request_code : Int32,
) -> Unit {
  self.as_fragment().start_activity_for_result(intent, request_code)
}

///|
/// Call `Activity#startActivityForResult(Intent, int, Bundle)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#startActivityForResult(android.content.Intent,%20int,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @AndroidOs.IsBundle] EditTextPreferenceDialogFragment::start_activity_for_result_bundle(
  self : EditTextPreferenceDialogFragment,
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
] EditTextPreferenceDialogFragment::start_intent_sender_for_result(
  self : EditTextPreferenceDialogFragment,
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
pub fn[T : @AndroidContent.IsIntent] EditTextPreferenceDialogFragment::on_activity_result(
  self : EditTextPreferenceDialogFragment,
  request_code : Int32,
  result_code : Int32,
  data : T,
) -> Unit {
  self.as_fragment().on_activity_result(request_code, result_code, data)
}

///|
/// Requests permissions to be granted to this application.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#requestPermissions(java.lang.String[],%20int)>
pub fn EditTextPreferenceDialogFragment::request_permissions(
  self : EditTextPreferenceDialogFragment,
  permissions : @JniRuntime.JObjectArray[@JavaLang.JString],
  request_code : Int32,
) -> Unit {
  self.as_fragment().request_permissions(permissions, request_code)
}

///|
/// Callback for the result from requesting permissions.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onRequestPermissionsResult(int,%20java.lang.String[],%20int[])>
pub fn EditTextPreferenceDialogFragment::on_request_permissions_result(
  self : EditTextPreferenceDialogFragment,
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
pub fn EditTextPreferenceDialogFragment::should_show_request_permission_rationale(
  self : EditTextPreferenceDialogFragment,
  permission : String,
) -> Bool {
  self.as_fragment().should_show_request_permission_rationale(permission)
}

///|
/// Returns the cached LayoutInflater used to inflate Views of this Fragment.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getLayoutInflater()>
pub fn EditTextPreferenceDialogFragment::layout_inflater(
  self : EditTextPreferenceDialogFragment,
) -> @AndroidView.LayoutInflater? {
  self.as_fragment().layout_inflater()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onInflate(android.util.AttributeSet,%20android.os.Bundle)>
pub fn[T0 : @AndroidUtil.IsAttributeSet, T1 : @AndroidOs.IsBundle] EditTextPreferenceDialogFragment::on_inflate(
  self : EditTextPreferenceDialogFragment,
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
] EditTextPreferenceDialogFragment::on_inflate_context_attribute_set_bundle(
  self : EditTextPreferenceDialogFragment,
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
] EditTextPreferenceDialogFragment::on_inflate_activity_attribute_set_bundle(
  self : EditTextPreferenceDialogFragment,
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
pub fn[T : @AndroidApp.IsFragment] EditTextPreferenceDialogFragment::on_attach_fragment(
  self : EditTextPreferenceDialogFragment,
  child_fragment : T,
) -> Unit {
  self.as_fragment().on_attach_fragment(child_fragment)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onAttach(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] EditTextPreferenceDialogFragment::on_attach(
  self : EditTextPreferenceDialogFragment,
  activity : T,
) -> Unit {
  self.as_fragment().on_attach(activity)
}

///|
/// Called when a fragment loads an animation.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onCreateAnimator(int,%20boolean,%20int)>
pub fn EditTextPreferenceDialogFragment::on_create_animator(
  self : EditTextPreferenceDialogFragment,
  transit : Int32,
  enter : Bool,
  next_anim : Int32,
) -> @AndroidAnimation.Animator? {
  self.as_fragment().on_create_animator(transit, enter, next_anim)
}

///|
/// Called to have the fragment instantiate its user interface view.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onCreateView(android.view.LayoutInflater,%20android.view.ViewGroup,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidView.IsLayoutInflater,
  T1 : @AndroidView.IsViewGroup,
  T2 : @AndroidOs.IsBundle,
] EditTextPreferenceDialogFragment::on_create_view(
  self : EditTextPreferenceDialogFragment,
  inflater : T0,
  container : T1?,
  saved_instance_state : T2,
) -> @AndroidView.View? {
  self.as_fragment().on_create_view(inflater, container, saved_instance_state)
}

///|
/// Called immediately after `#onCreateView(LayoutInflater, ViewGroup, Bundle)` has returned, but before any saved state has been restored in to the view.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onViewCreated(android.view.View,%20android.os.Bundle)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidOs.IsBundle] EditTextPreferenceDialogFragment::on_view_created(
  self : EditTextPreferenceDialogFragment,
  view : T0,
  saved_instance_state : T1?,
) -> Unit {
  self.as_fragment().on_view_created(view, saved_instance_state)
}

///|
/// Get the root view for the fragment's layout (the one returned by `#onCreateView`), if provided.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getView()>
pub fn EditTextPreferenceDialogFragment::view(
  self : EditTextPreferenceDialogFragment,
) -> @AndroidView.View? {
  self.as_fragment().view()
}

///|
/// Called when all saved state has been restored into the view hierarchy of the fragment.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onViewStateRestored(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] EditTextPreferenceDialogFragment::on_view_state_restored(
  self : EditTextPreferenceDialogFragment,
  saved_instance_state : T,
) -> Unit {
  self.as_fragment().on_view_state_restored(saved_instance_state)
}

///|
/// Called when the fragment is visible to the user and actively running.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onResume()>
pub fn EditTextPreferenceDialogFragment::on_resume(
  self : EditTextPreferenceDialogFragment,
) -> Unit {
  self.as_fragment().on_resume()
}

///|
/// Called when the Fragment's activity changes from fullscreen mode to multi-window mode and visa-versa.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onMultiWindowModeChanged(boolean,%20android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] EditTextPreferenceDialogFragment::on_multi_window_mode_changed_configuration(
  self : EditTextPreferenceDialogFragment,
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
pub fn EditTextPreferenceDialogFragment::on_multi_window_mode_changed(
  self : EditTextPreferenceDialogFragment,
  is_in_multi_window_mode : Bool,
) -> Unit {
  self.as_fragment().on_multi_window_mode_changed(is_in_multi_window_mode)
}

///|
/// Called by the system when the activity changes to and from picture-in-picture mode.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onPictureInPictureModeChanged(boolean,%20android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] EditTextPreferenceDialogFragment::on_picture_in_picture_mode_changed_configuration(
  self : EditTextPreferenceDialogFragment,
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
pub fn EditTextPreferenceDialogFragment::on_picture_in_picture_mode_changed(
  self : EditTextPreferenceDialogFragment,
  is_in_picture_in_picture_mode : Bool,
) -> Unit {
  self
  .as_fragment()
  .on_picture_in_picture_mode_changed(is_in_picture_in_picture_mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] EditTextPreferenceDialogFragment::on_configuration_changed(
  self : EditTextPreferenceDialogFragment,
  new_config : T,
) -> Unit {
  self.as_fragment().on_configuration_changed(new_config)
}

///|
/// Called when the Fragment is no longer resumed.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onPause()>
pub fn EditTextPreferenceDialogFragment::on_pause(
  self : EditTextPreferenceDialogFragment,
) -> Unit {
  self.as_fragment().on_pause()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onLowMemory()>
pub fn EditTextPreferenceDialogFragment::on_low_memory(
  self : EditTextPreferenceDialogFragment,
) -> Unit {
  self.as_fragment().on_low_memory()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onTrimMemory(int)>
pub fn EditTextPreferenceDialogFragment::on_trim_memory(
  self : EditTextPreferenceDialogFragment,
  level : Int32,
) -> Unit {
  self.as_fragment().on_trim_memory(level)
}

///|
/// Called when the fragment is no longer in use.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onDestroy()>
pub fn EditTextPreferenceDialogFragment::on_destroy(
  self : EditTextPreferenceDialogFragment,
) -> Unit {
  self.as_fragment().on_destroy()
}

///|
/// Initialize the contents of the Activity's standard options menu.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onCreateOptionsMenu(android.view.Menu,%20android.view.MenuInflater)>
pub fn[T0 : @AndroidView.IsMenu, T1 : @AndroidView.IsMenuInflater] EditTextPreferenceDialogFragment::on_create_options_menu(
  self : EditTextPreferenceDialogFragment,
  menu : T0,
  inflater : T1,
) -> Unit {
  self.as_fragment().on_create_options_menu(menu, inflater)
}

///|
/// Prepare the Screen's standard options menu to be displayed.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onPrepareOptionsMenu(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] EditTextPreferenceDialogFragment::on_prepare_options_menu(
  self : EditTextPreferenceDialogFragment,
  menu : T,
) -> Unit {
  self.as_fragment().on_prepare_options_menu(menu)
}

///|
/// Called when this fragment's option menu items are no longer being included in the overall options menu.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onDestroyOptionsMenu()>
pub fn EditTextPreferenceDialogFragment::on_destroy_options_menu(
  self : EditTextPreferenceDialogFragment,
) -> Unit {
  self.as_fragment().on_destroy_options_menu()
}

///|
/// This hook is called whenever an item in your options menu is selected.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onOptionsItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] EditTextPreferenceDialogFragment::on_options_item_selected(
  self : EditTextPreferenceDialogFragment,
  item : T,
) -> Bool {
  self.as_fragment().on_options_item_selected(item)
}

///|
/// This hook is called whenever the options menu is being closed (either by the user canceling the menu with the back/menu button, or when an item is selected).
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onOptionsMenuClosed(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] EditTextPreferenceDialogFragment::on_options_menu_closed(
  self : EditTextPreferenceDialogFragment,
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
] EditTextPreferenceDialogFragment::on_create_context_menu(
  self : EditTextPreferenceDialogFragment,
  menu : T0,
  v : T1,
  menu_info : T2,
) -> Unit {
  self.as_fragment().on_create_context_menu(menu, v, menu_info)
}

///|
/// Registers a context menu to be shown for the given view (multiple views can show the context menu).
/// Docs: <https://developer.android.com/reference/android/app/Fragment#registerForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] EditTextPreferenceDialogFragment::register_for_context_menu(
  self : EditTextPreferenceDialogFragment,
  view : T,
) -> Unit {
  self.as_fragment().register_for_context_menu(view)
}

///|
/// Prevents a context menu to be shown for the given view.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#unregisterForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] EditTextPreferenceDialogFragment::unregister_for_context_menu(
  self : EditTextPreferenceDialogFragment,
  view : T,
) -> Unit {
  self.as_fragment().unregister_for_context_menu(view)
}

///|
/// This hook is called whenever an item in a context menu is selected.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#onContextItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] EditTextPreferenceDialogFragment::on_context_item_selected(
  self : EditTextPreferenceDialogFragment,
  item : T,
) -> Bool {
  self.as_fragment().on_context_item_selected(item)
}

///|
/// When custom transitions are used with Fragments, the enter transition callback is called when this Fragment is attached or detached when not popping the back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setEnterSharedElementCallback(android.app.SharedElementCallback)>
pub fn[T : @AndroidApp.IsSharedElementCallback] EditTextPreferenceDialogFragment::set_enter_shared_element_callback(
  self : EditTextPreferenceDialogFragment,
  callback : T,
) -> Unit {
  self.as_fragment().set_enter_shared_element_callback(callback)
}

///|
/// When custom transitions are used with Fragments, the exit transition callback is called when this Fragment is attached or detached when popping the back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setExitSharedElementCallback(android.app.SharedElementCallback)>
pub fn[T : @AndroidApp.IsSharedElementCallback] EditTextPreferenceDialogFragment::set_exit_shared_element_callback(
  self : EditTextPreferenceDialogFragment,
  callback : T,
) -> Unit {
  self.as_fragment().set_exit_shared_element_callback(callback)
}

///|
/// Sets the Transition that will be used to move Views into the initial scene.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setEnterTransition(android.transition.Transition)>
pub fn[T : @AndroidTransition.IsTransition] EditTextPreferenceDialogFragment::set_enter_transition(
  self : EditTextPreferenceDialogFragment,
  transition : T,
) -> Unit {
  self.as_fragment().set_enter_transition(transition)
}

///|
/// Returns the Transition that will be used to move Views into the initial scene.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getEnterTransition()>
pub fn EditTextPreferenceDialogFragment::enter_transition(
  self : EditTextPreferenceDialogFragment,
) -> @AndroidTransition.Transition? {
  self.as_fragment().enter_transition()
}

///|
/// Sets the Transition that will be used to move Views out of the scene when the Fragment is preparing to be removed, hidden, or detached because of popping the back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setReturnTransition(android.transition.Transition)>
pub fn[T : @AndroidTransition.IsTransition] EditTextPreferenceDialogFragment::set_return_transition(
  self : EditTextPreferenceDialogFragment,
  transition : T,
) -> Unit {
  self.as_fragment().set_return_transition(transition)
}

///|
/// Returns the Transition that will be used to move Views out of the scene when the Fragment is preparing to be removed, hidden, or detached because of popping the back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getReturnTransition()>
pub fn EditTextPreferenceDialogFragment::return_transition(
  self : EditTextPreferenceDialogFragment,
) -> @AndroidTransition.Transition? {
  self.as_fragment().return_transition()
}

///|
/// Sets the Transition that will be used to move Views out of the scene when the fragment is removed, hidden, or detached when not popping the back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setExitTransition(android.transition.Transition)>
pub fn[T : @AndroidTransition.IsTransition] EditTextPreferenceDialogFragment::set_exit_transition(
  self : EditTextPreferenceDialogFragment,
  transition : T,
) -> Unit {
  self.as_fragment().set_exit_transition(transition)
}

///|
/// Returns the Transition that will be used to move Views out of the scene when the fragment is removed, hidden, or detached when not popping the back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getExitTransition()>
pub fn EditTextPreferenceDialogFragment::exit_transition(
  self : EditTextPreferenceDialogFragment,
) -> @AndroidTransition.Transition? {
  self.as_fragment().exit_transition()
}

///|
/// Sets the Transition that will be used to move Views in to the scene when returning due to popping a back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setReenterTransition(android.transition.Transition)>
pub fn[T : @AndroidTransition.IsTransition] EditTextPreferenceDialogFragment::set_reenter_transition(
  self : EditTextPreferenceDialogFragment,
  transition : T,
) -> Unit {
  self.as_fragment().set_reenter_transition(transition)
}

///|
/// Returns the Transition that will be used to move Views in to the scene when returning due to popping a back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getReenterTransition()>
pub fn EditTextPreferenceDialogFragment::reenter_transition(
  self : EditTextPreferenceDialogFragment,
) -> @AndroidTransition.Transition? {
  self.as_fragment().reenter_transition()
}

///|
/// Sets the Transition that will be used for shared elements transferred into the content Scene.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setSharedElementEnterTransition(android.transition.Transition)>
pub fn[T : @AndroidTransition.IsTransition] EditTextPreferenceDialogFragment::set_shared_element_enter_transition(
  self : EditTextPreferenceDialogFragment,
  transition : T,
) -> Unit {
  self.as_fragment().set_shared_element_enter_transition(transition)
}

///|
/// Returns the Transition that will be used for shared elements transferred into the content Scene.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getSharedElementEnterTransition()>
pub fn EditTextPreferenceDialogFragment::shared_element_enter_transition(
  self : EditTextPreferenceDialogFragment,
) -> @AndroidTransition.Transition? {
  self.as_fragment().shared_element_enter_transition()
}

///|
/// Sets the Transition that will be used for shared elements transferred back during a pop of the back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setSharedElementReturnTransition(android.transition.Transition)>
pub fn[T : @AndroidTransition.IsTransition] EditTextPreferenceDialogFragment::set_shared_element_return_transition(
  self : EditTextPreferenceDialogFragment,
  transition : T,
) -> Unit {
  self.as_fragment().set_shared_element_return_transition(transition)
}

///|
/// Return the Transition that will be used for shared elements transferred back during a pop of the back stack.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getSharedElementReturnTransition()>
pub fn EditTextPreferenceDialogFragment::shared_element_return_transition(
  self : EditTextPreferenceDialogFragment,
) -> @AndroidTransition.Transition? {
  self.as_fragment().shared_element_return_transition()
}

///|
/// Sets whether the exit transition and enter transition overlap or not.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setAllowEnterTransitionOverlap(boolean)>
pub fn EditTextPreferenceDialogFragment::set_allow_enter_transition_overlap(
  self : EditTextPreferenceDialogFragment,
  allow : Bool,
) -> Unit {
  self.as_fragment().set_allow_enter_transition_overlap(allow)
}

///|
/// Returns whether the exit transition and enter transition overlap or not.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getAllowEnterTransitionOverlap()>
pub fn EditTextPreferenceDialogFragment::allow_enter_transition_overlap(
  self : EditTextPreferenceDialogFragment,
) -> Bool {
  self.as_fragment().allow_enter_transition_overlap()
}

///|
/// Sets whether the return transition and reenter transition overlap or not.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#setAllowReturnTransitionOverlap(boolean)>
pub fn EditTextPreferenceDialogFragment::set_allow_return_transition_overlap(
  self : EditTextPreferenceDialogFragment,
  allow : Bool,
) -> Unit {
  self.as_fragment().set_allow_return_transition_overlap(allow)
}

///|
/// Returns whether the return transition and reenter transition overlap or not.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#getAllowReturnTransitionOverlap()>
pub fn EditTextPreferenceDialogFragment::allow_return_transition_overlap(
  self : EditTextPreferenceDialogFragment,
) -> Bool {
  self.as_fragment().allow_return_transition_overlap()
}

///|
/// Postpone the entering Fragment transition until `#startPostponedEnterTransition()` or `FragmentManager#executePendingTransactions()` has been called.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#postponeEnterTransition()>
pub fn EditTextPreferenceDialogFragment::postpone_enter_transition(
  self : EditTextPreferenceDialogFragment,
) -> Unit {
  self.as_fragment().postpone_enter_transition()
}

///|
/// Begin postponed transitions after `#postponeEnterTransition()` was called.
/// Docs: <https://developer.android.com/reference/android/app/Fragment#startPostponedEnterTransition()>
pub fn EditTextPreferenceDialogFragment::start_postponed_enter_transition(
  self : EditTextPreferenceDialogFragment,
) -> Unit {
  self.as_fragment().start_postponed_enter_transition()
}
