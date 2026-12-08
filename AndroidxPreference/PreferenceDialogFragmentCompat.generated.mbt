///|
/// Abstract base class which presents a dialog associated with a `DialogPreference`.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceDialogFragmentCompat>
/// java: androidx.preference.PreferenceDialogFragmentCompat
pub struct PreferenceDialogFragmentCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PreferenceDialogFragmentCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PreferenceDialogFragmentCompat with fn from_jobject(
  obj,
) {
  PreferenceDialogFragmentCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for PreferenceDialogFragmentCompat with fn static_class_name() {
  Some(b"androidx/preference/PreferenceDialogFragmentCompat")
}

///|
pub impl Eq for PreferenceDialogFragmentCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PreferenceDialogFragmentCompat with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PreferenceDialogFragmentCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PreferenceDialogFragmentCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PreferenceDialogFragmentCompat with Eq::{equal, not_equal}

///|
pub extend PreferenceDialogFragmentCompat with Hash::{hash_combine, hash}

///|
pub extend PreferenceDialogFragmentCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for PreferenceDialogFragmentCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PreferenceDialogFragmentCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PreferenceDialogFragmentCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsPreferenceDialogFragmentCompat {
  fn as_preference_dialog_fragment_compat(Self) -> PreferenceDialogFragmentCompat
}

///|
pub impl IsPreferenceDialogFragmentCompat for PreferenceDialogFragmentCompat with fn as_preference_dialog_fragment_compat(
  self,
) {
  self
}

///|
pub extend PreferenceDialogFragmentCompat with IsPreferenceDialogFragmentCompat::{
  as_preference_dialog_fragment_compat,
}

///|
pub impl @AndroidContent.IsComponentCallbacks for PreferenceDialogFragmentCompat with fn as_component_callbacks(
  self,
) {
  @AndroidContent.ComponentCallbacks::from_jobject(self.0)
}

///|
pub extend PreferenceDialogFragmentCompat with @AndroidContent.IsComponentCallbacks::{
  as_component_callbacks,
}

///|
pub impl @AndroidContent.IsDialogInterface_OnCancelListener for PreferenceDialogFragmentCompat with fn as_dialog_interface_on_cancel_listener(
  self,
) {
  @AndroidContent.DialogInterface_OnCancelListener::from_jobject(self.0)
}

///|
pub extend PreferenceDialogFragmentCompat with @AndroidContent.IsDialogInterface_OnCancelListener::{
  as_dialog_interface_on_cancel_listener,
}

///|
pub impl @AndroidContent.IsDialogInterface_OnClickListener for PreferenceDialogFragmentCompat with fn as_dialog_interface_on_click_listener(
  self,
) {
  @AndroidContent.DialogInterface_OnClickListener::from_jobject(self.0)
}

///|
pub extend PreferenceDialogFragmentCompat with @AndroidContent.IsDialogInterface_OnClickListener::{
  as_dialog_interface_on_click_listener,
}

///|
pub impl @AndroidContent.IsDialogInterface_OnDismissListener for PreferenceDialogFragmentCompat with fn as_dialog_interface_on_dismiss_listener(
  self,
) {
  @AndroidContent.DialogInterface_OnDismissListener::from_jobject(self.0)
}

///|
pub extend PreferenceDialogFragmentCompat with @AndroidContent.IsDialogInterface_OnDismissListener::{
  as_dialog_interface_on_dismiss_listener,
}

///|
pub impl @AndroidView.IsView_OnCreateContextMenuListener for PreferenceDialogFragmentCompat with fn as_view_on_create_context_menu_listener(
  self,
) {
  @AndroidView.View_OnCreateContextMenuListener::from_jobject(self.0)
}

///|
pub extend PreferenceDialogFragmentCompat with @AndroidView.IsView_OnCreateContextMenuListener::{
  as_view_on_create_context_menu_listener,
}

///|
pub impl @AndroidxActivityContextaware.IsContextAware for PreferenceDialogFragmentCompat with fn as_context_aware(
  self,
) {
  @AndroidxActivityContextaware.ContextAware::from_jobject(self.0)
}

///|
pub extend PreferenceDialogFragmentCompat with @AndroidxActivityContextaware.IsContextAware::{
  as_context_aware,
}

///|
pub impl @AndroidxActivityResult.IsActivityResultCaller for PreferenceDialogFragmentCompat with fn as_activity_result_caller(
  self,
) {
  @AndroidxActivityResult.ActivityResultCaller::from_jobject(self.0)
}

///|
pub extend PreferenceDialogFragmentCompat with @AndroidxActivityResult.IsActivityResultCaller::{
  as_activity_result_caller,
}

///|
pub impl @AndroidxFragmentApp.IsDialogFragment for PreferenceDialogFragmentCompat with fn as_dialog_fragment(
  self,
) {
  @AndroidxFragmentApp.DialogFragment::from_jobject(self.0)
}

///|
pub extend PreferenceDialogFragmentCompat with @AndroidxFragmentApp.IsDialogFragment::{
  as_dialog_fragment,
}

///|
pub impl @AndroidxFragmentApp.IsFragment for PreferenceDialogFragmentCompat with fn as_fragment(
  self,
) {
  @AndroidxFragmentApp.Fragment::from_jobject(self.0)
}

///|
pub extend PreferenceDialogFragmentCompat with @AndroidxFragmentApp.IsFragment::{
  as_fragment,
}

///|
pub impl @AndroidxLifecycle.IsHasDefaultViewModelProviderFactory for PreferenceDialogFragmentCompat with fn as_has_default_view_model_provider_factory(
  self,
) {
  @AndroidxLifecycle.HasDefaultViewModelProviderFactory::from_jobject(self.0)
}

///|
pub extend PreferenceDialogFragmentCompat with @AndroidxLifecycle.IsHasDefaultViewModelProviderFactory::{
  as_has_default_view_model_provider_factory,
}

///|
pub impl @AndroidxLifecycle.IsLifecycleOwner for PreferenceDialogFragmentCompat with fn as_lifecycle_owner(
  self,
) {
  @AndroidxLifecycle.LifecycleOwner::from_jobject(self.0)
}

///|
pub extend PreferenceDialogFragmentCompat with @AndroidxLifecycle.IsLifecycleOwner::{
  as_lifecycle_owner,
}

///|
pub impl @AndroidxLifecycle.IsViewModelStoreOwner for PreferenceDialogFragmentCompat with fn as_view_model_store_owner(
  self,
) {
  @AndroidxLifecycle.ViewModelStoreOwner::from_jobject(self.0)
}

///|
pub extend PreferenceDialogFragmentCompat with @AndroidxLifecycle.IsViewModelStoreOwner::{
  as_view_model_store_owner,
}

///|
pub impl @AndroidxSavedstate.IsSavedStateRegistryOwner for PreferenceDialogFragmentCompat with fn as_saved_state_registry_owner(
  self,
) {
  @AndroidxSavedstate.SavedStateRegistryOwner::from_jobject(self.0)
}

///|
pub extend PreferenceDialogFragmentCompat with @AndroidxSavedstate.IsSavedStateRegistryOwner::{
  as_saved_state_registry_owner,
}

///|
pub impl @JavaLang.IsObject for PreferenceDialogFragmentCompat with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PreferenceDialogFragmentCompat with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceDialogFragmentCompat#ARG_KEY>
pub const PreferenceDialogFragmentCompat_ARG_KEY : String = "key"

///|
let m_preference_dialog_fragment_compat__need_input_method : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceDialogFragmentCompat", b"needInputMethod", b"()Z",
  false,
)

