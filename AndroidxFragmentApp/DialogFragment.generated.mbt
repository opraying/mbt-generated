///|
/// A fragment that displays a dialog window, floating in the foreground of its activity's window.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment>
/// java: androidx.fragment.app.DialogFragment
pub struct DialogFragment(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DialogFragment with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DialogFragment with fn from_jobject(obj) {
  DialogFragment(obj)
}

///|
pub impl @JniRuntime.JavaObject for DialogFragment with fn static_class_name() {
  Some(b"androidx/fragment/app/DialogFragment")
}

///|
pub impl Eq for DialogFragment with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DialogFragment with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DialogFragment with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DialogFragment with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DialogFragment with Eq::{equal, not_equal}

///|
pub extend DialogFragment with Hash::{hash_combine, hash}

///|
pub extend DialogFragment with Show::{output, to_string}

///|
pub impl @debug.Debug for DialogFragment with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DialogFragment",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DialogFragment with @debug.Debug::{to_repr}

///|
pub(open) trait IsDialogFragment {
  fn as_dialog_fragment(Self) -> DialogFragment
}

///|
pub impl IsDialogFragment for DialogFragment with fn as_dialog_fragment(self) {
  self
}

///|
pub extend DialogFragment with IsDialogFragment::{as_dialog_fragment}

///|
pub impl @AndroidContent.IsComponentCallbacks for DialogFragment with fn as_component_callbacks(
  self,
) {
  @AndroidContent.ComponentCallbacks::from_jobject(self.0)
}

///|
pub extend DialogFragment with @AndroidContent.IsComponentCallbacks::{
  as_component_callbacks,
}

///|
pub impl @AndroidContent.IsDialogInterface_OnCancelListener for DialogFragment with fn as_dialog_interface_on_cancel_listener(
  self,
) {
  @AndroidContent.DialogInterface_OnCancelListener::from_jobject(self.0)
}

///|
pub extend DialogFragment with @AndroidContent.IsDialogInterface_OnCancelListener::{
  as_dialog_interface_on_cancel_listener,
}

///|
pub impl @AndroidContent.IsDialogInterface_OnDismissListener for DialogFragment with fn as_dialog_interface_on_dismiss_listener(
  self,
) {
  @AndroidContent.DialogInterface_OnDismissListener::from_jobject(self.0)
}

///|
pub extend DialogFragment with @AndroidContent.IsDialogInterface_OnDismissListener::{
  as_dialog_interface_on_dismiss_listener,
}

///|
pub impl @AndroidView.IsView_OnCreateContextMenuListener for DialogFragment with fn as_view_on_create_context_menu_listener(
  self,
) {
  @AndroidView.View_OnCreateContextMenuListener::from_jobject(self.0)
}

///|
pub extend DialogFragment with @AndroidView.IsView_OnCreateContextMenuListener::{
  as_view_on_create_context_menu_listener,
}

///|
pub impl @AndroidxActivityContextaware.IsContextAware for DialogFragment with fn as_context_aware(
  self,
) {
  @AndroidxActivityContextaware.ContextAware::from_jobject(self.0)
}

///|
pub extend DialogFragment with @AndroidxActivityContextaware.IsContextAware::{
  as_context_aware,
}

///|
pub impl @AndroidxActivityResult.IsActivityResultCaller for DialogFragment with fn as_activity_result_caller(
  self,
) {
  @AndroidxActivityResult.ActivityResultCaller::from_jobject(self.0)
}

///|
pub extend DialogFragment with @AndroidxActivityResult.IsActivityResultCaller::{
  as_activity_result_caller,
}

///|
pub impl IsFragment for DialogFragment with fn as_fragment(self) {
  Fragment::from_jobject(self.0)
}

///|
pub extend DialogFragment with IsFragment::{as_fragment}

///|
pub impl @AndroidxLifecycle.IsHasDefaultViewModelProviderFactory for DialogFragment with fn as_has_default_view_model_provider_factory(
  self,
) {
  @AndroidxLifecycle.HasDefaultViewModelProviderFactory::from_jobject(self.0)
}

///|
pub extend DialogFragment with @AndroidxLifecycle.IsHasDefaultViewModelProviderFactory::{
  as_has_default_view_model_provider_factory,
}

///|
pub impl @AndroidxLifecycle.IsLifecycleOwner for DialogFragment with fn as_lifecycle_owner(
  self,
) {
  @AndroidxLifecycle.LifecycleOwner::from_jobject(self.0)
}

///|
pub extend DialogFragment with @AndroidxLifecycle.IsLifecycleOwner::{
  as_lifecycle_owner,
}

///|
pub impl @AndroidxLifecycle.IsViewModelStoreOwner for DialogFragment with fn as_view_model_store_owner(
  self,
) {
  @AndroidxLifecycle.ViewModelStoreOwner::from_jobject(self.0)
}

///|
pub extend DialogFragment with @AndroidxLifecycle.IsViewModelStoreOwner::{
  as_view_model_store_owner,
}

///|
pub impl @AndroidxSavedstate.IsSavedStateRegistryOwner for DialogFragment with fn as_saved_state_registry_owner(
  self,
) {
  @AndroidxSavedstate.SavedStateRegistryOwner::from_jobject(self.0)
}

///|
pub extend DialogFragment with @AndroidxSavedstate.IsSavedStateRegistryOwner::{
  as_saved_state_registry_owner,
}

///|
pub impl @JavaLang.IsObject for DialogFragment with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DialogFragment with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#STYLE_NORMAL>
pub const DialogFragment_STYLE_NORMAL : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#STYLE_NO_FRAME>
pub const DialogFragment_STYLE_NO_FRAME : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#STYLE_NO_INPUT>
pub const DialogFragment_STYLE_NO_INPUT : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#STYLE_NO_TITLE>
pub const DialogFragment_STYLE_NO_TITLE : Int32 = 1

///|
let m_dialog_fragment__dialog : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/DialogFragment", b"getDialog", b"()Landroid/app/Dialog;",
  false,
)

///|
/// Return the `Dialog` this fragment is currently controlling.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#getDialog()>
pub fn DialogFragment::dialog(self : DialogFragment) -> @AndroidApp.Dialog? {
  let value = m_dialog_fragment__dialog.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidApp.Dialog::from_jobject(obj))
  }
}

///|
let m_dialog_fragment__dismiss : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/DialogFragment", b"dismiss", b"()V", false,
)

