///|
/// Docs: <https://developer.android.com/reference/androidx/preference/MultiSelectListPreferenceDialogFragmentCompat>
/// java: androidx.preference.MultiSelectListPreferenceDialogFragmentCompat
pub struct MultiSelectListPreferenceDialogFragmentCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MultiSelectListPreferenceDialogFragmentCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MultiSelectListPreferenceDialogFragmentCompat with fn from_jobject(
  obj,
) {
  MultiSelectListPreferenceDialogFragmentCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for MultiSelectListPreferenceDialogFragmentCompat with fn static_class_name() {
  Some(b"androidx/preference/MultiSelectListPreferenceDialogFragmentCompat")
}

///|
pub impl Eq for MultiSelectListPreferenceDialogFragmentCompat with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for MultiSelectListPreferenceDialogFragmentCompat with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MultiSelectListPreferenceDialogFragmentCompat with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MultiSelectListPreferenceDialogFragmentCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MultiSelectListPreferenceDialogFragmentCompat with Eq::{
  equal,
  not_equal,
}

///|
pub extend MultiSelectListPreferenceDialogFragmentCompat with Hash::{
  hash_combine,
  hash,
}

///|
pub extend MultiSelectListPreferenceDialogFragmentCompat with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for MultiSelectListPreferenceDialogFragmentCompat with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MultiSelectListPreferenceDialogFragmentCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MultiSelectListPreferenceDialogFragmentCompat with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsMultiSelectListPreferenceDialogFragmentCompat {
  fn as_multi_select_list_preference_dialog_fragment_compat(Self) -> MultiSelectListPreferenceDialogFragmentCompat
}

///|
pub impl IsMultiSelectListPreferenceDialogFragmentCompat for MultiSelectListPreferenceDialogFragmentCompat with fn as_multi_select_list_preference_dialog_fragment_compat(
  self,
) {
  self
}

///|
pub extend MultiSelectListPreferenceDialogFragmentCompat with IsMultiSelectListPreferenceDialogFragmentCompat::{
  as_multi_select_list_preference_dialog_fragment_compat,
}

///|
pub impl @AndroidContent.IsComponentCallbacks for MultiSelectListPreferenceDialogFragmentCompat with fn as_component_callbacks(
  self,
) {
  @AndroidContent.ComponentCallbacks::from_jobject(self.0)
}

///|
pub extend MultiSelectListPreferenceDialogFragmentCompat with @AndroidContent.IsComponentCallbacks::{
  as_component_callbacks,
}

///|
pub impl @AndroidContent.IsDialogInterface_OnCancelListener for MultiSelectListPreferenceDialogFragmentCompat with fn as_dialog_interface_on_cancel_listener(
  self,
) {
  @AndroidContent.DialogInterface_OnCancelListener::from_jobject(self.0)
}

///|
pub extend MultiSelectListPreferenceDialogFragmentCompat with @AndroidContent.IsDialogInterface_OnCancelListener::{
  as_dialog_interface_on_cancel_listener,
}

///|
pub impl @AndroidContent.IsDialogInterface_OnClickListener for MultiSelectListPreferenceDialogFragmentCompat with fn as_dialog_interface_on_click_listener(
  self,
) {
  @AndroidContent.DialogInterface_OnClickListener::from_jobject(self.0)
}

///|
pub extend MultiSelectListPreferenceDialogFragmentCompat with @AndroidContent.IsDialogInterface_OnClickListener::{
  as_dialog_interface_on_click_listener,
}

///|
pub impl @AndroidContent.IsDialogInterface_OnDismissListener for MultiSelectListPreferenceDialogFragmentCompat with fn as_dialog_interface_on_dismiss_listener(
  self,
) {
  @AndroidContent.DialogInterface_OnDismissListener::from_jobject(self.0)
}

///|
pub extend MultiSelectListPreferenceDialogFragmentCompat with @AndroidContent.IsDialogInterface_OnDismissListener::{
  as_dialog_interface_on_dismiss_listener,
}

///|
pub impl @AndroidView.IsView_OnCreateContextMenuListener for MultiSelectListPreferenceDialogFragmentCompat with fn as_view_on_create_context_menu_listener(
  self,
) {
  @AndroidView.View_OnCreateContextMenuListener::from_jobject(self.0)
}

///|
pub extend MultiSelectListPreferenceDialogFragmentCompat with @AndroidView.IsView_OnCreateContextMenuListener::{
  as_view_on_create_context_menu_listener,
}

///|
pub impl @AndroidxActivityContextaware.IsContextAware for MultiSelectListPreferenceDialogFragmentCompat with fn as_context_aware(
  self,
) {
  @AndroidxActivityContextaware.ContextAware::from_jobject(self.0)
}

///|
pub extend MultiSelectListPreferenceDialogFragmentCompat with @AndroidxActivityContextaware.IsContextAware::{
  as_context_aware,
}

///|
pub impl @AndroidxActivityResult.IsActivityResultCaller for MultiSelectListPreferenceDialogFragmentCompat with fn as_activity_result_caller(
  self,
) {
  @AndroidxActivityResult.ActivityResultCaller::from_jobject(self.0)
}

///|
pub extend MultiSelectListPreferenceDialogFragmentCompat with @AndroidxActivityResult.IsActivityResultCaller::{
  as_activity_result_caller,
}

///|
pub impl @AndroidxFragmentApp.IsDialogFragment for MultiSelectListPreferenceDialogFragmentCompat with fn as_dialog_fragment(
  self,
) {
  @AndroidxFragmentApp.DialogFragment::from_jobject(self.0)
}

///|
pub extend MultiSelectListPreferenceDialogFragmentCompat with @AndroidxFragmentApp.IsDialogFragment::{
  as_dialog_fragment,
}

///|
pub impl @AndroidxFragmentApp.IsFragment for MultiSelectListPreferenceDialogFragmentCompat with fn as_fragment(
  self,
) {
  @AndroidxFragmentApp.Fragment::from_jobject(self.0)
}

///|
pub extend MultiSelectListPreferenceDialogFragmentCompat with @AndroidxFragmentApp.IsFragment::{
  as_fragment,
}

///|
pub impl @AndroidxLifecycle.IsHasDefaultViewModelProviderFactory for MultiSelectListPreferenceDialogFragmentCompat with fn as_has_default_view_model_provider_factory(
  self,
) {
  @AndroidxLifecycle.HasDefaultViewModelProviderFactory::from_jobject(self.0)
}

///|
pub extend MultiSelectListPreferenceDialogFragmentCompat with @AndroidxLifecycle.IsHasDefaultViewModelProviderFactory::{
  as_has_default_view_model_provider_factory,
}

///|
pub impl @AndroidxLifecycle.IsLifecycleOwner for MultiSelectListPreferenceDialogFragmentCompat with fn as_lifecycle_owner(
  self,
) {
  @AndroidxLifecycle.LifecycleOwner::from_jobject(self.0)
}

///|
pub extend MultiSelectListPreferenceDialogFragmentCompat with @AndroidxLifecycle.IsLifecycleOwner::{
  as_lifecycle_owner,
}

///|
pub impl @AndroidxLifecycle.IsViewModelStoreOwner for MultiSelectListPreferenceDialogFragmentCompat with fn as_view_model_store_owner(
  self,
) {
  @AndroidxLifecycle.ViewModelStoreOwner::from_jobject(self.0)
}

///|
pub extend MultiSelectListPreferenceDialogFragmentCompat with @AndroidxLifecycle.IsViewModelStoreOwner::{
  as_view_model_store_owner,
}

///|
pub impl IsPreferenceDialogFragmentCompat for MultiSelectListPreferenceDialogFragmentCompat with fn as_preference_dialog_fragment_compat(
  self,
) {
  PreferenceDialogFragmentCompat::from_jobject(self.0)
}

///|
pub extend MultiSelectListPreferenceDialogFragmentCompat with IsPreferenceDialogFragmentCompat::{
  as_preference_dialog_fragment_compat,
}

///|
pub impl @AndroidxSavedstate.IsSavedStateRegistryOwner for MultiSelectListPreferenceDialogFragmentCompat with fn as_saved_state_registry_owner(
  self,
) {
  @AndroidxSavedstate.SavedStateRegistryOwner::from_jobject(self.0)
}

///|
pub extend MultiSelectListPreferenceDialogFragmentCompat with @AndroidxSavedstate.IsSavedStateRegistryOwner::{
  as_saved_state_registry_owner,
}

///|
pub impl @JavaLang.IsObject for MultiSelectListPreferenceDialogFragmentCompat with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MultiSelectListPreferenceDialogFragmentCompat with @JavaLang.IsObject::{
  as_object,
}

///|
let m_multi_select_list_preference_dialog_fragment_compat__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/MultiSelectListPreferenceDialogFragmentCompat", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/MultiSelectListPreferenceDialogFragmentCompat#MultiSelectListPreferenceDialogFragmentCompat()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::new() -> MultiSelectListPreferenceDialogFragmentCompat {
  let made = m_multi_select_list_preference_dialog_fragment_compat__new.invoke_new_0()
  match made {
    Some(obj) =>
      MultiSelectListPreferenceDialogFragmentCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MultiSelectListPreferenceDialogFragmentCompat::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_multi_select_list_preference_dialog_fragment_compat__new_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/MultiSelectListPreferenceDialogFragmentCompat", b"newInstance",
  b"(Ljava/lang/String;)Landroidx/preference/MultiSelectListPreferenceDialogFragmentCompat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/MultiSelectListPreferenceDialogFragmentCompat#newInstance(java.lang.String)>
pub fn MultiSelectListPreferenceDialogFragmentCompat::new_instance(
  key : String,
) -> MultiSelectListPreferenceDialogFragmentCompat {
  let args = m_multi_select_list_preference_dialog_fragment_compat__new_instance.borrow_args(
    1,
  )
  args.set_string(0, key)
  let value = m_multi_select_list_preference_dialog_fragment_compat__new_instance.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_multi_select_list_preference_dialog_fragment_compat__new_instance.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      MultiSelectListPreferenceDialogFragmentCompat::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      MultiSelectListPreferenceDialogFragmentCompat::from_jobject(obj)
  }
}

///|
let m_multi_select_list_preference_dialog_fragment_compat__on_create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/MultiSelectListPreferenceDialogFragmentCompat", b"onCreate",
  b"(Landroid/os/Bundle;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/MultiSelectListPreferenceDialogFragmentCompat#onCreate(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] MultiSelectListPreferenceDialogFragmentCompat::on_create(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  saved_instance_state : T?,
) -> Unit {
  let held0 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_multi_select_list_preference_dialog_fragment_compat__on_create.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_multi_select_list_preference_dialog_fragment_compat__on_dialog_closed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/MultiSelectListPreferenceDialogFragmentCompat", b"onDialogClosed",
  b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/MultiSelectListPreferenceDialogFragmentCompat#onDialogClosed(boolean)>
pub fn MultiSelectListPreferenceDialogFragmentCompat::on_dialog_closed(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  positive_result : Bool,
) -> Unit {
  m_multi_select_list_preference_dialog_fragment_compat__on_dialog_closed.invoke_void_bool(
    self.0,
    positive_result,
  )
}

///|
let m_multi_select_list_preference_dialog_fragment_compat__on_prepare_dialog_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/MultiSelectListPreferenceDialogFragmentCompat", b"onPrepareDialogBuilder",
  b"(Landroidx/appcompat/app/AlertDialog$Builder;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/MultiSelectListPreferenceDialogFragmentCompat#onPrepareDialogBuilder(androidx.appcompat.app.AlertDialog.Builder)>
pub fn[T : @AndroidxAppcompatApp.IsAlertDialog_Builder] MultiSelectListPreferenceDialogFragmentCompat::on_prepare_dialog_builder(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  builder : T,
) -> Unit {
  m_multi_select_list_preference_dialog_fragment_compat__on_prepare_dialog_builder.invoke_void_obj(
    self.0,
    builder.as_alert_dialog_builder().as_jobject(),
  )
}

///|
let m_multi_select_list_preference_dialog_fragment_compat__on_save_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/MultiSelectListPreferenceDialogFragmentCompat", b"onSaveInstanceState",
  b"(Landroid/os/Bundle;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/MultiSelectListPreferenceDialogFragmentCompat#onSaveInstanceState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] MultiSelectListPreferenceDialogFragmentCompat::on_save_instance_state(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  out_state : T,
) -> Unit {
  m_multi_select_list_preference_dialog_fragment_compat__on_save_instance_state.invoke_void_obj(
    self.0,
    out_state.as_bundle().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] MultiSelectListPreferenceDialogFragmentCompat::cast(
  obj : T,
) -> MultiSelectListPreferenceDialogFragmentCompat? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceDialogFragmentCompat#onCreateDialog(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] MultiSelectListPreferenceDialogFragmentCompat::on_create_dialog(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  saved_instance_state : T?,
) -> @AndroidApp.Dialog {
  self
  .as_preference_dialog_fragment_compat()
  .on_create_dialog(saved_instance_state)
}