///|
/// Returns whether the preference needs to display a soft input method when the dialog is displayed.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceDialogFragmentCompat#needInputMethod()>
pub fn PreferenceDialogFragmentCompat::need_input_method(
  self : PreferenceDialogFragmentCompat,
) -> Bool {
  let value = m_preference_dialog_fragment_compat__need_input_method.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_preference_dialog_fragment_compat__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceDialogFragmentCompat", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceDialogFragmentCompat#PreferenceDialogFragmentCompat()>
pub fn PreferenceDialogFragmentCompat::new() -> PreferenceDialogFragmentCompat {
  let made = m_preference_dialog_fragment_compat__new.invoke_new_0()
  match made {
    Some(obj) => PreferenceDialogFragmentCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PreferenceDialogFragmentCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_preference_dialog_fragment_compat__on_bind_dialog_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceDialogFragmentCompat", b"onBindDialogView", b"(Landroid/view/View;)V",
  false,
)

///|
/// Binds views in the content view of the dialog to data.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceDialogFragmentCompat#onBindDialogView(android.view.View)>
pub fn[T : @AndroidView.IsView] PreferenceDialogFragmentCompat::on_bind_dialog_view(
  self : PreferenceDialogFragmentCompat,
  view : T,
) -> Unit {
  m_preference_dialog_fragment_compat__on_bind_dialog_view.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_preference_dialog_fragment_compat__on_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceDialogFragmentCompat", b"onClick", b"(Landroid/content/DialogInterface;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceDialogFragmentCompat#onClick(android.content.DialogInterface,%20int)>
pub fn[T : @AndroidContent.IsDialogInterface] PreferenceDialogFragmentCompat::on_click(
  self : PreferenceDialogFragmentCompat,
  dialog : T,
  which : Int32,
) -> Unit {
  m_preference_dialog_fragment_compat__on_click.invoke_void_obj_i32(
    self.0,
    dialog.as_dialog_interface().as_jobject(),
    which,
  )
}

///|
let m_preference_dialog_fragment_compat__on_create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceDialogFragmentCompat", b"onCreate", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceDialogFragmentCompat#onCreate(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PreferenceDialogFragmentCompat::on_create(
  self : PreferenceDialogFragmentCompat,
  saved_instance_state : T?,
) -> Unit {
  let held0 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_preference_dialog_fragment_compat__on_create.invoke_void_obj(self.0, held0)
}

///|
let m_preference_dialog_fragment_compat__on_create_dialog : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceDialogFragmentCompat", b"onCreateDialog", b"(Landroid/os/Bundle;)Landroid/app/Dialog;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceDialogFragmentCompat#onCreateDialog(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PreferenceDialogFragmentCompat::on_create_dialog(
  self : PreferenceDialogFragmentCompat,
  saved_instance_state : T?,
) -> @AndroidApp.Dialog {
  let held0 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  let value = m_preference_dialog_fragment_compat__on_create_dialog.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidApp.Dialog::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidApp.Dialog::from_jobject(obj)
  }
}

///|
let m_preference_dialog_fragment_compat__on_create_dialog_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceDialogFragmentCompat", b"onCreateDialogView", b"(Landroid/content/Context;)Landroid/view/View;",
  false,
)

///|
/// Creates the content view for the dialog (if a custom content view is required).
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceDialogFragmentCompat#onCreateDialogView(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] PreferenceDialogFragmentCompat::on_create_dialog_view(
  self : PreferenceDialogFragmentCompat,
  context : T,
) -> @AndroidView.View? {
  let value = m_preference_dialog_fragment_compat__on_create_dialog_view.invoke_obj_obj(
    self.0,
    context.as_context().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_preference_dialog_fragment_compat__on_dialog_closed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceDialogFragmentCompat", b"onDialogClosed", b"(Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceDialogFragmentCompat#onDialogClosed(boolean)>
pub fn PreferenceDialogFragmentCompat::on_dialog_closed(
  self : PreferenceDialogFragmentCompat,
  positive_result : Bool,
) -> Unit {
  m_preference_dialog_fragment_compat__on_dialog_closed.invoke_void_bool(
    self.0,
    positive_result,
  )
}

///|
let m_preference_dialog_fragment_compat__on_dismiss : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceDialogFragmentCompat", b"onDismiss", b"(Landroid/content/DialogInterface;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceDialogFragmentCompat#onDismiss(android.content.DialogInterface)>
pub fn[T : @AndroidContent.IsDialogInterface] PreferenceDialogFragmentCompat::on_dismiss(
  self : PreferenceDialogFragmentCompat,
  dialog : T,
) -> Unit {
  m_preference_dialog_fragment_compat__on_dismiss.invoke_void_obj(
    self.0,
    dialog.as_dialog_interface().as_jobject(),
  )
}

///|
let m_preference_dialog_fragment_compat__on_prepare_dialog_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceDialogFragmentCompat", b"onPrepareDialogBuilder",
  b"(Landroidx/appcompat/app/AlertDialog$Builder;)V", false,
)

///|
/// Prepares the dialog builder to be shown when the preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceDialogFragmentCompat#onPrepareDialogBuilder(androidx.appcompat.app.AlertDialog.Builder)>
pub fn[T : @AndroidxAppcompatApp.IsAlertDialog_Builder] PreferenceDialogFragmentCompat::on_prepare_dialog_builder(
  self : PreferenceDialogFragmentCompat,
  builder : T,
) -> Unit {
  m_preference_dialog_fragment_compat__on_prepare_dialog_builder.invoke_void_obj(
    self.0,
    builder.as_alert_dialog_builder().as_jobject(),
  )
}

///|
let m_preference_dialog_fragment_compat__on_save_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceDialogFragmentCompat", b"onSaveInstanceState",
  b"(Landroid/os/Bundle;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceDialogFragmentCompat#onSaveInstanceState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PreferenceDialogFragmentCompat::on_save_instance_state(
  self : PreferenceDialogFragmentCompat,
  out_state : T,
) -> Unit {
  m_preference_dialog_fragment_compat__on_save_instance_state.invoke_void_obj(
    self.0,
    out_state.as_bundle().as_jobject(),
  )
}

///|
let m_preference_dialog_fragment_compat__preference : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceDialogFragmentCompat", b"getPreference", b"()Landroidx/preference/DialogPreference;",
  false,
)

///|
/// Get the preference that requested this dialog.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceDialogFragmentCompat#getPreference()>
pub fn PreferenceDialogFragmentCompat::preference(
  self : PreferenceDialogFragmentCompat,
) -> DialogPreference? {
  let value = m_preference_dialog_fragment_compat__preference.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(DialogPreference::from_jobject(obj))
  }
}

///|
let m_preference_dialog_fragment_compat__schedule_show_soft_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceDialogFragmentCompat", b"scheduleShowSoftInput",
  b"()V", false,
)