///|
/// Dismiss the fragment and its dialog.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#dismiss()>
pub fn DialogFragment::dismiss(self : DialogFragment) -> Unit {
  m_dialog_fragment__dismiss.invoke_void_0(self.0)
}

///|
let m_dialog_fragment__dismiss_allowing_state_loss : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/DialogFragment", b"dismissAllowingStateLoss", b"()V", false,
)

///|
/// Version of `#dismiss()` that uses `FragmentTransaction#commitAllowingStateLoss()` FragmentTransaction.commitAllowingStateLoss()}.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#dismissAllowingStateLoss()>
pub fn DialogFragment::dismiss_allowing_state_loss(
  self : DialogFragment,
) -> Unit {
  m_dialog_fragment__dismiss_allowing_state_loss.invoke_void_0(self.0)
}

///|
let m_dialog_fragment__dismiss_now : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/DialogFragment", b"dismissNow", b"()V", false,
)

///|
/// Version of `#dismiss()` that uses `FragmentTransaction#commitNow()`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#dismissNow()>
pub fn DialogFragment::dismiss_now(self : DialogFragment) -> Unit {
  m_dialog_fragment__dismiss_now.invoke_void_0(self.0)
}

///|
let m_dialog_fragment__is_cancelable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/DialogFragment", b"isCancelable", b"()Z", false,
)

///|
/// Return the current value of `#setCancelable(boolean)`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#isCancelable()>
pub fn DialogFragment::is_cancelable(self : DialogFragment) -> Bool {
  let value = m_dialog_fragment__is_cancelable.invoke_bool_0(self.0)
  value
}

///|
let m_dialog_fragment__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/DialogFragment", b"<init>", b"()V", false,
)

///|
/// Constructor used by the default `FragmentFactory`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#DialogFragment()>
pub fn DialogFragment::new() -> DialogFragment {
  let made = m_dialog_fragment__new.invoke_new_0()
  match made {
    Some(obj) => DialogFragment::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DialogFragment::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_dialog_fragment__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/DialogFragment", b"<init>", b"(I)V", false,
)

///|
/// Alternate constructor that can be called from your default, no argument constructor to provide a default layout that will be inflated by `#onCreateView(LayoutInflater, ViewGroup, Bundle)`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#DialogFragment(int)>
pub fn DialogFragment::new_int(content_layout_id : Int32) -> DialogFragment {
  let made = m_dialog_fragment__new_int.invoke_new_i32(content_layout_id)
  match made {
    Some(obj) => DialogFragment::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DialogFragment::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_dialog_fragment__on_activity_created : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/DialogFragment", b"onActivityCreated", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#onActivityCreated(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] DialogFragment::on_activity_created(
  self : DialogFragment,
  saved_instance_state : T?,
) -> Unit {
  let held0 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_dialog_fragment__on_activity_created.invoke_void_obj(self.0, held0)
}

///|
let m_dialog_fragment__on_attach_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/DialogFragment", b"onAttach", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#onAttach(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] DialogFragment::on_attach_context(
  self : DialogFragment,
  context : T,
) -> Unit {
  m_dialog_fragment__on_attach_context.invoke_void_obj(
    self.0,
    context.as_context().as_jobject(),
  )
}

///|
let m_dialog_fragment__on_cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/DialogFragment", b"onCancel", b"(Landroid/content/DialogInterface;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#onCancel(android.content.DialogInterface)>
pub fn[T : @AndroidContent.IsDialogInterface] DialogFragment::on_cancel(
  self : DialogFragment,
  dialog : T,
) -> Unit {
  m_dialog_fragment__on_cancel.invoke_void_obj(
    self.0,
    dialog.as_dialog_interface().as_jobject(),
  )
}

///|
let m_dialog_fragment__on_create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/DialogFragment", b"onCreate", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#onCreate(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] DialogFragment::on_create(
  self : DialogFragment,
  saved_instance_state : T?,
) -> Unit {
  let held0 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_dialog_fragment__on_create.invoke_void_obj(self.0, held0)
}

///|
let m_dialog_fragment__on_create_dialog : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/DialogFragment", b"onCreateDialog", b"(Landroid/os/Bundle;)Landroid/app/Dialog;",
  false,
)

///|
/// Override to build your own custom Dialog container.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#onCreateDialog(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] DialogFragment::on_create_dialog(
  self : DialogFragment,
  saved_instance_state : T?,
) -> @AndroidApp.Dialog {
  let held0 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  let value = m_dialog_fragment__on_create_dialog.invoke_obj_obj(self.0, held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidApp.Dialog::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidApp.Dialog::from_jobject(obj)
  }
}

///|
let m_dialog_fragment__on_destroy_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/DialogFragment", b"onDestroyView", b"()V", false,
)

///|
/// Remove dialog.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#onDestroyView()>
pub fn DialogFragment::on_destroy_view(self : DialogFragment) -> Unit {
  m_dialog_fragment__on_destroy_view.invoke_void_0(self.0)
}

///|
let m_dialog_fragment__on_detach : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/DialogFragment", b"onDetach", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#onDetach()>
pub fn DialogFragment::on_detach(self : DialogFragment) -> Unit {
  m_dialog_fragment__on_detach.invoke_void_0(self.0)
}

///|
let m_dialog_fragment__on_dismiss : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/DialogFragment", b"onDismiss", b"(Landroid/content/DialogInterface;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#onDismiss(android.content.DialogInterface)>
pub fn[T : @AndroidContent.IsDialogInterface] DialogFragment::on_dismiss(
  self : DialogFragment,
  dialog : T,
) -> Unit {
  m_dialog_fragment__on_dismiss.invoke_void_obj(
    self.0,
    dialog.as_dialog_interface().as_jobject(),
  )
}

///|
let m_dialog_fragment__on_get_layout_inflater : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/DialogFragment", b"onGetLayoutInflater", b"(Landroid/os/Bundle;)Landroid/view/LayoutInflater;",
  false,
)

///|
/// If this is called from within `#onCreateDialog(Bundle)`, the layout inflater from `Fragment#onGetLayoutInflater(Bundle)`, without the dialog theme, will be returned.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#onGetLayoutInflater(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] DialogFragment::on_get_layout_inflater(
  self : DialogFragment,
  saved_instance_state : T?,
) -> @AndroidView.LayoutInflater {
  let held0 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  let value = m_dialog_fragment__on_get_layout_inflater.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidView.LayoutInflater::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidView.LayoutInflater::from_jobject(obj)
  }
}