///|
/// Get the preference that requested this dialog.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceDialogFragmentCompat#getPreference()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::preference(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> DialogPreference? {
  self.as_preference_dialog_fragment_compat().preference()
}

///|
/// Returns whether the preference needs to display a soft input method when the dialog is displayed.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceDialogFragmentCompat#needInputMethod()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::need_input_method(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> Bool {
  self.as_preference_dialog_fragment_compat().need_input_method()
}

///|
/// Uses to schedule showing soft input method when the dialog has an editor focused.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceDialogFragmentCompat#scheduleShowSoftInput()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::schedule_show_soft_input(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> Unit {
  self.as_preference_dialog_fragment_compat().schedule_show_soft_input()
}

///|
/// Creates the content view for the dialog (if a custom content view is required).
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceDialogFragmentCompat#onCreateDialogView(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] MultiSelectListPreferenceDialogFragmentCompat::on_create_dialog_view(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  context : T,
) -> @AndroidView.View? {
  self.as_preference_dialog_fragment_compat().on_create_dialog_view(context)
}

///|
/// Binds views in the content view of the dialog to data.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceDialogFragmentCompat#onBindDialogView(android.view.View)>
pub fn[T : @AndroidView.IsView] MultiSelectListPreferenceDialogFragmentCompat::on_bind_dialog_view(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  view : T,
) -> Unit {
  self.as_preference_dialog_fragment_compat().on_bind_dialog_view(view)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceDialogFragmentCompat#onClick(android.content.DialogInterface,%20int)>
pub fn[T : @AndroidContent.IsDialogInterface] MultiSelectListPreferenceDialogFragmentCompat::on_click(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  dialog : T,
  which : Int32,
) -> Unit {
  self.as_preference_dialog_fragment_compat().on_click(dialog, which)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceDialogFragmentCompat#onDismiss(android.content.DialogInterface)>
pub fn[T : @AndroidContent.IsDialogInterface] MultiSelectListPreferenceDialogFragmentCompat::on_dismiss(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  dialog : T,
) -> Unit {
  self.as_preference_dialog_fragment_compat().on_dismiss(dialog)
}

///|
/// Call to customize the basic appearance and behavior of the fragment's dialog.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#setStyle(int,%20int)>
pub fn MultiSelectListPreferenceDialogFragmentCompat::set_style(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  style : Int32,
  theme : Int32,
) -> Unit {
  self.as_dialog_fragment().set_style(style, theme)
}

///|
/// Display the dialog, adding the fragment to the given FragmentManager.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#show(androidx.fragment.app.FragmentManager,%20java.lang.String)>
pub fn[T : @AndroidxFragmentApp.IsFragmentManager] MultiSelectListPreferenceDialogFragmentCompat::show(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  manager : T,
  tag : String?,
) -> Unit {
  self.as_dialog_fragment().show(manager, tag)
}

///|
/// Display the dialog, adding the fragment using an existing transaction and then `FragmentTransaction#commit() committing` the transaction.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#show(androidx.fragment.app.FragmentTransaction,%20java.lang.String)>
pub fn[T : @AndroidxFragmentApp.IsFragmentTransaction] MultiSelectListPreferenceDialogFragmentCompat::show_fragment_transaction_string(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  transaction : T,
  tag : String?,
) -> Int32 {
  self.as_dialog_fragment().show_fragment_transaction_string(transaction, tag)
}

///|
/// Display the dialog, immediately adding the fragment to the given FragmentManager.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#showNow(androidx.fragment.app.FragmentManager,%20java.lang.String)>
pub fn[T : @AndroidxFragmentApp.IsFragmentManager] MultiSelectListPreferenceDialogFragmentCompat::show_now(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  manager : T,
  tag : String?,
) -> Unit {
  self.as_dialog_fragment().show_now(manager, tag)
}

///|
/// Dismiss the fragment and its dialog.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#dismiss()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::dismiss(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> Unit {
  self.as_dialog_fragment().dismiss()
}

///|
/// Version of `#dismiss()` that uses `FragmentTransaction#commitNow()`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#dismissNow()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::dismiss_now(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> Unit {
  self.as_dialog_fragment().dismiss_now()
}