///|
/// Uses to schedule showing soft input method when the dialog has an editor focused.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceDialogFragmentCompat#scheduleShowSoftInput()>
pub fn PreferenceDialogFragmentCompat::schedule_show_soft_input(
  self : PreferenceDialogFragmentCompat,
) -> Unit {
  m_preference_dialog_fragment_compat__schedule_show_soft_input.invoke_void_0(
    self.0,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] PreferenceDialogFragmentCompat::cast(
  obj : T,
) -> PreferenceDialogFragmentCompat? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Call to customize the basic appearance and behavior of the fragment's dialog.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#setStyle(int,%20int)>
pub fn PreferenceDialogFragmentCompat::set_style(
  self : PreferenceDialogFragmentCompat,
  style : Int32,
  theme : Int32,
) -> Unit {
  self.as_dialog_fragment().set_style(style, theme)
}

///|
/// Display the dialog, adding the fragment to the given FragmentManager.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#show(androidx.fragment.app.FragmentManager,%20java.lang.String)>
pub fn[T : @AndroidxFragmentApp.IsFragmentManager] PreferenceDialogFragmentCompat::show(
  self : PreferenceDialogFragmentCompat,
  manager : T,
  tag : String?,
) -> Unit {
  self.as_dialog_fragment().show(manager, tag)
}

///|
/// Display the dialog, adding the fragment using an existing transaction and then `FragmentTransaction#commit() committing` the transaction.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#show(androidx.fragment.app.FragmentTransaction,%20java.lang.String)>
pub fn[T : @AndroidxFragmentApp.IsFragmentTransaction] PreferenceDialogFragmentCompat::show_fragment_transaction_string(
  self : PreferenceDialogFragmentCompat,
  transaction : T,
  tag : String?,
) -> Int32 {
  self.as_dialog_fragment().show_fragment_transaction_string(transaction, tag)
}

///|
/// Display the dialog, immediately adding the fragment to the given FragmentManager.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#showNow(androidx.fragment.app.FragmentManager,%20java.lang.String)>
pub fn[T : @AndroidxFragmentApp.IsFragmentManager] PreferenceDialogFragmentCompat::show_now(
  self : PreferenceDialogFragmentCompat,
  manager : T,
  tag : String?,
) -> Unit {
  self.as_dialog_fragment().show_now(manager, tag)
}

///|
/// Dismiss the fragment and its dialog.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#dismiss()>
pub fn PreferenceDialogFragmentCompat::dismiss(
  self : PreferenceDialogFragmentCompat,
) -> Unit {
  self.as_dialog_fragment().dismiss()
}

///|
/// Version of `#dismiss()` that uses `FragmentTransaction#commitNow()`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#dismissNow()>
pub fn PreferenceDialogFragmentCompat::dismiss_now(
  self : PreferenceDialogFragmentCompat,
) -> Unit {
  self.as_dialog_fragment().dismiss_now()
}

///|
/// Version of `#dismiss()` that uses `FragmentTransaction#commitAllowingStateLoss()` FragmentTransaction.commitAllowingStateLoss()}.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#dismissAllowingStateLoss()>
pub fn PreferenceDialogFragmentCompat::dismiss_allowing_state_loss(
  self : PreferenceDialogFragmentCompat,
) -> Unit {
  self.as_dialog_fragment().dismiss_allowing_state_loss()
}

///|
/// Return the `Dialog` this fragment is currently controlling.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#getDialog()>
pub fn PreferenceDialogFragmentCompat::dialog(
  self : PreferenceDialogFragmentCompat,
) -> @AndroidApp.Dialog? {
  self.as_dialog_fragment().dialog()
}

///|
/// Return the `Dialog` this fragment is currently controlling.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#requireDialog()>
pub fn PreferenceDialogFragmentCompat::require_dialog(
  self : PreferenceDialogFragmentCompat,
) -> @AndroidApp.Dialog {
  self.as_dialog_fragment().require_dialog()
}

///|
/// Return the `ComponentDialog` this fragment is currently controlling.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#requireComponentDialog()>
pub fn PreferenceDialogFragmentCompat::require_component_dialog(
  self : PreferenceDialogFragmentCompat,
) -> @AndroidxActivity.ComponentDialog {
  self.as_dialog_fragment().require_component_dialog()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#getTheme()>
pub fn PreferenceDialogFragmentCompat::theme(
  self : PreferenceDialogFragmentCompat,
) -> Int32 {
  self.as_dialog_fragment().theme()
}

///|
/// Control whether the shown Dialog is cancelable.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#setCancelable(boolean)>
pub fn PreferenceDialogFragmentCompat::set_cancelable(
  self : PreferenceDialogFragmentCompat,
  cancelable : Bool,
) -> Unit {
  self.as_dialog_fragment().set_cancelable(cancelable)
}

///|
/// Return the current value of `#setCancelable(boolean)`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#isCancelable()>
pub fn PreferenceDialogFragmentCompat::is_cancelable(
  self : PreferenceDialogFragmentCompat,
) -> Bool {
  self.as_dialog_fragment().is_cancelable()
}

///|
/// Controls whether this fragment should be shown in a dialog.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#setShowsDialog(boolean)>
pub fn PreferenceDialogFragmentCompat::set_shows_dialog(
  self : PreferenceDialogFragmentCompat,
  shows_dialog : Bool,
) -> Unit {
  self.as_dialog_fragment().set_shows_dialog(shows_dialog)
}

///|
/// Return the current value of `#setShowsDialog(boolean)`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#getShowsDialog()>
pub fn PreferenceDialogFragmentCompat::shows_dialog(
  self : PreferenceDialogFragmentCompat,
) -> Bool {
  self.as_dialog_fragment().shows_dialog()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#onAttach(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] PreferenceDialogFragmentCompat::on_attach_context(
  self : PreferenceDialogFragmentCompat,
  context : T,
) -> Unit {
  self.as_dialog_fragment().on_attach_context(context)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#onDetach()>
pub fn PreferenceDialogFragmentCompat::on_detach(
  self : PreferenceDialogFragmentCompat,
) -> Unit {
  self.as_dialog_fragment().on_detach()
}

///|
/// If this is called from within `#onCreateDialog(Bundle)`, the layout inflater from `Fragment#onGetLayoutInflater(Bundle)`, without the dialog theme, will be returned.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#onGetLayoutInflater(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PreferenceDialogFragmentCompat::on_get_layout_inflater(
  self : PreferenceDialogFragmentCompat,
  saved_instance_state : T?,
) -> @AndroidView.LayoutInflater {
  self.as_dialog_fragment().on_get_layout_inflater(saved_instance_state)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#setupDialog(android.app.Dialog,%20int)>
pub fn[T : @AndroidApp.IsDialog] PreferenceDialogFragmentCompat::setup_dialog(
  self : PreferenceDialogFragmentCompat,
  dialog : T,
  style : Int32,
) -> Unit {
  self.as_dialog_fragment().setup_dialog(dialog, style)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#onCancel(android.content.DialogInterface)>
pub fn[T : @AndroidContent.IsDialogInterface] PreferenceDialogFragmentCompat::on_cancel(
  self : PreferenceDialogFragmentCompat,
  dialog : T,
) -> Unit {
  self.as_dialog_fragment().on_cancel(dialog)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#onViewStateRestored(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PreferenceDialogFragmentCompat::on_view_state_restored(
  self : PreferenceDialogFragmentCompat,
  saved_instance_state : T?,
) -> Unit {
  self.as_dialog_fragment().on_view_state_restored(saved_instance_state)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#onActivityCreated(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PreferenceDialogFragmentCompat::on_activity_created(
  self : PreferenceDialogFragmentCompat,
  saved_instance_state : T?,
) -> Unit {
  self.as_dialog_fragment().on_activity_created(saved_instance_state)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#onStart()>
pub fn PreferenceDialogFragmentCompat::on_start(
  self : PreferenceDialogFragmentCompat,
) -> Unit {
  self.as_dialog_fragment().on_start()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#onStop()>
pub fn PreferenceDialogFragmentCompat::on_stop(
  self : PreferenceDialogFragmentCompat,
) -> Unit {
  self.as_dialog_fragment().on_stop()
}

///|
/// Remove dialog.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#onDestroyView()>
pub fn PreferenceDialogFragmentCompat::on_destroy_view(
  self : PreferenceDialogFragmentCompat,
) -> Unit {
  self.as_dialog_fragment().on_destroy_view()
}

///|
/// Overriding this method is no longer supported and this method will be made final in a future version of Fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getLifecycle()>
pub fn PreferenceDialogFragmentCompat::lifecycle(
  self : PreferenceDialogFragmentCompat,
) -> @AndroidxLifecycle.Lifecycle {
  self.as_fragment().lifecycle()
}

///|
/// Get a `LifecycleOwner` that represents the `#getView() Fragment's View` lifecycle.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getViewLifecycleOwner()>
pub fn PreferenceDialogFragmentCompat::view_lifecycle_owner(
  self : PreferenceDialogFragmentCompat,
) -> @AndroidxLifecycle.LifecycleOwner {
  self.as_fragment().view_lifecycle_owner()
}

///|
/// Retrieve a `LiveData` which allows you to observe the `#getViewLifecycleOwner() lifecycle of the Fragment's View`.
/// signature: ()Landroidx/lifecycle/LiveData<Landroidx/lifecycle/LifecycleOwner;>;
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getViewLifecycleOwnerLiveData()>
pub fn PreferenceDialogFragmentCompat::view_lifecycle_owner_live_data(
  self : PreferenceDialogFragmentCompat,
) -> @AndroidxLifecycle.LiveData[@AndroidxLifecycle.LifecycleOwner] {
  self.as_fragment().view_lifecycle_owner_live_data()
}

///|
/// Returns the `ViewModelStore` associated with this Fragment
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getViewModelStore()>
pub fn PreferenceDialogFragmentCompat::view_model_store(
  self : PreferenceDialogFragmentCompat,
) -> @AndroidxLifecycle.ViewModelStore {
  self.as_fragment().view_model_store()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getDefaultViewModelProviderFactory()>
pub fn PreferenceDialogFragmentCompat::default_view_model_provider_factory(
  self : PreferenceDialogFragmentCompat,
) -> @AndroidxLifecycle.ViewModelProvider_Factory {
  self.as_fragment().default_view_model_provider_factory()
}

///|
/// The `#getArguments() Fragment's arguments` when this is first called will be used as the defaults to any `androidx.lifecycle.SavedStateHandle` passed to a view model created using this
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getDefaultViewModelCreationExtras()>
pub fn PreferenceDialogFragmentCompat::default_view_model_creation_extras(
  self : PreferenceDialogFragmentCompat,
) -> @AndroidxLifecycleViewmodel.CreationExtras {
  self.as_fragment().default_view_model_creation_extras()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getSavedStateRegistry()>
pub fn PreferenceDialogFragmentCompat::saved_state_registry(
  self : PreferenceDialogFragmentCompat,
) -> @AndroidxSavedstate.SavedStateRegistry {
  self.as_fragment().saved_state_registry()
}

///|
/// Subclasses can not override equals().
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PreferenceDialogFragmentCompat::equals(
  self : PreferenceDialogFragmentCompat,
  o : T?,
) -> Bool {
  self.as_fragment().equals(o)
}

///|
/// Subclasses can not override hashCode().
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#hashCode()>
pub fn PreferenceDialogFragmentCompat::hash_code(
  self : PreferenceDialogFragmentCompat,
) -> Int32 {
  self.as_fragment().hash_code()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#toString()>
pub fn PreferenceDialogFragmentCompat::to_string_(
  self : PreferenceDialogFragmentCompat,
) -> String {
  self.as_fragment().to_string_()
}

///|
/// Return the identifier this fragment is known by.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getId()>
pub fn PreferenceDialogFragmentCompat::id(
  self : PreferenceDialogFragmentCompat,
) -> Int32 {
  self.as_fragment().id()
}

///|
/// Get the tag name of the fragment, if specified.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getTag()>
pub fn PreferenceDialogFragmentCompat::tag(
  self : PreferenceDialogFragmentCompat,
) -> String? {
  self.as_fragment().tag()
}

///|
/// Supply the construction arguments for this fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setArguments(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PreferenceDialogFragmentCompat::set_arguments(
  self : PreferenceDialogFragmentCompat,
  args_ : T?,
) -> Unit {
  self.as_fragment().set_arguments(args_)
}

///|
/// Return the arguments supplied when the fragment was instantiated, if any.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getArguments()>
pub fn PreferenceDialogFragmentCompat::arguments(
  self : PreferenceDialogFragmentCompat,
) -> @AndroidOs.Bundle? {
  self.as_fragment().arguments()
}

///|
/// Return the arguments supplied when the fragment was instantiated.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireArguments()>
pub fn PreferenceDialogFragmentCompat::require_arguments(
  self : PreferenceDialogFragmentCompat,
) -> @AndroidOs.Bundle {
  self.as_fragment().require_arguments()
}

///|
/// Returns true if this fragment is added and its state has already been saved by its host.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isStateSaved()>
pub fn PreferenceDialogFragmentCompat::is_state_saved(
  self : PreferenceDialogFragmentCompat,
) -> Bool {
  self.as_fragment().is_state_saved()
}

///|
/// Set the initial saved state that this Fragment should restore itself from when first being constructed, as returned by `FragmentManager#saveFragmentInstanceState(Fragment)` FragmentManager.saveFragmentInstanceState}.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setInitialSavedState(androidx.fragment.app.Fragment.SavedState)>
pub fn[T : @AndroidxFragmentApp.IsFragment_SavedState] PreferenceDialogFragmentCompat::set_initial_saved_state(
  self : PreferenceDialogFragmentCompat,
  state : T,
) -> Unit {
  self.as_fragment().set_initial_saved_state(state)
}

///|
/// Optional target for this fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setTargetFragment(androidx.fragment.app.Fragment,%20int)>
pub fn[T : @AndroidxFragmentApp.IsFragment] PreferenceDialogFragmentCompat::set_target_fragment(
  self : PreferenceDialogFragmentCompat,
  fragment : T?,
  request_code : Int32,
) -> Unit {
  self.as_fragment().set_target_fragment(fragment, request_code)
}

///|
/// Return the target fragment set by `#setTargetFragment`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getTargetFragment()>
pub fn PreferenceDialogFragmentCompat::target_fragment(
  self : PreferenceDialogFragmentCompat,
) -> @AndroidxFragmentApp.Fragment? {
  self.as_fragment().target_fragment()
}

///|
/// Return the target request code set by `#setTargetFragment`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getTargetRequestCode()>
pub fn PreferenceDialogFragmentCompat::target_request_code(
  self : PreferenceDialogFragmentCompat,
) -> Int32 {
  self.as_fragment().target_request_code()
}

///|
/// Return the `Context` this fragment is currently associated with.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getContext()>
pub fn PreferenceDialogFragmentCompat::context(
  self : PreferenceDialogFragmentCompat,
) -> @AndroidContent.Context? {
  self.as_fragment().context()
}

///|
/// Return the `Context` this fragment is currently associated with.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireContext()>
pub fn PreferenceDialogFragmentCompat::require_context(
  self : PreferenceDialogFragmentCompat,
) -> @AndroidContent.Context {
  self.as_fragment().require_context()
}

///|
/// Return the `FragmentActivity` this fragment is currently associated with.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getActivity()>
pub fn PreferenceDialogFragmentCompat::activity(
  self : PreferenceDialogFragmentCompat,
) -> @AndroidxFragmentApp.FragmentActivity? {
  self.as_fragment().activity()
}

///|
/// Return the `FragmentActivity` this fragment is currently associated with.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireActivity()>
pub fn PreferenceDialogFragmentCompat::require_activity(
  self : PreferenceDialogFragmentCompat,
) -> @AndroidxFragmentApp.FragmentActivity {
  self.as_fragment().require_activity()
}

///|
/// Return the host object of this fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getHost()>
pub fn PreferenceDialogFragmentCompat::host(
  self : PreferenceDialogFragmentCompat,
) -> @JavaLang.Object? {
  self.as_fragment().host()
}

///|
/// Return the host object of this fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireHost()>
pub fn PreferenceDialogFragmentCompat::require_host(
  self : PreferenceDialogFragmentCompat,
) -> @JavaLang.Object {
  self.as_fragment().require_host()
}

///|
/// Return requireActivity().getResources().
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getResources()>
pub fn PreferenceDialogFragmentCompat::resources(
  self : PreferenceDialogFragmentCompat,
) -> @AndroidContentRes.Resources {
  self.as_fragment().resources()
}

///|
/// Return a localized, styled CharSequence from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getText(int)>
pub fn PreferenceDialogFragmentCompat::get_text(
  self : PreferenceDialogFragmentCompat,
  res_id : Int32,
) -> @JavaLang.CharSequence {
  self.as_fragment().get_text(res_id)
}

///|
/// Return a localized string from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getString(int)>
pub fn PreferenceDialogFragmentCompat::get_string(
  self : PreferenceDialogFragmentCompat,
  res_id : Int32,
) -> String {
  self.as_fragment().get_string(res_id)
}

///|
/// Return a localized formatted string from the application's package's default string table, substituting the format arguments as defined in `java.util.Formatter` and `java.lang.String#format`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getString(int,%20java.lang.Object[])>
pub fn PreferenceDialogFragmentCompat::get_string_array_object(
  self : PreferenceDialogFragmentCompat,
  res_id : Int32,
  format_args : @JniRuntime.JObjectArray[@JavaLang.Object]?,
) -> String {
  self.as_fragment().get_string_array_object(res_id, format_args)
}

///|
/// Return the FragmentManager for interacting with fragments associated with this fragment's activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getFragmentManager()>
pub fn PreferenceDialogFragmentCompat::fragment_manager(
  self : PreferenceDialogFragmentCompat,
) -> @AndroidxFragmentApp.FragmentManager? {
  self.as_fragment().fragment_manager()
}

///|
/// Return the FragmentManager for interacting with fragments associated with this fragment's activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getParentFragmentManager()>
pub fn PreferenceDialogFragmentCompat::parent_fragment_manager(
  self : PreferenceDialogFragmentCompat,
) -> @AndroidxFragmentApp.FragmentManager {
  self.as_fragment().parent_fragment_manager()
}

///|
/// Return the FragmentManager for interacting with fragments associated with this fragment's activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireFragmentManager()>
pub fn PreferenceDialogFragmentCompat::require_fragment_manager(
  self : PreferenceDialogFragmentCompat,
) -> @AndroidxFragmentApp.FragmentManager {
  self.as_fragment().require_fragment_manager()
}

///|
/// Return a private FragmentManager for placing and managing Fragments inside of this Fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getChildFragmentManager()>
pub fn PreferenceDialogFragmentCompat::child_fragment_manager(
  self : PreferenceDialogFragmentCompat,
) -> @AndroidxFragmentApp.FragmentManager {
  self.as_fragment().child_fragment_manager()
}

///|
/// Returns the parent Fragment containing this Fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getParentFragment()>
pub fn PreferenceDialogFragmentCompat::parent_fragment(
  self : PreferenceDialogFragmentCompat,
) -> @AndroidxFragmentApp.Fragment? {
  self.as_fragment().parent_fragment()
}

///|
/// Returns the parent Fragment containing this Fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireParentFragment()>
pub fn PreferenceDialogFragmentCompat::require_parent_fragment(
  self : PreferenceDialogFragmentCompat,
) -> @AndroidxFragmentApp.Fragment {
  self.as_fragment().require_parent_fragment()
}

///|
/// Return true if the fragment is currently added to its activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isAdded()>
pub fn PreferenceDialogFragmentCompat::is_added(
  self : PreferenceDialogFragmentCompat,
) -> Bool {
  self.as_fragment().is_added()
}

///|
/// Return true if the fragment has been explicitly detached from the UI.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isDetached()>
pub fn PreferenceDialogFragmentCompat::is_detached(
  self : PreferenceDialogFragmentCompat,
) -> Bool {
  self.as_fragment().is_detached()
}

///|
/// Return true if this fragment is currently being removed from its activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isRemoving()>
pub fn PreferenceDialogFragmentCompat::is_removing(
  self : PreferenceDialogFragmentCompat,
) -> Bool {
  self.as_fragment().is_removing()
}

///|
/// Return true if the layout is included as part of an activity view hierarchy via the &lt;fragment&gt; tag.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isInLayout()>
pub fn PreferenceDialogFragmentCompat::is_in_layout(
  self : PreferenceDialogFragmentCompat,
) -> Bool {
  self.as_fragment().is_in_layout()
}

///|
/// Return true if the fragment is in the resumed state.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isResumed()>
pub fn PreferenceDialogFragmentCompat::is_resumed(
  self : PreferenceDialogFragmentCompat,
) -> Bool {
  self.as_fragment().is_resumed()
}

///|
/// Return true if the fragment is currently visible to the user.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isVisible()>
pub fn PreferenceDialogFragmentCompat::is_visible(
  self : PreferenceDialogFragmentCompat,
) -> Bool {
  self.as_fragment().is_visible()
}

///|
/// Return true if the fragment has been hidden.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isHidden()>
pub fn PreferenceDialogFragmentCompat::is_hidden(
  self : PreferenceDialogFragmentCompat,
) -> Bool {
  self.as_fragment().is_hidden()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#hasOptionsMenu()>
pub fn PreferenceDialogFragmentCompat::has_options_menu(
  self : PreferenceDialogFragmentCompat,
) -> Bool {
  self.as_fragment().has_options_menu()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isMenuVisible()>
pub fn PreferenceDialogFragmentCompat::is_menu_visible(
  self : PreferenceDialogFragmentCompat,
) -> Bool {
  self.as_fragment().is_menu_visible()
}

///|
/// Called when the hidden state (as returned by `#isHidden()` of the fragment or another fragment in its hierarchy has changed.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onHiddenChanged(boolean)>
pub fn PreferenceDialogFragmentCompat::on_hidden_changed(
  self : PreferenceDialogFragmentCompat,
  hidden : Bool,
) -> Unit {
  self.as_fragment().on_hidden_changed(hidden)
}

///|
/// Control whether a fragment instance is retained across Activity re-creation (such as from a configuration change).
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setRetainInstance(boolean)>
pub fn PreferenceDialogFragmentCompat::set_retain_instance(
  self : PreferenceDialogFragmentCompat,
  retain : Bool,
) -> Unit {
  self.as_fragment().set_retain_instance(retain)
}

///|
/// Returns true if this fragment instance's state will be retained across configuration changes, and false if it will not.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getRetainInstance()>
pub fn PreferenceDialogFragmentCompat::retain_instance(
  self : PreferenceDialogFragmentCompat,
) -> Bool {
  self.as_fragment().retain_instance()
}

///|
/// Report that this fragment would like to participate in populating the options menu by receiving a call to `#onCreateOptionsMenu` and related methods.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setHasOptionsMenu(boolean)>
pub fn PreferenceDialogFragmentCompat::set_has_options_menu(
  self : PreferenceDialogFragmentCompat,
  has_menu : Bool,
) -> Unit {
  self.as_fragment().set_has_options_menu(has_menu)
}

///|
/// Set a hint for whether this fragment's menu should be visible.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setMenuVisibility(boolean)>
pub fn PreferenceDialogFragmentCompat::set_menu_visibility(
  self : PreferenceDialogFragmentCompat,
  menu_visible : Bool,
) -> Unit {
  self.as_fragment().set_menu_visibility(menu_visible)
}

///|
/// Set a hint to the system about whether this fragment's UI is currently visible to the user.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setUserVisibleHint(boolean)>
pub fn PreferenceDialogFragmentCompat::set_user_visible_hint(
  self : PreferenceDialogFragmentCompat,
  is_visible_to_user : Bool,
) -> Unit {
  self.as_fragment().set_user_visible_hint(is_visible_to_user)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getUserVisibleHint()>
pub fn PreferenceDialogFragmentCompat::user_visible_hint(
  self : PreferenceDialogFragmentCompat,
) -> Bool {
  self.as_fragment().user_visible_hint()
}

///|
/// Return the LoaderManager for this fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getLoaderManager()>
pub fn PreferenceDialogFragmentCompat::loader_manager(
  self : PreferenceDialogFragmentCompat,
) -> @AndroidxLoaderApp.LoaderManager {
  self.as_fragment().loader_manager()
}

///|
/// Call `Activity#startActivity(Intent)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#startActivity(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] PreferenceDialogFragmentCompat::start_activity(
  self : PreferenceDialogFragmentCompat,
  intent : T,
) -> Unit {
  self.as_fragment().start_activity(intent)
}

///|
/// Call `Activity#startActivity(Intent, Bundle)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#startActivity(android.content.Intent,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsBundle] PreferenceDialogFragmentCompat::start_activity_bundle(
  self : PreferenceDialogFragmentCompat,
  intent : T0,
  options : T1?,
) -> Unit {
  self.as_fragment().start_activity_bundle(intent, options)
}

///|
/// Call `Activity#startActivityForResult(Intent, int)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#startActivityForResult(android.content.Intent,%20int)>
pub fn[T : @AndroidContent.IsIntent] PreferenceDialogFragmentCompat::start_activity_for_result(
  self : PreferenceDialogFragmentCompat,
  intent : T,
  request_code : Int32,
) -> Unit {
  self.as_fragment().start_activity_for_result(intent, request_code)
}

///|
/// Call `Activity#startActivityForResult(Intent, int, Bundle)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#startActivityForResult(android.content.Intent,%20int,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @AndroidOs.IsBundle] PreferenceDialogFragmentCompat::start_activity_for_result_bundle(
  self : PreferenceDialogFragmentCompat,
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
] PreferenceDialogFragmentCompat::start_intent_sender_for_result(
  self : PreferenceDialogFragmentCompat,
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
pub fn[T : @AndroidContent.IsIntent] PreferenceDialogFragmentCompat::on_activity_result(
  self : PreferenceDialogFragmentCompat,
  request_code : Int32,
  result_code : Int32,
  data : T?,
) -> Unit {
  self.as_fragment().on_activity_result(request_code, result_code, data)
}

///|
/// Requests permissions to be granted to this application.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requestPermissions(java.lang.String[],%20int)>
pub fn PreferenceDialogFragmentCompat::request_permissions(
  self : PreferenceDialogFragmentCompat,
  permissions : @JniRuntime.JObjectArray[@JavaLang.JString],
  request_code : Int32,
) -> Unit {
  self.as_fragment().request_permissions(permissions, request_code)
}

///|
/// Callback for the result from requesting permissions.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onRequestPermissionsResult(int,%20java.lang.String[],%20int[])>
pub fn PreferenceDialogFragmentCompat::on_request_permissions_result(
  self : PreferenceDialogFragmentCompat,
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
pub fn PreferenceDialogFragmentCompat::should_show_request_permission_rationale(
  self : PreferenceDialogFragmentCompat,
  permission : String,
) -> Bool {
  self.as_fragment().should_show_request_permission_rationale(permission)
}

///|
/// Returns the cached LayoutInflater used to inflate Views of this Fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getLayoutInflater()>
pub fn PreferenceDialogFragmentCompat::layout_inflater(
  self : PreferenceDialogFragmentCompat,
) -> @AndroidView.LayoutInflater {
  self.as_fragment().layout_inflater()
}

///|
/// Override `#onGetLayoutInflater(Bundle)` when you need to change the LayoutInflater or call `#getLayoutInflater()` when you want to retrieve the current LayoutInflater.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getLayoutInflater(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PreferenceDialogFragmentCompat::get_layout_inflater(
  self : PreferenceDialogFragmentCompat,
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
] PreferenceDialogFragmentCompat::on_inflate_context_attribute_set_bundle(
  self : PreferenceDialogFragmentCompat,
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
] PreferenceDialogFragmentCompat::on_inflate(
  self : PreferenceDialogFragmentCompat,
  activity : T0,
  attrs : T1,
  saved_instance_state : T2?,
) -> Unit {
  self.as_fragment().on_inflate(activity, attrs, saved_instance_state)
}

///|
/// Called when a fragment is attached as a child of this fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onAttachFragment(androidx.fragment.app.Fragment)>
pub fn[T : @AndroidxFragmentApp.IsFragment] PreferenceDialogFragmentCompat::on_attach_fragment(
  self : PreferenceDialogFragmentCompat,
  child_fragment : T,
) -> Unit {
  self.as_fragment().on_attach_fragment(child_fragment)
}

///|
/// Called when a fragment is first attached to its activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onAttach(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] PreferenceDialogFragmentCompat::on_attach(
  self : PreferenceDialogFragmentCompat,
  activity : T,
) -> Unit {
  self.as_fragment().on_attach(activity)
}

///|
/// Called when a fragment loads an animation.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onCreateAnimation(int,%20boolean,%20int)>
pub fn PreferenceDialogFragmentCompat::on_create_animation(
  self : PreferenceDialogFragmentCompat,
  transit : Int32,
  enter : Bool,
  next_anim : Int32,
) -> @AndroidViewAnimation.Animation? {
  self.as_fragment().on_create_animation(transit, enter, next_anim)
}

///|
/// Called when a fragment loads an animator.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onCreateAnimator(int,%20boolean,%20int)>
pub fn PreferenceDialogFragmentCompat::on_create_animator(
  self : PreferenceDialogFragmentCompat,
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
] PreferenceDialogFragmentCompat::on_create_view(
  self : PreferenceDialogFragmentCompat,
  inflater : T0,
  container : T1?,
  saved_instance_state : T2?,
) -> @AndroidView.View? {
  self.as_fragment().on_create_view(inflater, container, saved_instance_state)
}

///|
/// Called immediately after `#onCreateView(LayoutInflater, ViewGroup, Bundle)` has returned, but before any saved state has been restored in to the view.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onViewCreated(android.view.View,%20android.os.Bundle)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidOs.IsBundle] PreferenceDialogFragmentCompat::on_view_created(
  self : PreferenceDialogFragmentCompat,
  view : T0,
  saved_instance_state : T1?,
) -> Unit {
  self.as_fragment().on_view_created(view, saved_instance_state)
}

///|
/// Get the root view for the fragment's layout (the one returned by `#onCreateView`), if provided.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getView()>
pub fn PreferenceDialogFragmentCompat::view(
  self : PreferenceDialogFragmentCompat,
) -> @AndroidView.View? {
  self.as_fragment().view()
}

///|
/// Get the root view for the fragment's layout (the one returned by `#onCreateView`).
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireView()>
pub fn PreferenceDialogFragmentCompat::require_view(
  self : PreferenceDialogFragmentCompat,
) -> @AndroidView.View {
  self.as_fragment().require_view()
}

///|
/// Called when the fragment is visible to the user and actively running.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onResume()>
pub fn PreferenceDialogFragmentCompat::on_resume(
  self : PreferenceDialogFragmentCompat,
) -> Unit {
  self.as_fragment().on_resume()
}

///|
/// Called when the Fragment's activity changes from fullscreen mode to multi-window mode and visa-versa.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onMultiWindowModeChanged(boolean)>
pub fn PreferenceDialogFragmentCompat::on_multi_window_mode_changed(
  self : PreferenceDialogFragmentCompat,
  is_in_multi_window_mode : Bool,
) -> Unit {
  self.as_fragment().on_multi_window_mode_changed(is_in_multi_window_mode)
}

///|
/// Called by the system when the activity changes to and from picture-in-picture mode.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onPictureInPictureModeChanged(boolean)>
pub fn PreferenceDialogFragmentCompat::on_picture_in_picture_mode_changed(
  self : PreferenceDialogFragmentCompat,
  is_in_picture_in_picture_mode : Bool,
) -> Unit {
  self
  .as_fragment()
  .on_picture_in_picture_mode_changed(is_in_picture_in_picture_mode)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] PreferenceDialogFragmentCompat::on_configuration_changed(
  self : PreferenceDialogFragmentCompat,
  new_config : T,
) -> Unit {
  self.as_fragment().on_configuration_changed(new_config)
}

///|
/// Callback for when the primary navigation state of this Fragment has changed.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onPrimaryNavigationFragmentChanged(boolean)>
pub fn PreferenceDialogFragmentCompat::on_primary_navigation_fragment_changed(
  self : PreferenceDialogFragmentCompat,
  is_primary_navigation_fragment : Bool,
) -> Unit {
  self
  .as_fragment()
  .on_primary_navigation_fragment_changed(is_primary_navigation_fragment)
}

///|
/// Called when the Fragment is no longer resumed.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onPause()>
pub fn PreferenceDialogFragmentCompat::on_pause(
  self : PreferenceDialogFragmentCompat,
) -> Unit {
  self.as_fragment().on_pause()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onLowMemory()>
pub fn PreferenceDialogFragmentCompat::on_low_memory(
  self : PreferenceDialogFragmentCompat,
) -> Unit {
  self.as_fragment().on_low_memory()
}

///|
/// Called when the fragment is no longer in use.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onDestroy()>
pub fn PreferenceDialogFragmentCompat::on_destroy(
  self : PreferenceDialogFragmentCompat,
) -> Unit {
  self.as_fragment().on_destroy()
}

///|
/// Initialize the contents of the Fragment host's standard options menu.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onCreateOptionsMenu(android.view.Menu,%20android.view.MenuInflater)>
pub fn[T0 : @AndroidView.IsMenu, T1 : @AndroidView.IsMenuInflater] PreferenceDialogFragmentCompat::on_create_options_menu(
  self : PreferenceDialogFragmentCompat,
  menu : T0,
  inflater : T1,
) -> Unit {
  self.as_fragment().on_create_options_menu(menu, inflater)
}

///|
/// Prepare the Fragment host's standard options menu to be displayed.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onPrepareOptionsMenu(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] PreferenceDialogFragmentCompat::on_prepare_options_menu(
  self : PreferenceDialogFragmentCompat,
  menu : T,
) -> Unit {
  self.as_fragment().on_prepare_options_menu(menu)
}

///|
/// Called when this fragment's option menu items are no longer being included in the overall options menu.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onDestroyOptionsMenu()>
pub fn PreferenceDialogFragmentCompat::on_destroy_options_menu(
  self : PreferenceDialogFragmentCompat,
) -> Unit {
  self.as_fragment().on_destroy_options_menu()
}

///|
/// This hook is called whenever an item in your options menu is selected.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onOptionsItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] PreferenceDialogFragmentCompat::on_options_item_selected(
  self : PreferenceDialogFragmentCompat,
  item : T,
) -> Bool {
  self.as_fragment().on_options_item_selected(item)
}

///|
/// This hook is called whenever the options menu is being closed (either by the user canceling the menu with the back/menu button, or when an item is selected).
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onOptionsMenuClosed(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] PreferenceDialogFragmentCompat::on_options_menu_closed(
  self : PreferenceDialogFragmentCompat,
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
] PreferenceDialogFragmentCompat::on_create_context_menu(
  self : PreferenceDialogFragmentCompat,
  menu : T0,
  v : T1,
  menu_info : T2?,
) -> Unit {
  self.as_fragment().on_create_context_menu(menu, v, menu_info)
}

///|
/// Registers a context menu to be shown for the given view (multiple views can show the context menu).
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#registerForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] PreferenceDialogFragmentCompat::register_for_context_menu(
  self : PreferenceDialogFragmentCompat,
  view : T,
) -> Unit {
  self.as_fragment().register_for_context_menu(view)
}

///|
/// Prevents a context menu to be shown for the given view.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#unregisterForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] PreferenceDialogFragmentCompat::unregister_for_context_menu(
  self : PreferenceDialogFragmentCompat,
  view : T,
) -> Unit {
  self.as_fragment().unregister_for_context_menu(view)
}

///|
/// This hook is called whenever an item in a context menu is selected.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onContextItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] PreferenceDialogFragmentCompat::on_context_item_selected(
  self : PreferenceDialogFragmentCompat,
  item : T,
) -> Bool {
  self.as_fragment().on_context_item_selected(item)
}

///|
/// When custom transitions are used with Fragments, the enter transition callback is called when this Fragment is attached or detached when not popping the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setEnterSharedElementCallback(androidx.core.app.SharedElementCallback)>
pub fn[T : @AndroidxCoreApp.IsSharedElementCallback] PreferenceDialogFragmentCompat::set_enter_shared_element_callback(
  self : PreferenceDialogFragmentCompat,
  callback : T?,
) -> Unit {
  self.as_fragment().set_enter_shared_element_callback(callback)
}

///|
/// When custom transitions are used with Fragments, the exit transition callback is called when this Fragment is attached or detached when popping the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setExitSharedElementCallback(androidx.core.app.SharedElementCallback)>
pub fn[T : @AndroidxCoreApp.IsSharedElementCallback] PreferenceDialogFragmentCompat::set_exit_shared_element_callback(
  self : PreferenceDialogFragmentCompat,
  callback : T?,
) -> Unit {
  self.as_fragment().set_exit_shared_element_callback(callback)
}

///|
/// Sets the Transition that will be used to move Views into the initial scene.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setEnterTransition(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PreferenceDialogFragmentCompat::set_enter_transition(
  self : PreferenceDialogFragmentCompat,
  transition : T?,
) -> Unit {
  self.as_fragment().set_enter_transition(transition)
}

///|
/// Returns the Transition that will be used to move Views into the initial scene.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getEnterTransition()>
pub fn PreferenceDialogFragmentCompat::enter_transition(
  self : PreferenceDialogFragmentCompat,
) -> @JavaLang.Object? {
  self.as_fragment().enter_transition()
}

///|
/// Sets the Transition that will be used to move Views out of the scene when the Fragment is preparing to be removed, hidden, or detached because of popping the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setReturnTransition(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PreferenceDialogFragmentCompat::set_return_transition(
  self : PreferenceDialogFragmentCompat,
  transition : T?,
) -> Unit {
  self.as_fragment().set_return_transition(transition)
}

///|
/// Returns the Transition that will be used to move Views out of the scene when the Fragment is preparing to be removed, hidden, or detached because of popping the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getReturnTransition()>
pub fn PreferenceDialogFragmentCompat::return_transition(
  self : PreferenceDialogFragmentCompat,
) -> @JavaLang.Object? {
  self.as_fragment().return_transition()
}

///|
/// Sets the Transition that will be used to move Views out of the scene when the fragment is removed, hidden, or detached when not popping the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setExitTransition(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PreferenceDialogFragmentCompat::set_exit_transition(
  self : PreferenceDialogFragmentCompat,
  transition : T?,
) -> Unit {
  self.as_fragment().set_exit_transition(transition)
}