///|
let m_dialog_fragment__on_save_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/DialogFragment", b"onSaveInstanceState", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#onSaveInstanceState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] DialogFragment::on_save_instance_state(
  self : DialogFragment,
  out_state : T,
) -> Unit {
  m_dialog_fragment__on_save_instance_state.invoke_void_obj(
    self.0,
    out_state.as_bundle().as_jobject(),
  )
}

///|
let m_dialog_fragment__on_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/DialogFragment", b"onStart", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#onStart()>
pub fn DialogFragment::on_start(self : DialogFragment) -> Unit {
  m_dialog_fragment__on_start.invoke_void_0(self.0)
}

///|
let m_dialog_fragment__on_stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/DialogFragment", b"onStop", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#onStop()>
pub fn DialogFragment::on_stop(self : DialogFragment) -> Unit {
  m_dialog_fragment__on_stop.invoke_void_0(self.0)
}

///|
let m_dialog_fragment__on_view_state_restored : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/DialogFragment", b"onViewStateRestored", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#onViewStateRestored(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] DialogFragment::on_view_state_restored(
  self : DialogFragment,
  saved_instance_state : T?,
) -> Unit {
  let held0 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_dialog_fragment__on_view_state_restored.invoke_void_obj(self.0, held0)
}

///|
let m_dialog_fragment__require_component_dialog : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/DialogFragment", b"requireComponentDialog", b"()Landroidx/activity/ComponentDialog;",
  false,
)

///|
/// Return the `ComponentDialog` this fragment is currently controlling.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#requireComponentDialog()>
pub fn DialogFragment::require_component_dialog(
  self : DialogFragment,
) -> @AndroidxActivity.ComponentDialog {
  let value = m_dialog_fragment__require_component_dialog.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxActivity.ComponentDialog::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidxActivity.ComponentDialog::from_jobject(obj)
  }
}

///|
let m_dialog_fragment__require_dialog : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/DialogFragment", b"requireDialog", b"()Landroid/app/Dialog;",
  false,
)

///|
/// Return the `Dialog` this fragment is currently controlling.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#requireDialog()>
pub fn DialogFragment::require_dialog(
  self : DialogFragment,
) -> @AndroidApp.Dialog {
  let value = m_dialog_fragment__require_dialog.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidApp.Dialog::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidApp.Dialog::from_jobject(obj)
  }
}

///|
let m_dialog_fragment__set_cancelable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/DialogFragment", b"setCancelable", b"(Z)V", false,
)

///|
/// Control whether the shown Dialog is cancelable.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#setCancelable(boolean)>
pub fn DialogFragment::set_cancelable(
  self : DialogFragment,
  cancelable : Bool,
) -> Unit {
  m_dialog_fragment__set_cancelable.invoke_void_bool(self.0, cancelable)
}

///|
let m_dialog_fragment__set_shows_dialog : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/DialogFragment", b"setShowsDialog", b"(Z)V", false,
)

///|
/// Controls whether this fragment should be shown in a dialog.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#setShowsDialog(boolean)>
pub fn DialogFragment::set_shows_dialog(
  self : DialogFragment,
  shows_dialog : Bool,
) -> Unit {
  m_dialog_fragment__set_shows_dialog.invoke_void_bool(self.0, shows_dialog)
}

///|
let m_dialog_fragment__set_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/DialogFragment", b"setStyle", b"(II)V", false,
)

///|
/// Call to customize the basic appearance and behavior of the fragment's dialog.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#setStyle(int,%20int)>
pub fn DialogFragment::set_style(
  self : DialogFragment,
  style : Int32,
  theme : Int32,
) -> Unit {
  m_dialog_fragment__set_style.invoke_void_i32_i32(self.0, style, theme)
}