///|
/// Version of `#dismiss()` that uses `FragmentTransaction#commitAllowingStateLoss()` FragmentTransaction.commitAllowingStateLoss()}.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#dismissAllowingStateLoss()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::dismiss_allowing_state_loss(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> Unit {
  self.as_dialog_fragment().dismiss_allowing_state_loss()
}

///|
/// Return the `Dialog` this fragment is currently controlling.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#getDialog()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::dialog(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> @AndroidApp.Dialog? {
  self.as_dialog_fragment().dialog()
}

///|
/// Return the `Dialog` this fragment is currently controlling.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#requireDialog()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::require_dialog(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> @AndroidApp.Dialog {
  self.as_dialog_fragment().require_dialog()
}

///|
/// Return the `ComponentDialog` this fragment is currently controlling.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#requireComponentDialog()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::require_component_dialog(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> @AndroidxActivity.ComponentDialog {
  self.as_dialog_fragment().require_component_dialog()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#getTheme()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::theme(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> Int32 {
  self.as_dialog_fragment().theme()
}

///|
/// Control whether the shown Dialog is cancelable.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#setCancelable(boolean)>
pub fn MultiSelectListPreferenceDialogFragmentCompat::set_cancelable(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  cancelable : Bool,
) -> Unit {
  self.as_dialog_fragment().set_cancelable(cancelable)
}

///|
/// Return the current value of `#setCancelable(boolean)`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#isCancelable()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::is_cancelable(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> Bool {
  self.as_dialog_fragment().is_cancelable()
}

///|
/// Controls whether this fragment should be shown in a dialog.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#setShowsDialog(boolean)>
pub fn MultiSelectListPreferenceDialogFragmentCompat::set_shows_dialog(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  shows_dialog : Bool,
) -> Unit {
  self.as_dialog_fragment().set_shows_dialog(shows_dialog)
}

///|
/// Return the current value of `#setShowsDialog(boolean)`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#getShowsDialog()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::shows_dialog(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> Bool {
  self.as_dialog_fragment().shows_dialog()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#onAttach(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] MultiSelectListPreferenceDialogFragmentCompat::on_attach_context(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  context : T,
) -> Unit {
  self.as_dialog_fragment().on_attach_context(context)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#onDetach()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::on_detach(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> Unit {
  self.as_dialog_fragment().on_detach()
}