///|
/// Returns the Transition that will be used to move Views out of the scene when the fragment is removed, hidden, or detached when not popping the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getExitTransition()>
pub fn PreferenceDialogFragmentCompat::exit_transition(
  self : PreferenceDialogFragmentCompat,
) -> @JavaLang.Object? {
  self.as_fragment().exit_transition()
}

///|
/// Sets the Transition that will be used to move Views in to the scene when returning due to popping a back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setReenterTransition(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PreferenceDialogFragmentCompat::set_reenter_transition(
  self : PreferenceDialogFragmentCompat,
  transition : T?,
) -> Unit {
  self.as_fragment().set_reenter_transition(transition)
}

///|
/// Returns the Transition that will be used to move Views in to the scene when returning due to popping a back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getReenterTransition()>
pub fn PreferenceDialogFragmentCompat::reenter_transition(
  self : PreferenceDialogFragmentCompat,
) -> @JavaLang.Object? {
  self.as_fragment().reenter_transition()
}

///|
/// Sets the Transition that will be used for shared elements transferred into the content Scene.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setSharedElementEnterTransition(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PreferenceDialogFragmentCompat::set_shared_element_enter_transition(
  self : PreferenceDialogFragmentCompat,
  transition : T?,
) -> Unit {
  self.as_fragment().set_shared_element_enter_transition(transition)
}