///|
let m_dialog_fragment__setup_dialog : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/DialogFragment", b"setupDialog", b"(Landroid/app/Dialog;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#setupDialog(android.app.Dialog,%20int)>
pub fn[T : @AndroidApp.IsDialog] DialogFragment::setup_dialog(
  self : DialogFragment,
  dialog : T,
  style : Int32,
) -> Unit {
  m_dialog_fragment__setup_dialog.invoke_void_obj_i32(
    self.0,
    dialog.as_dialog().as_jobject(),
    style,
  )
}

///|
let m_dialog_fragment__show : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/DialogFragment", b"show", b"(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V",
  false,
)

///|
/// Display the dialog, adding the fragment to the given FragmentManager.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#show(androidx.fragment.app.FragmentManager,%20java.lang.String)>
pub fn[T : IsFragmentManager] DialogFragment::show(
  self : DialogFragment,
  manager : T,
  tag : String?,
) -> Unit {
  let args = m_dialog_fragment__show.borrow_args(2)
  let held0 = manager.as_fragment_manager().as_jobject()
  args.set_obj(0, held0)
  args.set_string_opt(1, tag)
  m_dialog_fragment__show.invoke_void(self.0, args)
  args.drop_locals()
  m_dialog_fragment__show.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_dialog_fragment__show_fragment_transaction_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/DialogFragment", b"show", b"(Landroidx/fragment/app/FragmentTransaction;Ljava/lang/String;)I",
  false,
)

///|
/// Display the dialog, adding the fragment using an existing transaction and then `FragmentTransaction#commit() committing` the transaction.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#show(androidx.fragment.app.FragmentTransaction,%20java.lang.String)>
pub fn[T : IsFragmentTransaction] DialogFragment::show_fragment_transaction_string(
  self : DialogFragment,
  transaction : T,
  tag : String?,
) -> Int32 {
  let args = m_dialog_fragment__show_fragment_transaction_string.borrow_args(2)
  let held0 = transaction.as_fragment_transaction().as_jobject()
  args.set_obj(0, held0)
  args.set_string_opt(1, tag)
  let value = m_dialog_fragment__show_fragment_transaction_string.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_dialog_fragment__show_fragment_transaction_string.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_dialog_fragment__show_now : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/DialogFragment", b"showNow", b"(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V",
  false,
)

///|
/// Display the dialog, immediately adding the fragment to the given FragmentManager.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#showNow(androidx.fragment.app.FragmentManager,%20java.lang.String)>
pub fn[T : IsFragmentManager] DialogFragment::show_now(
  self : DialogFragment,
  manager : T,
  tag : String?,
) -> Unit {
  let args = m_dialog_fragment__show_now.borrow_args(2)
  let held0 = manager.as_fragment_manager().as_jobject()
  args.set_obj(0, held0)
  args.set_string_opt(1, tag)
  m_dialog_fragment__show_now.invoke_void(self.0, args)
  args.drop_locals()
  m_dialog_fragment__show_now.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_dialog_fragment__shows_dialog : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/DialogFragment", b"getShowsDialog", b"()Z", false,
)

///|
/// Return the current value of `#setShowsDialog(boolean)`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#getShowsDialog()>
pub fn DialogFragment::shows_dialog(self : DialogFragment) -> Bool {
  let value = m_dialog_fragment__shows_dialog.invoke_bool_0(self.0)
  value
}

///|
let m_dialog_fragment__theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/DialogFragment", b"getTheme", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/DialogFragment#getTheme()>
pub fn DialogFragment::theme(self : DialogFragment) -> Int32 {
  let value = m_dialog_fragment__theme.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] DialogFragment::cast(
  obj : T,
) -> DialogFragment? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Overriding this method is no longer supported and this method will be made final in a future version of Fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getLifecycle()>
pub fn DialogFragment::lifecycle(
  self : DialogFragment,
) -> @AndroidxLifecycle.Lifecycle {
  self.as_fragment().lifecycle()
}

///|
/// Get a `LifecycleOwner` that represents the `#getView() Fragment's View` lifecycle.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getViewLifecycleOwner()>
pub fn DialogFragment::view_lifecycle_owner(
  self : DialogFragment,
) -> @AndroidxLifecycle.LifecycleOwner {
  self.as_fragment().view_lifecycle_owner()
}

///|
/// Retrieve a `LiveData` which allows you to observe the `#getViewLifecycleOwner() lifecycle of the Fragment's View`.
/// signature: ()Landroidx/lifecycle/LiveData<Landroidx/lifecycle/LifecycleOwner;>;
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getViewLifecycleOwnerLiveData()>
pub fn DialogFragment::view_lifecycle_owner_live_data(
  self : DialogFragment,
) -> @AndroidxLifecycle.LiveData[@AndroidxLifecycle.LifecycleOwner] {
  self.as_fragment().view_lifecycle_owner_live_data()
}

///|
/// Returns the `ViewModelStore` associated with this Fragment
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getViewModelStore()>
pub fn DialogFragment::view_model_store(
  self : DialogFragment,
) -> @AndroidxLifecycle.ViewModelStore {
  self.as_fragment().view_model_store()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getDefaultViewModelProviderFactory()>
pub fn DialogFragment::default_view_model_provider_factory(
  self : DialogFragment,
) -> @AndroidxLifecycle.ViewModelProvider_Factory {
  self.as_fragment().default_view_model_provider_factory()
}

///|
/// The `#getArguments() Fragment's arguments` when this is first called will be used as the defaults to any `androidx.lifecycle.SavedStateHandle` passed to a view model created using this
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getDefaultViewModelCreationExtras()>
pub fn DialogFragment::default_view_model_creation_extras(
  self : DialogFragment,
) -> @AndroidxLifecycleViewmodel.CreationExtras {
  self.as_fragment().default_view_model_creation_extras()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getSavedStateRegistry()>
pub fn DialogFragment::saved_state_registry(
  self : DialogFragment,
) -> @AndroidxSavedstate.SavedStateRegistry {
  self.as_fragment().saved_state_registry()
}

///|
/// Subclasses can not override equals().
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DialogFragment::equals(
  self : DialogFragment,
  o : T?,
) -> Bool {
  self.as_fragment().equals(o)
}

///|
/// Subclasses can not override hashCode().
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#hashCode()>
pub fn DialogFragment::hash_code(self : DialogFragment) -> Int32 {
  self.as_fragment().hash_code()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#toString()>
pub fn DialogFragment::to_string_(self : DialogFragment) -> String {
  self.as_fragment().to_string_()
}

///|
/// Return the identifier this fragment is known by.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getId()>
pub fn DialogFragment::id(self : DialogFragment) -> Int32 {
  self.as_fragment().id()
}

///|
/// Get the tag name of the fragment, if specified.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getTag()>
pub fn DialogFragment::tag(self : DialogFragment) -> String? {
  self.as_fragment().tag()
}

///|
/// Supply the construction arguments for this fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setArguments(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] DialogFragment::set_arguments(
  self : DialogFragment,
  args_ : T?,
) -> Unit {
  self.as_fragment().set_arguments(args_)
}

///|
/// Return the arguments supplied when the fragment was instantiated, if any.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getArguments()>
pub fn DialogFragment::arguments(self : DialogFragment) -> @AndroidOs.Bundle? {
  self.as_fragment().arguments()
}

///|
/// Return the arguments supplied when the fragment was instantiated.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireArguments()>
pub fn DialogFragment::require_arguments(
  self : DialogFragment,
) -> @AndroidOs.Bundle {
  self.as_fragment().require_arguments()
}

///|
/// Returns true if this fragment is added and its state has already been saved by its host.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isStateSaved()>
pub fn DialogFragment::is_state_saved(self : DialogFragment) -> Bool {
  self.as_fragment().is_state_saved()
}

///|
/// Set the initial saved state that this Fragment should restore itself from when first being constructed, as returned by `FragmentManager#saveFragmentInstanceState(Fragment)` FragmentManager.saveFragmentInstanceState}.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setInitialSavedState(androidx.fragment.app.Fragment.SavedState)>
pub fn[T : IsFragment_SavedState] DialogFragment::set_initial_saved_state(
  self : DialogFragment,
  state : T,
) -> Unit {
  self.as_fragment().set_initial_saved_state(state)
}

///|
/// Optional target for this fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setTargetFragment(androidx.fragment.app.Fragment,%20int)>
pub fn[T : IsFragment] DialogFragment::set_target_fragment(
  self : DialogFragment,
  fragment : T?,
  request_code : Int32,
) -> Unit {
  self.as_fragment().set_target_fragment(fragment, request_code)
}

///|
/// Return the target fragment set by `#setTargetFragment`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getTargetFragment()>
pub fn DialogFragment::target_fragment(self : DialogFragment) -> Fragment? {
  self.as_fragment().target_fragment()
}

///|
/// Return the target request code set by `#setTargetFragment`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getTargetRequestCode()>
pub fn DialogFragment::target_request_code(self : DialogFragment) -> Int32 {
  self.as_fragment().target_request_code()
}

///|
/// Return the `Context` this fragment is currently associated with.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getContext()>
pub fn DialogFragment::context(
  self : DialogFragment,
) -> @AndroidContent.Context? {
  self.as_fragment().context()
}

///|
/// Return the `Context` this fragment is currently associated with.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireContext()>
pub fn DialogFragment::require_context(
  self : DialogFragment,
) -> @AndroidContent.Context {
  self.as_fragment().require_context()
}

///|
/// Return the `FragmentActivity` this fragment is currently associated with.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getActivity()>
pub fn DialogFragment::activity(self : DialogFragment) -> FragmentActivity? {
  self.as_fragment().activity()
}

///|
/// Return the `FragmentActivity` this fragment is currently associated with.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireActivity()>
pub fn DialogFragment::require_activity(
  self : DialogFragment,
) -> FragmentActivity {
  self.as_fragment().require_activity()
}

///|
/// Return the host object of this fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getHost()>
pub fn DialogFragment::host(self : DialogFragment) -> @JavaLang.Object? {
  self.as_fragment().host()
}

///|
/// Return the host object of this fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireHost()>
pub fn DialogFragment::require_host(self : DialogFragment) -> @JavaLang.Object {
  self.as_fragment().require_host()
}

///|
/// Return requireActivity().getResources().
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getResources()>
pub fn DialogFragment::resources(
  self : DialogFragment,
) -> @AndroidContentRes.Resources {
  self.as_fragment().resources()
}

///|
/// Return a localized, styled CharSequence from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getText(int)>
pub fn DialogFragment::get_text(
  self : DialogFragment,
  res_id : Int32,
) -> @JavaLang.CharSequence {
  self.as_fragment().get_text(res_id)
}

///|
/// Return a localized string from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getString(int)>
pub fn DialogFragment::get_string(
  self : DialogFragment,
  res_id : Int32,
) -> String {
  self.as_fragment().get_string(res_id)
}

///|
/// Return a localized formatted string from the application's package's default string table, substituting the format arguments as defined in `java.util.Formatter` and `java.lang.String#format`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getString(int,%20java.lang.Object[])>
pub fn DialogFragment::get_string_array_object(
  self : DialogFragment,
  res_id : Int32,
  format_args : @JniRuntime.JObjectArray[@JavaLang.Object]?,
) -> String {
  self.as_fragment().get_string_array_object(res_id, format_args)
}

///|
/// Return the FragmentManager for interacting with fragments associated with this fragment's activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getFragmentManager()>
pub fn DialogFragment::fragment_manager(
  self : DialogFragment,
) -> FragmentManager? {
  self.as_fragment().fragment_manager()
}

///|
/// Return the FragmentManager for interacting with fragments associated with this fragment's activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getParentFragmentManager()>
pub fn DialogFragment::parent_fragment_manager(
  self : DialogFragment,
) -> FragmentManager {
  self.as_fragment().parent_fragment_manager()
}

///|
/// Return the FragmentManager for interacting with fragments associated with this fragment's activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireFragmentManager()>
pub fn DialogFragment::require_fragment_manager(
  self : DialogFragment,
) -> FragmentManager {
  self.as_fragment().require_fragment_manager()
}

///|
/// Return a private FragmentManager for placing and managing Fragments inside of this Fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getChildFragmentManager()>
pub fn DialogFragment::child_fragment_manager(
  self : DialogFragment,
) -> FragmentManager {
  self.as_fragment().child_fragment_manager()
}

///|
/// Returns the parent Fragment containing this Fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getParentFragment()>
pub fn DialogFragment::parent_fragment(self : DialogFragment) -> Fragment? {
  self.as_fragment().parent_fragment()
}

///|
/// Returns the parent Fragment containing this Fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireParentFragment()>
pub fn DialogFragment::require_parent_fragment(
  self : DialogFragment,
) -> Fragment {
  self.as_fragment().require_parent_fragment()
}

///|
/// Return true if the fragment is currently added to its activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isAdded()>
pub fn DialogFragment::is_added(self : DialogFragment) -> Bool {
  self.as_fragment().is_added()
}

///|
/// Return true if the fragment has been explicitly detached from the UI.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isDetached()>
pub fn DialogFragment::is_detached(self : DialogFragment) -> Bool {
  self.as_fragment().is_detached()
}

///|
/// Return true if this fragment is currently being removed from its activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isRemoving()>
pub fn DialogFragment::is_removing(self : DialogFragment) -> Bool {
  self.as_fragment().is_removing()
}

///|
/// Return true if the layout is included as part of an activity view hierarchy via the &lt;fragment&gt; tag.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isInLayout()>
pub fn DialogFragment::is_in_layout(self : DialogFragment) -> Bool {
  self.as_fragment().is_in_layout()
}

///|
/// Return true if the fragment is in the resumed state.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isResumed()>
pub fn DialogFragment::is_resumed(self : DialogFragment) -> Bool {
  self.as_fragment().is_resumed()
}

///|
/// Return true if the fragment is currently visible to the user.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isVisible()>
pub fn DialogFragment::is_visible(self : DialogFragment) -> Bool {
  self.as_fragment().is_visible()
}

///|
/// Return true if the fragment has been hidden.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isHidden()>
pub fn DialogFragment::is_hidden(self : DialogFragment) -> Bool {
  self.as_fragment().is_hidden()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#hasOptionsMenu()>
pub fn DialogFragment::has_options_menu(self : DialogFragment) -> Bool {
  self.as_fragment().has_options_menu()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#isMenuVisible()>
pub fn DialogFragment::is_menu_visible(self : DialogFragment) -> Bool {
  self.as_fragment().is_menu_visible()
}

///|
/// Called when the hidden state (as returned by `#isHidden()` of the fragment or another fragment in its hierarchy has changed.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onHiddenChanged(boolean)>
pub fn DialogFragment::on_hidden_changed(
  self : DialogFragment,
  hidden : Bool,
) -> Unit {
  self.as_fragment().on_hidden_changed(hidden)
}

///|
/// Control whether a fragment instance is retained across Activity re-creation (such as from a configuration change).
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setRetainInstance(boolean)>
pub fn DialogFragment::set_retain_instance(
  self : DialogFragment,
  retain : Bool,
) -> Unit {
  self.as_fragment().set_retain_instance(retain)
}

///|
/// Returns true if this fragment instance's state will be retained across configuration changes, and false if it will not.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getRetainInstance()>
pub fn DialogFragment::retain_instance(self : DialogFragment) -> Bool {
  self.as_fragment().retain_instance()
}

///|
/// Report that this fragment would like to participate in populating the options menu by receiving a call to `#onCreateOptionsMenu` and related methods.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setHasOptionsMenu(boolean)>
pub fn DialogFragment::set_has_options_menu(
  self : DialogFragment,
  has_menu : Bool,
) -> Unit {
  self.as_fragment().set_has_options_menu(has_menu)
}

///|
/// Set a hint for whether this fragment's menu should be visible.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setMenuVisibility(boolean)>
pub fn DialogFragment::set_menu_visibility(
  self : DialogFragment,
  menu_visible : Bool,
) -> Unit {
  self.as_fragment().set_menu_visibility(menu_visible)
}

///|
/// Set a hint to the system about whether this fragment's UI is currently visible to the user.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setUserVisibleHint(boolean)>
pub fn DialogFragment::set_user_visible_hint(
  self : DialogFragment,
  is_visible_to_user : Bool,
) -> Unit {
  self.as_fragment().set_user_visible_hint(is_visible_to_user)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getUserVisibleHint()>
pub fn DialogFragment::user_visible_hint(self : DialogFragment) -> Bool {
  self.as_fragment().user_visible_hint()
}

///|
/// Return the LoaderManager for this fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getLoaderManager()>
pub fn DialogFragment::loader_manager(
  self : DialogFragment,
) -> @AndroidxLoaderApp.LoaderManager {
  self.as_fragment().loader_manager()
}

///|
/// Call `Activity#startActivity(Intent)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#startActivity(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] DialogFragment::start_activity(
  self : DialogFragment,
  intent : T,
) -> Unit {
  self.as_fragment().start_activity(intent)
}

///|
/// Call `Activity#startActivity(Intent, Bundle)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#startActivity(android.content.Intent,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsBundle] DialogFragment::start_activity_bundle(
  self : DialogFragment,
  intent : T0,
  options : T1?,
) -> Unit {
  self.as_fragment().start_activity_bundle(intent, options)
}

///|
/// Call `Activity#startActivityForResult(Intent, int)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#startActivityForResult(android.content.Intent,%20int)>
pub fn[T : @AndroidContent.IsIntent] DialogFragment::start_activity_for_result(
  self : DialogFragment,
  intent : T,
  request_code : Int32,
) -> Unit {
  self.as_fragment().start_activity_for_result(intent, request_code)
}

///|
/// Call `Activity#startActivityForResult(Intent, int, Bundle)` from the fragment's containing Activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#startActivityForResult(android.content.Intent,%20int,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @AndroidOs.IsBundle] DialogFragment::start_activity_for_result_bundle(
  self : DialogFragment,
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
] DialogFragment::start_intent_sender_for_result(
  self : DialogFragment,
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
pub fn[T : @AndroidContent.IsIntent] DialogFragment::on_activity_result(
  self : DialogFragment,
  request_code : Int32,
  result_code : Int32,
  data : T?,
) -> Unit {
  self.as_fragment().on_activity_result(request_code, result_code, data)
}

///|
/// Requests permissions to be granted to this application.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requestPermissions(java.lang.String[],%20int)>
pub fn DialogFragment::request_permissions(
  self : DialogFragment,
  permissions : @JniRuntime.JObjectArray[@JavaLang.JString],
  request_code : Int32,
) -> Unit {
  self.as_fragment().request_permissions(permissions, request_code)
}

///|
/// Callback for the result from requesting permissions.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onRequestPermissionsResult(int,%20java.lang.String[],%20int[])>
pub fn DialogFragment::on_request_permissions_result(
  self : DialogFragment,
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
pub fn DialogFragment::should_show_request_permission_rationale(
  self : DialogFragment,
  permission : String,
) -> Bool {
  self.as_fragment().should_show_request_permission_rationale(permission)
}

///|
/// Returns the cached LayoutInflater used to inflate Views of this Fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getLayoutInflater()>
pub fn DialogFragment::layout_inflater(
  self : DialogFragment,
) -> @AndroidView.LayoutInflater {
  self.as_fragment().layout_inflater()
}

///|
/// Override `#onGetLayoutInflater(Bundle)` when you need to change the LayoutInflater or call `#getLayoutInflater()` when you want to retrieve the current LayoutInflater.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getLayoutInflater(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] DialogFragment::get_layout_inflater(
  self : DialogFragment,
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
] DialogFragment::on_inflate_context_attribute_set_bundle(
  self : DialogFragment,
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
] DialogFragment::on_inflate(
  self : DialogFragment,
  activity : T0,
  attrs : T1,
  saved_instance_state : T2?,
) -> Unit {
  self.as_fragment().on_inflate(activity, attrs, saved_instance_state)
}

///|
/// Called when a fragment is attached as a child of this fragment.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onAttachFragment(androidx.fragment.app.Fragment)>
pub fn[T : IsFragment] DialogFragment::on_attach_fragment(
  self : DialogFragment,
  child_fragment : T,
) -> Unit {
  self.as_fragment().on_attach_fragment(child_fragment)
}

///|
/// Called when a fragment is first attached to its activity.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onAttach(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] DialogFragment::on_attach(
  self : DialogFragment,
  activity : T,
) -> Unit {
  self.as_fragment().on_attach(activity)
}

///|
/// Called when a fragment loads an animation.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onCreateAnimation(int,%20boolean,%20int)>
pub fn DialogFragment::on_create_animation(
  self : DialogFragment,
  transit : Int32,
  enter : Bool,
  next_anim : Int32,
) -> @AndroidViewAnimation.Animation? {
  self.as_fragment().on_create_animation(transit, enter, next_anim)
}

///|
/// Called when a fragment loads an animator.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onCreateAnimator(int,%20boolean,%20int)>
pub fn DialogFragment::on_create_animator(
  self : DialogFragment,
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
] DialogFragment::on_create_view(
  self : DialogFragment,
  inflater : T0,
  container : T1?,
  saved_instance_state : T2?,
) -> @AndroidView.View? {
  self.as_fragment().on_create_view(inflater, container, saved_instance_state)
}

///|
/// Called immediately after `#onCreateView(LayoutInflater, ViewGroup, Bundle)` has returned, but before any saved state has been restored in to the view.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onViewCreated(android.view.View,%20android.os.Bundle)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidOs.IsBundle] DialogFragment::on_view_created(
  self : DialogFragment,
  view : T0,
  saved_instance_state : T1?,
) -> Unit {
  self.as_fragment().on_view_created(view, saved_instance_state)
}

///|
/// Get the root view for the fragment's layout (the one returned by `#onCreateView`), if provided.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getView()>
pub fn DialogFragment::view(self : DialogFragment) -> @AndroidView.View? {
  self.as_fragment().view()
}

///|
/// Get the root view for the fragment's layout (the one returned by `#onCreateView`).
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#requireView()>
pub fn DialogFragment::require_view(self : DialogFragment) -> @AndroidView.View {
  self.as_fragment().require_view()
}

///|
/// Called when the fragment is visible to the user and actively running.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onResume()>
pub fn DialogFragment::on_resume(self : DialogFragment) -> Unit {
  self.as_fragment().on_resume()
}

///|
/// Called when the Fragment's activity changes from fullscreen mode to multi-window mode and visa-versa.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onMultiWindowModeChanged(boolean)>
pub fn DialogFragment::on_multi_window_mode_changed(
  self : DialogFragment,
  is_in_multi_window_mode : Bool,
) -> Unit {
  self.as_fragment().on_multi_window_mode_changed(is_in_multi_window_mode)
}

///|
/// Called by the system when the activity changes to and from picture-in-picture mode.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onPictureInPictureModeChanged(boolean)>
pub fn DialogFragment::on_picture_in_picture_mode_changed(
  self : DialogFragment,
  is_in_picture_in_picture_mode : Bool,
) -> Unit {
  self
  .as_fragment()
  .on_picture_in_picture_mode_changed(is_in_picture_in_picture_mode)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] DialogFragment::on_configuration_changed(
  self : DialogFragment,
  new_config : T,
) -> Unit {
  self.as_fragment().on_configuration_changed(new_config)
}

///|
/// Callback for when the primary navigation state of this Fragment has changed.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onPrimaryNavigationFragmentChanged(boolean)>
pub fn DialogFragment::on_primary_navigation_fragment_changed(
  self : DialogFragment,
  is_primary_navigation_fragment : Bool,
) -> Unit {
  self
  .as_fragment()
  .on_primary_navigation_fragment_changed(is_primary_navigation_fragment)
}

///|
/// Called when the Fragment is no longer resumed.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onPause()>
pub fn DialogFragment::on_pause(self : DialogFragment) -> Unit {
  self.as_fragment().on_pause()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onLowMemory()>
pub fn DialogFragment::on_low_memory(self : DialogFragment) -> Unit {
  self.as_fragment().on_low_memory()
}

///|
/// Called when the fragment is no longer in use.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onDestroy()>
pub fn DialogFragment::on_destroy(self : DialogFragment) -> Unit {
  self.as_fragment().on_destroy()
}

///|
/// Initialize the contents of the Fragment host's standard options menu.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onCreateOptionsMenu(android.view.Menu,%20android.view.MenuInflater)>
pub fn[T0 : @AndroidView.IsMenu, T1 : @AndroidView.IsMenuInflater] DialogFragment::on_create_options_menu(
  self : DialogFragment,
  menu : T0,
  inflater : T1,
) -> Unit {
  self.as_fragment().on_create_options_menu(menu, inflater)
}

///|
/// Prepare the Fragment host's standard options menu to be displayed.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onPrepareOptionsMenu(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] DialogFragment::on_prepare_options_menu(
  self : DialogFragment,
  menu : T,
) -> Unit {
  self.as_fragment().on_prepare_options_menu(menu)
}

///|
/// Called when this fragment's option menu items are no longer being included in the overall options menu.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onDestroyOptionsMenu()>
pub fn DialogFragment::on_destroy_options_menu(self : DialogFragment) -> Unit {
  self.as_fragment().on_destroy_options_menu()
}

///|
/// This hook is called whenever an item in your options menu is selected.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onOptionsItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] DialogFragment::on_options_item_selected(
  self : DialogFragment,
  item : T,
) -> Bool {
  self.as_fragment().on_options_item_selected(item)
}

///|
/// This hook is called whenever the options menu is being closed (either by the user canceling the menu with the back/menu button, or when an item is selected).
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onOptionsMenuClosed(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] DialogFragment::on_options_menu_closed(
  self : DialogFragment,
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
] DialogFragment::on_create_context_menu(
  self : DialogFragment,
  menu : T0,
  v : T1,
  menu_info : T2?,
) -> Unit {
  self.as_fragment().on_create_context_menu(menu, v, menu_info)
}

///|
/// Registers a context menu to be shown for the given view (multiple views can show the context menu).
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#registerForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] DialogFragment::register_for_context_menu(
  self : DialogFragment,
  view : T,
) -> Unit {
  self.as_fragment().register_for_context_menu(view)
}

///|
/// Prevents a context menu to be shown for the given view.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#unregisterForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] DialogFragment::unregister_for_context_menu(
  self : DialogFragment,
  view : T,
) -> Unit {
  self.as_fragment().unregister_for_context_menu(view)
}