///|
/// If this is called from within `#onCreateDialog(Bundle)`, the layout inflater from `Fragment#onGetLayoutInflater(Bundle)`, without the dialog theme, will be returned.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#onGetLayoutInflater(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] MultiSelectListPreferenceDialogFragmentCompat::on_get_layout_inflater(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  saved_instance_state : T?,
) -> @AndroidView.LayoutInflater {
  self.as_dialog_fragment().on_get_layout_inflater(saved_instance_state)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#setupDialog(android.app.Dialog,%20int)>
pub fn[T : @AndroidApp.IsDialog] MultiSelectListPreferenceDialogFragmentCompat::setup_dialog(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  dialog : T,
  style : Int32,
) -> Unit {
  self.as_dialog_fragment().setup_dialog(dialog, style)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#onCancel(android.content.DialogInterface)>
pub fn[T : @AndroidContent.IsDialogInterface] MultiSelectListPreferenceDialogFragmentCompat::on_cancel(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  dialog : T,
) -> Unit {
  self.as_dialog_fragment().on_cancel(dialog)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#onViewStateRestored(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] MultiSelectListPreferenceDialogFragmentCompat::on_view_state_restored(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  saved_instance_state : T?,
) -> Unit {
  self.as_dialog_fragment().on_view_state_restored(saved_instance_state)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#onActivityCreated(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] MultiSelectListPreferenceDialogFragmentCompat::on_activity_created(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  saved_instance_state : T?,
) -> Unit {
  self.as_dialog_fragment().on_activity_created(saved_instance_state)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#onStart()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::on_start(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> Unit {
  self.as_dialog_fragment().on_start()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#onStop()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::on_stop(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> Unit {
  self.as_dialog_fragment().on_stop()
}

///|
/// Remove dialog.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#onDestroyView()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::on_destroy_view(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> Unit {
  self.as_dialog_fragment().on_destroy_view()
}

///|
/// Overriding this method is no longer supported and this method will be made final in a future version of Fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getLifecycle()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::lifecycle(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> @AndroidxLifecycle.Lifecycle {
  self.as_fragment().lifecycle()
}

///|
/// Get a `LifecycleOwner` that represents the `#getView() Fragment's View` lifecycle.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getViewLifecycleOwner()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::view_lifecycle_owner(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> @AndroidxLifecycle.LifecycleOwner {
  self.as_fragment().view_lifecycle_owner()
}

///|
/// Retrieve a `LiveData` which allows you to observe the `#getViewLifecycleOwner() lifecycle of the Fragment's View`.
/// signature: ()Landroidx/lifecycle/LiveData<Landroidx/lifecycle/LifecycleOwner;>;
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getViewLifecycleOwnerLiveData()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::view_lifecycle_owner_live_data(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> @AndroidxLifecycle.LiveData[@AndroidxLifecycle.LifecycleOwner] {
  self.as_fragment().view_lifecycle_owner_live_data()
}

///|
/// Returns the `ViewModelStore` associated with this Fragment
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getViewModelStore()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::view_model_store(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> @AndroidxLifecycle.ViewModelStore {
  self.as_fragment().view_model_store()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getDefaultViewModelProviderFactory()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::default_view_model_provider_factory(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> @AndroidxLifecycle.ViewModelProvider_Factory {
  self.as_fragment().default_view_model_provider_factory()
}

///|
/// The `#getArguments() Fragment's arguments` when this is first called will be used as the defaults to any `androidx.lifecycle.SavedStateHandle` passed to a view model created using this
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getDefaultViewModelCreationExtras()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::default_view_model_creation_extras(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> @AndroidxLifecycleViewmodel.CreationExtras {
  self.as_fragment().default_view_model_creation_extras()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getSavedStateRegistry()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::saved_state_registry(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> @AndroidxSavedstate.SavedStateRegistry {
  self.as_fragment().saved_state_registry()
}

///|
/// Subclasses can not override equals().
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MultiSelectListPreferenceDialogFragmentCompat::equals(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  o : T?,
) -> Bool {
  self.as_fragment().equals(o)
}

///|
/// Subclasses can not override hashCode().
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#hashCode()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::hash_code(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> Int32 {
  self.as_fragment().hash_code()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#toString()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::to_string_(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> String {
  self.as_fragment().to_string_()
}

///|
/// Return the identifier this fragment is known by.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getId()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::id(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> Int32 {
  self.as_fragment().id()
}

///|
/// Get the tag name of the fragment, if specified.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getTag()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::tag(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> String? {
  self.as_fragment().tag()
}

///|
/// Supply the construction arguments for this fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setArguments(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] MultiSelectListPreferenceDialogFragmentCompat::set_arguments(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  args_ : T?,
) -> Unit {
  self.as_fragment().set_arguments(args_)
}

///|
/// Return the arguments supplied when the fragment was instantiated, if any.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getArguments()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::arguments(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> @AndroidOs.Bundle? {
  self.as_fragment().arguments()
}

///|
/// Return the arguments supplied when the fragment was instantiated.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireArguments()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::require_arguments(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> @AndroidOs.Bundle {
  self.as_fragment().require_arguments()
}

///|
/// Returns true if this fragment is added and its state has already been saved by its host.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isStateSaved()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::is_state_saved(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> Bool {
  self.as_fragment().is_state_saved()
}

///|
/// Set the initial saved state that this Fragment should restore itself from when first being constructed, as returned by `FragmentManager#saveFragmentInstanceState(Fragment)` FragmentManager.saveFragmentInstanceState}.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setInitialSavedState(androidx.fragment.app.Fragment.SavedState)>
pub fn[T : @AndroidxFragmentApp.IsFragment_SavedState] MultiSelectListPreferenceDialogFragmentCompat::set_initial_saved_state(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  state : T,
) -> Unit {
  self.as_fragment().set_initial_saved_state(state)
}

///|
/// Optional target for this fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setTargetFragment(androidx.fragment.app.Fragment,%20int)>
pub fn[T : @AndroidxFragmentApp.IsFragment] MultiSelectListPreferenceDialogFragmentCompat::set_target_fragment(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  fragment : T?,
  request_code : Int32,
) -> Unit {
  self.as_fragment().set_target_fragment(fragment, request_code)
}