///|
/// Returns the Transition that will be used for shared elements transferred into the content Scene.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getSharedElementEnterTransition()>
pub fn PreferenceDialogFragmentCompat::shared_element_enter_transition(
  self : PreferenceDialogFragmentCompat,
) -> @JavaLang.Object? {
  self.as_fragment().shared_element_enter_transition()
}

///|
/// Sets the Transition that will be used for shared elements transferred back during a pop of the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setSharedElementReturnTransition(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PreferenceDialogFragmentCompat::set_shared_element_return_transition(
  self : PreferenceDialogFragmentCompat,
  transition : T?,
) -> Unit {
  self.as_fragment().set_shared_element_return_transition(transition)
}

///|
/// Return the Transition that will be used for shared elements transferred back during a pop of the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getSharedElementReturnTransition()>
pub fn PreferenceDialogFragmentCompat::shared_element_return_transition(
  self : PreferenceDialogFragmentCompat,
) -> @JavaLang.Object? {
  self.as_fragment().shared_element_return_transition()
}

///|
/// Sets whether the the exit transition and enter transition overlap or not.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setAllowEnterTransitionOverlap(boolean)>
pub fn PreferenceDialogFragmentCompat::set_allow_enter_transition_overlap(
  self : PreferenceDialogFragmentCompat,
  allow : Bool,
) -> Unit {
  self.as_fragment().set_allow_enter_transition_overlap(allow)
}