///|
/// This hook is called whenever an item in a context menu is selected.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#onContextItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] DialogFragment::on_context_item_selected(
  self : DialogFragment,
  item : T,
) -> Bool {
  self.as_fragment().on_context_item_selected(item)
}

///|
/// When custom transitions are used with Fragments, the enter transition callback is called when this Fragment is attached or detached when not popping the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setEnterSharedElementCallback(androidx.core.app.SharedElementCallback)>
pub fn[T : @AndroidxCoreApp.IsSharedElementCallback] DialogFragment::set_enter_shared_element_callback(
  self : DialogFragment,
  callback : T?,
) -> Unit {
  self.as_fragment().set_enter_shared_element_callback(callback)
}

///|
/// When custom transitions are used with Fragments, the exit transition callback is called when this Fragment is attached or detached when popping the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setExitSharedElementCallback(androidx.core.app.SharedElementCallback)>
pub fn[T : @AndroidxCoreApp.IsSharedElementCallback] DialogFragment::set_exit_shared_element_callback(
  self : DialogFragment,
  callback : T?,
) -> Unit {
  self.as_fragment().set_exit_shared_element_callback(callback)
}

///|
/// Sets the Transition that will be used to move Views into the initial scene.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setEnterTransition(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DialogFragment::set_enter_transition(
  self : DialogFragment,
  transition : T?,
) -> Unit {
  self.as_fragment().set_enter_transition(transition)
}