///|
/// Return the target fragment set by `#setTargetFragment`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getTargetFragment()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::target_fragment(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> @AndroidxFragmentApp.Fragment? {
  self.as_fragment().target_fragment()
}

///|
/// Return the target request code set by `#setTargetFragment`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getTargetRequestCode()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::target_request_code(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> Int32 {
  self.as_fragment().target_request_code()
}

///|
/// Return the `Context` this fragment is currently associated with.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getContext()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::context(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> @AndroidContent.Context? {
  self.as_fragment().context()
}

///|
/// Return the `Context` this fragment is currently associated with.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireContext()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::require_context(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> @AndroidContent.Context {
  self.as_fragment().require_context()
}

///|
/// Return the `FragmentActivity` this fragment is currently associated with.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getActivity()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::activity(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> @AndroidxFragmentApp.FragmentActivity? {
  self.as_fragment().activity()
}

///|
/// Return the `FragmentActivity` this fragment is currently associated with.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireActivity()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::require_activity(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> @AndroidxFragmentApp.FragmentActivity {
  self.as_fragment().require_activity()
}

///|
/// Return the host object of this fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getHost()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::host(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> @JavaLang.Object? {
  self.as_fragment().host()
}

///|
/// Return the host object of this fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireHost()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::require_host(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> @JavaLang.Object {
  self.as_fragment().require_host()
}

///|
/// Return requireActivity().getResources().
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getResources()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::resources(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> @AndroidContentRes.Resources {
  self.as_fragment().resources()
}

///|
/// Return a localized, styled CharSequence from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getText(int)>
pub fn MultiSelectListPreferenceDialogFragmentCompat::get_text(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  res_id : Int32,
) -> @JavaLang.CharSequence {
  self.as_fragment().get_text(res_id)
}

///|
/// Return a localized string from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getString(int)>
pub fn MultiSelectListPreferenceDialogFragmentCompat::get_string(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  res_id : Int32,
) -> String {
  self.as_fragment().get_string(res_id)
}

///|
/// Return a localized formatted string from the application's package's default string table, substituting the format arguments as defined in `java.util.Formatter` and `java.lang.String#format`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getString(int,%20java.lang.Object[])>
pub fn MultiSelectListPreferenceDialogFragmentCompat::get_string_array_object(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  res_id : Int32,
  format_args : @JniRuntime.JObjectArray[@JavaLang.Object]?,
) -> String {
  self.as_fragment().get_string_array_object(res_id, format_args)
}

///|
/// Return the FragmentManager for interacting with fragments associated with this fragment's activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getFragmentManager()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::fragment_manager(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> @AndroidxFragmentApp.FragmentManager? {
  self.as_fragment().fragment_manager()
}

///|
/// Return the FragmentManager for interacting with fragments associated with this fragment's activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getParentFragmentManager()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::parent_fragment_manager(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> @AndroidxFragmentApp.FragmentManager {
  self.as_fragment().parent_fragment_manager()
}

///|
/// Return the FragmentManager for interacting with fragments associated with this fragment's activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireFragmentManager()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::require_fragment_manager(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> @AndroidxFragmentApp.FragmentManager {
  self.as_fragment().require_fragment_manager()
}

///|
/// Return a private FragmentManager for placing and managing Fragments inside of this Fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getChildFragmentManager()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::child_fragment_manager(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> @AndroidxFragmentApp.FragmentManager {
  self.as_fragment().child_fragment_manager()
}

///|
/// Returns the parent Fragment containing this Fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getParentFragment()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::parent_fragment(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> @AndroidxFragmentApp.Fragment? {
  self.as_fragment().parent_fragment()
}

///|
/// Returns the parent Fragment containing this Fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireParentFragment()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::require_parent_fragment(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> @AndroidxFragmentApp.Fragment {
  self.as_fragment().require_parent_fragment()
}

///|
/// Return true if the fragment is currently added to its activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isAdded()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::is_added(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> Bool {
  self.as_fragment().is_added()
}

///|
/// Return true if the fragment has been explicitly detached from the UI.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isDetached()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::is_detached(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> Bool {
  self.as_fragment().is_detached()
}

///|
/// Return true if this fragment is currently being removed from its activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isRemoving()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::is_removing(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> Bool {
  self.as_fragment().is_removing()
}

///|
/// Return true if the layout is included as part of an activity view hierarchy via the &lt;fragment&gt; tag.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isInLayout()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::is_in_layout(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> Bool {
  self.as_fragment().is_in_layout()
}

///|
/// Return true if the fragment is in the resumed state.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isResumed()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::is_resumed(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> Bool {
  self.as_fragment().is_resumed()
}

///|
/// Return true if the fragment is currently visible to the user.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isVisible()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::is_visible(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> Bool {
  self.as_fragment().is_visible()
}

///|
/// Return true if the fragment has been hidden.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isHidden()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::is_hidden(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> Bool {
  self.as_fragment().is_hidden()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#hasOptionsMenu()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::has_options_menu(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> Bool {
  self.as_fragment().has_options_menu()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isMenuVisible()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::is_menu_visible(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> Bool {
  self.as_fragment().is_menu_visible()
}

///|
/// Called when the hidden state (as returned by `#isHidden()` of the fragment or another fragment in its hierarchy has changed.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onHiddenChanged(boolean)>
pub fn MultiSelectListPreferenceDialogFragmentCompat::on_hidden_changed(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  hidden : Bool,
) -> Unit {
  self.as_fragment().on_hidden_changed(hidden)
}

///|
/// Control whether a fragment instance is retained across Activity re-creation (such as from a configuration change).
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setRetainInstance(boolean)>
pub fn MultiSelectListPreferenceDialogFragmentCompat::set_retain_instance(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  retain : Bool,
) -> Unit {
  self.as_fragment().set_retain_instance(retain)
}

///|
/// Returns true if this fragment instance's state will be retained across configuration changes, and false if it will not.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getRetainInstance()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::retain_instance(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> Bool {
  self.as_fragment().retain_instance()
}

///|
/// Report that this fragment would like to participate in populating the options menu by receiving a call to `#onCreateOptionsMenu` and related methods.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setHasOptionsMenu(boolean)>
pub fn MultiSelectListPreferenceDialogFragmentCompat::set_has_options_menu(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  has_menu : Bool,
) -> Unit {
  self.as_fragment().set_has_options_menu(has_menu)
}

///|
/// Set a hint for whether this fragment's menu should be visible.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setMenuVisibility(boolean)>
pub fn MultiSelectListPreferenceDialogFragmentCompat::set_menu_visibility(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  menu_visible : Bool,
) -> Unit {
  self.as_fragment().set_menu_visibility(menu_visible)
}