///|
/// Returns whether the the exit transition and enter transition overlap or not.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getAllowEnterTransitionOverlap()>
pub fn PreferenceDialogFragmentCompat::allow_enter_transition_overlap(
  self : PreferenceDialogFragmentCompat,
) -> Bool {
  self.as_fragment().allow_enter_transition_overlap()
}

///|
/// Sets whether the the return transition and reenter transition overlap or not.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setAllowReturnTransitionOverlap(boolean)>
pub fn PreferenceDialogFragmentCompat::set_allow_return_transition_overlap(
  self : PreferenceDialogFragmentCompat,
  allow : Bool,
) -> Unit {
  self.as_fragment().set_allow_return_transition_overlap(allow)
}

///|
/// Returns whether the the return transition and reenter transition overlap or not.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getAllowReturnTransitionOverlap()>
pub fn PreferenceDialogFragmentCompat::allow_return_transition_overlap(
  self : PreferenceDialogFragmentCompat,
) -> Bool {
  self.as_fragment().allow_return_transition_overlap()
}

///|
/// Postpone the entering Fragment transition until `#startPostponedEnterTransition()` or `FragmentManager#executePendingTransactions()` has been called.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#postponeEnterTransition()>
pub fn PreferenceDialogFragmentCompat::postpone_enter_transition(
  self : PreferenceDialogFragmentCompat,
) -> Unit {
  self.as_fragment().postpone_enter_transition()
}