///|
/// Returns the Transition that will be used to move Views into the initial scene.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getEnterTransition()>
pub fn DialogFragment::enter_transition(
  self : DialogFragment,
) -> @JavaLang.Object? {
  self.as_fragment().enter_transition()
}

///|
/// Sets the Transition that will be used to move Views out of the scene when the Fragment is preparing to be removed, hidden, or detached because of popping the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setReturnTransition(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DialogFragment::set_return_transition(
  self : DialogFragment,
  transition : T?,
) -> Unit {
  self.as_fragment().set_return_transition(transition)
}

///|
/// Returns the Transition that will be used to move Views out of the scene when the Fragment is preparing to be removed, hidden, or detached because of popping the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getReturnTransition()>
pub fn DialogFragment::return_transition(
  self : DialogFragment,
) -> @JavaLang.Object? {
  self.as_fragment().return_transition()
}

///|
/// Sets the Transition that will be used to move Views out of the scene when the fragment is removed, hidden, or detached when not popping the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setExitTransition(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DialogFragment::set_exit_transition(
  self : DialogFragment,
  transition : T?,
) -> Unit {
  self.as_fragment().set_exit_transition(transition)
}

///|
/// Returns the Transition that will be used to move Views out of the scene when the fragment is removed, hidden, or detached when not popping the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getExitTransition()>
pub fn DialogFragment::exit_transition(
  self : DialogFragment,
) -> @JavaLang.Object? {
  self.as_fragment().exit_transition()
}