///|
/// Set a hint to the system about whether this fragment's UI is currently visible to the user.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setUserVisibleHint(boolean)>
pub fn MultiSelectListPreferenceDialogFragmentCompat::set_user_visible_hint(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  is_visible_to_user : Bool,
) -> Unit {
  self.as_fragment().set_user_visible_hint(is_visible_to_user)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getUserVisibleHint()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::user_visible_hint(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> Bool {
  self.as_fragment().user_visible_hint()
}

///|
/// Return the LoaderManager for this fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getLoaderManager()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::loader_manager(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> @AndroidxLoaderApp.LoaderManager {
  self.as_fragment().loader_manager()
}

///|
/// Call `Activity#startActivity(Intent)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#startActivity(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] MultiSelectListPreferenceDialogFragmentCompat::start_activity(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  intent : T,
) -> Unit {
  self.as_fragment().start_activity(intent)
}

///|
/// Call `Activity#startActivity(Intent, Bundle)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#startActivity(android.content.Intent,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsBundle] MultiSelectListPreferenceDialogFragmentCompat::start_activity_bundle(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  intent : T0,
  options : T1?,
) -> Unit {
  self.as_fragment().start_activity_bundle(intent, options)
}

///|
/// Call `Activity#startActivityForResult(Intent, int)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#startActivityForResult(android.content.Intent,%20int)>
pub fn[T : @AndroidContent.IsIntent] MultiSelectListPreferenceDialogFragmentCompat::start_activity_for_result(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  intent : T,
  request_code : Int32,
) -> Unit {
  self.as_fragment().start_activity_for_result(intent, request_code)
}

///|
/// Call `Activity#startActivityForResult(Intent, int, Bundle)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#startActivityForResult(android.content.Intent,%20int,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @AndroidOs.IsBundle] MultiSelectListPreferenceDialogFragmentCompat::start_activity_for_result_bundle(
  self : MultiSelectListPreferenceDialogFragmentCompat,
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
] MultiSelectListPreferenceDialogFragmentCompat::start_intent_sender_for_result(
  self : MultiSelectListPreferenceDialogFragmentCompat,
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
pub fn[T : @AndroidContent.IsIntent] MultiSelectListPreferenceDialogFragmentCompat::on_activity_result(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  request_code : Int32,
  result_code : Int32,
  data : T?,
) -> Unit {
  self.as_fragment().on_activity_result(request_code, result_code, data)
}

///|
/// Requests permissions to be granted to this application.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requestPermissions(java.lang.String[],%20int)>
pub fn MultiSelectListPreferenceDialogFragmentCompat::request_permissions(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  permissions : @JniRuntime.JObjectArray[@JavaLang.JString],
  request_code : Int32,
) -> Unit {
  self.as_fragment().request_permissions(permissions, request_code)
}

///|
/// Callback for the result from requesting permissions.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onRequestPermissionsResult(int,%20java.lang.String[],%20int[])>
pub fn MultiSelectListPreferenceDialogFragmentCompat::on_request_permissions_result(
  self : MultiSelectListPreferenceDialogFragmentCompat,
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
pub fn MultiSelectListPreferenceDialogFragmentCompat::should_show_request_permission_rationale(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  permission : String,
) -> Bool {
  self.as_fragment().should_show_request_permission_rationale(permission)
}

///|
/// Returns the cached LayoutInflater used to inflate Views of this Fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getLayoutInflater()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::layout_inflater(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> @AndroidView.LayoutInflater {
  self.as_fragment().layout_inflater()
}

///|
/// Override `#onGetLayoutInflater(Bundle)` when you need to change the LayoutInflater or call `#getLayoutInflater()` when you want to retrieve the current LayoutInflater.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getLayoutInflater(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] MultiSelectListPreferenceDialogFragmentCompat::get_layout_inflater(
  self : MultiSelectListPreferenceDialogFragmentCompat,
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
] MultiSelectListPreferenceDialogFragmentCompat::on_inflate_context_attribute_set_bundle(
  self : MultiSelectListPreferenceDialogFragmentCompat,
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
] MultiSelectListPreferenceDialogFragmentCompat::on_inflate(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  activity : T0,
  attrs : T1,
  saved_instance_state : T2?,
) -> Unit {
  self.as_fragment().on_inflate(activity, attrs, saved_instance_state)
}

///|
/// Called when a fragment is attached as a child of this fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onAttachFragment(androidx.fragment.app.Fragment)>
pub fn[T : @AndroidxFragmentApp.IsFragment] MultiSelectListPreferenceDialogFragmentCompat::on_attach_fragment(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  child_fragment : T,
) -> Unit {
  self.as_fragment().on_attach_fragment(child_fragment)
}

///|
/// Called when a fragment is first attached to its activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onAttach(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] MultiSelectListPreferenceDialogFragmentCompat::on_attach(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  activity : T,
) -> Unit {
  self.as_fragment().on_attach(activity)
}

///|
/// Called when a fragment loads an animation.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onCreateAnimation(int,%20boolean,%20int)>
pub fn MultiSelectListPreferenceDialogFragmentCompat::on_create_animation(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  transit : Int32,
  enter : Bool,
  next_anim : Int32,
) -> @AndroidViewAnimation.Animation? {
  self.as_fragment().on_create_animation(transit, enter, next_anim)
}

///|
/// Called when a fragment loads an animator.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onCreateAnimator(int,%20boolean,%20int)>
pub fn MultiSelectListPreferenceDialogFragmentCompat::on_create_animator(
  self : MultiSelectListPreferenceDialogFragmentCompat,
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
] MultiSelectListPreferenceDialogFragmentCompat::on_create_view(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  inflater : T0,
  container : T1?,
  saved_instance_state : T2?,
) -> @AndroidView.View? {
  self.as_fragment().on_create_view(inflater, container, saved_instance_state)
}

///|
/// Called immediately after `#onCreateView(LayoutInflater, ViewGroup, Bundle)` has returned, but before any saved state has been restored in to the view.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onViewCreated(android.view.View,%20android.os.Bundle)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidOs.IsBundle] MultiSelectListPreferenceDialogFragmentCompat::on_view_created(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  view : T0,
  saved_instance_state : T1?,
) -> Unit {
  self.as_fragment().on_view_created(view, saved_instance_state)
}

///|
/// Get the root view for the fragment's layout (the one returned by `#onCreateView`), if provided.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getView()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::view(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> @AndroidView.View? {
  self.as_fragment().view()
}