///|
/// Postpone the entering Fragment transition for a given amount of time and then call `#startPostponedEnterTransition()`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#postponeEnterTransition(long,%20java.util.concurrent.TimeUnit)>
pub fn[T : @JavaUtilConcurrent.IsTimeUnit] PreferenceDialogFragmentCompat::postpone_enter_transition_long_time_unit(
  self : PreferenceDialogFragmentCompat,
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
pub fn PreferenceDialogFragmentCompat::start_postponed_enter_transition(
  self : PreferenceDialogFragmentCompat,
) -> Unit {
  self.as_fragment().start_postponed_enter_transition()
}

///|
/// Print the Fragments's state into the given stream.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#dump(java.lang.String,%20java.io.FileDescriptor,%20java.io.PrintWriter,%20java.lang.String[])>
pub fn[T1 : @JavaIo.IsFileDescriptor, T2 : @JavaIo.IsPrintWriter] PreferenceDialogFragmentCompat::dump(
  self : PreferenceDialogFragmentCompat,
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
pub fn[I, O, T : @AndroidxActivityResult.IsActivityResultCallback] PreferenceDialogFragmentCompat::register_for_activity_result(
  self : PreferenceDialogFragmentCompat,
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
] PreferenceDialogFragmentCompat::register_for_activity_result_activity_result_registry_activity_result_callback(
  self : PreferenceDialogFragmentCompat,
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
pub fn PreferenceDialogFragmentCompat::peek_available_context(
  self : PreferenceDialogFragmentCompat,
) -> @AndroidContent.Context? {
  self.as_fragment().peek_available_context()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#addOnContextAvailableListener(androidx.activity.contextaware.OnContextAvailableListener)>
pub fn[T : @AndroidxActivityContextaware.IsOnContextAvailableListener] PreferenceDialogFragmentCompat::add_on_context_available_listener(
  self : PreferenceDialogFragmentCompat,
  listener : T,
) -> Unit {
  self.as_fragment().add_on_context_available_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#removeOnContextAvailableListener(androidx.activity.contextaware.OnContextAvailableListener)>
pub fn[T : @AndroidxActivityContextaware.IsOnContextAvailableListener] PreferenceDialogFragmentCompat::remove_on_context_available_listener(
  self : PreferenceDialogFragmentCompat,
  listener : T,
) -> Unit {
  self.as_fragment().remove_on_context_available_listener(listener)
}