///|
/// Sets the Transition that will be used to move Views in to the scene when returning due to popping a back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setReenterTransition(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DialogFragment::set_reenter_transition(
  self : DialogFragment,
  transition : T?,
) -> Unit {
  self.as_fragment().set_reenter_transition(transition)
}

///|
/// Returns the Transition that will be used to move Views in to the scene when returning due to popping a back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getReenterTransition()>
pub fn DialogFragment::reenter_transition(
  self : DialogFragment,
) -> @JavaLang.Object? {
  self.as_fragment().reenter_transition()
}

///|
/// Sets the Transition that will be used for shared elements transferred into the content Scene.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setSharedElementEnterTransition(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DialogFragment::set_shared_element_enter_transition(
  self : DialogFragment,
  transition : T?,
) -> Unit {
  self.as_fragment().set_shared_element_enter_transition(transition)
}

///|
/// Returns the Transition that will be used for shared elements transferred into the content Scene.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getSharedElementEnterTransition()>
pub fn DialogFragment::shared_element_enter_transition(
  self : DialogFragment,
) -> @JavaLang.Object? {
  self.as_fragment().shared_element_enter_transition()
}

///|
/// Sets the Transition that will be used for shared elements transferred back during a pop of the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setSharedElementReturnTransition(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DialogFragment::set_shared_element_return_transition(
  self : DialogFragment,
  transition : T?,
) -> Unit {
  self.as_fragment().set_shared_element_return_transition(transition)
}