///|
/// Get the root view for the fragment's layout (the one returned by `#onCreateView`).
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireView()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::require_view(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> @AndroidView.View {
  self.as_fragment().require_view()
}

///|
/// Called when the fragment is visible to the user and actively running.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onResume()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::on_resume(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> Unit {
  self.as_fragment().on_resume()
}

///|
/// Called when the Fragment's activity changes from fullscreen mode to multi-window mode and visa-versa.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onMultiWindowModeChanged(boolean)>
pub fn MultiSelectListPreferenceDialogFragmentCompat::on_multi_window_mode_changed(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  is_in_multi_window_mode : Bool,
) -> Unit {
  self.as_fragment().on_multi_window_mode_changed(is_in_multi_window_mode)
}

///|
/// Called by the system when the activity changes to and from picture-in-picture mode.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onPictureInPictureModeChanged(boolean)>
pub fn MultiSelectListPreferenceDialogFragmentCompat::on_picture_in_picture_mode_changed(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  is_in_picture_in_picture_mode : Bool,
) -> Unit {
  self
  .as_fragment()
  .on_picture_in_picture_mode_changed(is_in_picture_in_picture_mode)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] MultiSelectListPreferenceDialogFragmentCompat::on_configuration_changed(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  new_config : T,
) -> Unit {
  self.as_fragment().on_configuration_changed(new_config)
}

///|
/// Callback for when the primary navigation state of this Fragment has changed.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onPrimaryNavigationFragmentChanged(boolean)>
pub fn MultiSelectListPreferenceDialogFragmentCompat::on_primary_navigation_fragment_changed(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  is_primary_navigation_fragment : Bool,
) -> Unit {
  self
  .as_fragment()
  .on_primary_navigation_fragment_changed(is_primary_navigation_fragment)
}

///|
/// Called when the Fragment is no longer resumed.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onPause()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::on_pause(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> Unit {
  self.as_fragment().on_pause()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onLowMemory()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::on_low_memory(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> Unit {
  self.as_fragment().on_low_memory()
}

///|
/// Called when the fragment is no longer in use.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onDestroy()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::on_destroy(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> Unit {
  self.as_fragment().on_destroy()
}

///|
/// Initialize the contents of the Fragment host's standard options menu.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onCreateOptionsMenu(android.view.Menu,%20android.view.MenuInflater)>
pub fn[T0 : @AndroidView.IsMenu, T1 : @AndroidView.IsMenuInflater] MultiSelectListPreferenceDialogFragmentCompat::on_create_options_menu(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  menu : T0,
  inflater : T1,
) -> Unit {
  self.as_fragment().on_create_options_menu(menu, inflater)
}

///|
/// Prepare the Fragment host's standard options menu to be displayed.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onPrepareOptionsMenu(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] MultiSelectListPreferenceDialogFragmentCompat::on_prepare_options_menu(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  menu : T,
) -> Unit {
  self.as_fragment().on_prepare_options_menu(menu)
}

///|
/// Called when this fragment's option menu items are no longer being included in the overall options menu.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onDestroyOptionsMenu()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::on_destroy_options_menu(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> Unit {
  self.as_fragment().on_destroy_options_menu()
}

///|
/// This hook is called whenever an item in your options menu is selected.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onOptionsItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] MultiSelectListPreferenceDialogFragmentCompat::on_options_item_selected(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  item : T,
) -> Bool {
  self.as_fragment().on_options_item_selected(item)
}

///|
/// This hook is called whenever the options menu is being closed (either by the user canceling the menu with the back/menu button, or when an item is selected).
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onOptionsMenuClosed(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] MultiSelectListPreferenceDialogFragmentCompat::on_options_menu_closed(
  self : MultiSelectListPreferenceDialogFragmentCompat,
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
] MultiSelectListPreferenceDialogFragmentCompat::on_create_context_menu(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  menu : T0,
  v : T1,
  menu_info : T2?,
) -> Unit {
  self.as_fragment().on_create_context_menu(menu, v, menu_info)
}

///|
/// Registers a context menu to be shown for the given view (multiple views can show the context menu).
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#registerForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] MultiSelectListPreferenceDialogFragmentCompat::register_for_context_menu(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  view : T,
) -> Unit {
  self.as_fragment().register_for_context_menu(view)
}

///|
/// Prevents a context menu to be shown for the given view.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#unregisterForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] MultiSelectListPreferenceDialogFragmentCompat::unregister_for_context_menu(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  view : T,
) -> Unit {
  self.as_fragment().unregister_for_context_menu(view)
}

///|
/// This hook is called whenever an item in a context menu is selected.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onContextItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] MultiSelectListPreferenceDialogFragmentCompat::on_context_item_selected(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  item : T,
) -> Bool {
  self.as_fragment().on_context_item_selected(item)
}

///|
/// When custom transitions are used with Fragments, the enter transition callback is called when this Fragment is attached or detached when not popping the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setEnterSharedElementCallback(androidx.core.app.SharedElementCallback)>
pub fn[T : @AndroidxCoreApp.IsSharedElementCallback] MultiSelectListPreferenceDialogFragmentCompat::set_enter_shared_element_callback(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  callback : T?,
) -> Unit {
  self.as_fragment().set_enter_shared_element_callback(callback)
}

///|
/// When custom transitions are used with Fragments, the exit transition callback is called when this Fragment is attached or detached when popping the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setExitSharedElementCallback(androidx.core.app.SharedElementCallback)>
pub fn[T : @AndroidxCoreApp.IsSharedElementCallback] MultiSelectListPreferenceDialogFragmentCompat::set_exit_shared_element_callback(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  callback : T?,
) -> Unit {
  self.as_fragment().set_exit_shared_element_callback(callback)
}

///|
/// Sets the Transition that will be used to move Views into the initial scene.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setEnterTransition(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MultiSelectListPreferenceDialogFragmentCompat::set_enter_transition(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  transition : T?,
) -> Unit {
  self.as_fragment().set_enter_transition(transition)
}

///|
/// Returns the Transition that will be used to move Views into the initial scene.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getEnterTransition()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::enter_transition(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> @JavaLang.Object? {
  self.as_fragment().enter_transition()
}

///|
/// Sets the Transition that will be used to move Views out of the scene when the Fragment is preparing to be removed, hidden, or detached because of popping the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setReturnTransition(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MultiSelectListPreferenceDialogFragmentCompat::set_return_transition(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  transition : T?,
) -> Unit {
  self.as_fragment().set_return_transition(transition)
}