///|
/// Return the Transition that will be used for shared elements transferred back during a pop of the back stack.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getSharedElementReturnTransition()>
pub fn DialogFragment::shared_element_return_transition(
  self : DialogFragment,
) -> @JavaLang.Object? {
  self.as_fragment().shared_element_return_transition()
}

///|
/// Sets whether the the exit transition and enter transition overlap or not.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setAllowEnterTransitionOverlap(boolean)>
pub fn DialogFragment::set_allow_enter_transition_overlap(
  self : DialogFragment,
  allow : Bool,
) -> Unit {
  self.as_fragment().set_allow_enter_transition_overlap(allow)
}

///|
/// Returns whether the the exit transition and enter transition overlap or not.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getAllowEnterTransitionOverlap()>
pub fn DialogFragment::allow_enter_transition_overlap(
  self : DialogFragment,
) -> Bool {
  self.as_fragment().allow_enter_transition_overlap()
}

///|
/// Sets whether the the return transition and reenter transition overlap or not.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#setAllowReturnTransitionOverlap(boolean)>
pub fn DialogFragment::set_allow_return_transition_overlap(
  self : DialogFragment,
  allow : Bool,
) -> Unit {
  self.as_fragment().set_allow_return_transition_overlap(allow)
}

///|
/// Returns whether the the return transition and reenter transition overlap or not.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#getAllowReturnTransitionOverlap()>
pub fn DialogFragment::allow_return_transition_overlap(
  self : DialogFragment,
) -> Bool {
  self.as_fragment().allow_return_transition_overlap()
}

///|
/// Postpone the entering Fragment transition until `#startPostponedEnterTransition()` or `FragmentManager#executePendingTransactions()` has been called.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#postponeEnterTransition()>
pub fn DialogFragment::postpone_enter_transition(self : DialogFragment) -> Unit {
  self.as_fragment().postpone_enter_transition()
}

///|
/// Postpone the entering Fragment transition for a given amount of time and then call `#startPostponedEnterTransition()`.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#postponeEnterTransition(long,%20java.util.concurrent.TimeUnit)>
pub fn[T : @JavaUtilConcurrent.IsTimeUnit] DialogFragment::postpone_enter_transition_long_time_unit(
  self : DialogFragment,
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
pub fn DialogFragment::start_postponed_enter_transition(
  self : DialogFragment,
) -> Unit {
  self.as_fragment().start_postponed_enter_transition()
}

///|
/// Print the Fragments's state into the given stream.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#dump(java.lang.String,%20java.io.FileDescriptor,%20java.io.PrintWriter,%20java.lang.String[])>
pub fn[T1 : @JavaIo.IsFileDescriptor, T2 : @JavaIo.IsPrintWriter] DialogFragment::dump(
  self : DialogFragment,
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
pub fn[I, O, T : @AndroidxActivityResult.IsActivityResultCallback] DialogFragment::register_for_activity_result(
  self : DialogFragment,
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
] DialogFragment::register_for_activity_result_activity_result_registry_activity_result_callback(
  self : DialogFragment,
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
pub fn DialogFragment::peek_available_context(
  self : DialogFragment,
) -> @AndroidContent.Context? {
  self.as_fragment().peek_available_context()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#addOnContextAvailableListener(androidx.activity.contextaware.OnContextAvailableListener)>
pub fn[T : @AndroidxActivityContextaware.IsOnContextAvailableListener] DialogFragment::add_on_context_available_listener(
  self : DialogFragment,
  listener : T,
) -> Unit {
  self.as_fragment().add_on_context_available_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment#removeOnContextAvailableListener(androidx.activity.contextaware.OnContextAvailableListener)>
pub fn[T : @AndroidxActivityContextaware.IsOnContextAvailableListener] DialogFragment::remove_on_context_available_listener(
  self : DialogFragment,
  listener : T,
) -> Unit {
  self.as_fragment().remove_on_context_available_listener(listener)
}