///|
/// Returns the Transition that will be used to move Views out of the scene when the Fragment is preparing to be removed, hidden, or detached because of popping the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getReturnTransition()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::return_transition(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> @JavaLang.Object? {
  self.as_fragment().return_transition()
}

///|
/// Sets the Transition that will be used to move Views out of the scene when the fragment is removed, hidden, or detached when not popping the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setExitTransition(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MultiSelectListPreferenceDialogFragmentCompat::set_exit_transition(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  transition : T?,
) -> Unit {
  self.as_fragment().set_exit_transition(transition)
}

///|
/// Returns the Transition that will be used to move Views out of the scene when the fragment is removed, hidden, or detached when not popping the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getExitTransition()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::exit_transition(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> @JavaLang.Object? {
  self.as_fragment().exit_transition()
}

///|
/// Sets the Transition that will be used to move Views in to the scene when returning due to popping a back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setReenterTransition(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MultiSelectListPreferenceDialogFragmentCompat::set_reenter_transition(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  transition : T?,
) -> Unit {
  self.as_fragment().set_reenter_transition(transition)
}

///|
/// Returns the Transition that will be used to move Views in to the scene when returning due to popping a back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getReenterTransition()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::reenter_transition(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> @JavaLang.Object? {
  self.as_fragment().reenter_transition()
}

///|
/// Sets the Transition that will be used for shared elements transferred into the content Scene.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setSharedElementEnterTransition(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MultiSelectListPreferenceDialogFragmentCompat::set_shared_element_enter_transition(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  transition : T?,
) -> Unit {
  self.as_fragment().set_shared_element_enter_transition(transition)
}

///|
/// Returns the Transition that will be used for shared elements transferred into the content Scene.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getSharedElementEnterTransition()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::shared_element_enter_transition(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> @JavaLang.Object? {
  self.as_fragment().shared_element_enter_transition()
}

///|
/// Sets the Transition that will be used for shared elements transferred back during a pop of the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setSharedElementReturnTransition(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MultiSelectListPreferenceDialogFragmentCompat::set_shared_element_return_transition(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  transition : T?,
) -> Unit {
  self.as_fragment().set_shared_element_return_transition(transition)
}

///|
/// Return the Transition that will be used for shared elements transferred back during a pop of the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getSharedElementReturnTransition()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::shared_element_return_transition(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> @JavaLang.Object? {
  self.as_fragment().shared_element_return_transition()
}

///|
/// Sets whether the the exit transition and enter transition overlap or not.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setAllowEnterTransitionOverlap(boolean)>
pub fn MultiSelectListPreferenceDialogFragmentCompat::set_allow_enter_transition_overlap(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  allow : Bool,
) -> Unit {
  self.as_fragment().set_allow_enter_transition_overlap(allow)
}

///|
/// Returns whether the the exit transition and enter transition overlap or not.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getAllowEnterTransitionOverlap()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::allow_enter_transition_overlap(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> Bool {
  self.as_fragment().allow_enter_transition_overlap()
}

///|
/// Sets whether the the return transition and reenter transition overlap or not.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setAllowReturnTransitionOverlap(boolean)>
pub fn MultiSelectListPreferenceDialogFragmentCompat::set_allow_return_transition_overlap(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  allow : Bool,
) -> Unit {
  self.as_fragment().set_allow_return_transition_overlap(allow)
}

///|
/// Returns whether the the return transition and reenter transition overlap or not.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getAllowReturnTransitionOverlap()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::allow_return_transition_overlap(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> Bool {
  self.as_fragment().allow_return_transition_overlap()
}

///|
/// Postpone the entering Fragment transition until `#startPostponedEnterTransition()` or `FragmentManager#executePendingTransactions()` has been called.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#postponeEnterTransition()>
pub fn MultiSelectListPreferenceDialogFragmentCompat::postpone_enter_transition(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> Unit {
  self.as_fragment().postpone_enter_transition()
}

///|
/// Postpone the entering Fragment transition for a given amount of time and then call `#startPostponedEnterTransition()`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#postponeEnterTransition(long,%20java.util.concurrent.TimeUnit)>
pub fn[T : @JavaUtilConcurrent.IsTimeUnit] MultiSelectListPreferenceDialogFragmentCompat::postpone_enter_transition_long_time_unit(
  self : MultiSelectListPreferenceDialogFragmentCompat,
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
pub fn MultiSelectListPreferenceDialogFragmentCompat::start_postponed_enter_transition(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> Unit {
  self.as_fragment().start_postponed_enter_transition()
}

///|
/// Print the Fragments's state into the given stream.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#dump(java.lang.String,%20java.io.FileDescriptor,%20java.io.PrintWriter,%20java.lang.String[])>
pub fn[T1 : @JavaIo.IsFileDescriptor, T2 : @JavaIo.IsPrintWriter] MultiSelectListPreferenceDialogFragmentCompat::dump(
  self : MultiSelectListPreferenceDialogFragmentCompat,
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
pub fn[I, O, T : @AndroidxActivityResult.IsActivityResultCallback] MultiSelectListPreferenceDialogFragmentCompat::register_for_activity_result(
  self : MultiSelectListPreferenceDialogFragmentCompat,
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
] MultiSelectListPreferenceDialogFragmentCompat::register_for_activity_result_activity_result_registry_activity_result_callback(
  self : MultiSelectListPreferenceDialogFragmentCompat,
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
pub fn MultiSelectListPreferenceDialogFragmentCompat::peek_available_context(
  self : MultiSelectListPreferenceDialogFragmentCompat,
) -> @AndroidContent.Context? {
  self.as_fragment().peek_available_context()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#addOnContextAvailableListener(androidx.activity.contextaware.OnContextAvailableListener)>
pub fn[T : @AndroidxActivityContextaware.IsOnContextAvailableListener] MultiSelectListPreferenceDialogFragmentCompat::add_on_context_available_listener(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  listener : T,
) -> Unit {
  self.as_fragment().add_on_context_available_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#removeOnContextAvailableListener(androidx.activity.contextaware.OnContextAvailableListener)>
pub fn[T : @AndroidxActivityContextaware.IsOnContextAvailableListener] MultiSelectListPreferenceDialogFragmentCompat::remove_on_context_available_listener(
  self : MultiSelectListPreferenceDialogFragmentCompat,
  listener : T,
) -> Unit {
  self.as_fragment().remove_on_context_available_listener(listener)
}
