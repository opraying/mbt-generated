///|
/// Base class for AppCompat themed `android.app.Dialog`s.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDialog>
/// java: androidx.appcompat.app.AppCompatDialog
pub struct AppCompatDialog(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AppCompatDialog with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AppCompatDialog with fn from_jobject(obj) {
  AppCompatDialog(obj)
}

///|
pub impl @JniRuntime.JavaObject for AppCompatDialog with fn static_class_name() {
  Some(b"androidx/appcompat/app/AppCompatDialog")
}

///|
pub impl Eq for AppCompatDialog with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AppCompatDialog with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AppCompatDialog with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AppCompatDialog with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AppCompatDialog with Eq::{equal, not_equal}

///|
pub extend AppCompatDialog with Hash::{hash_combine, hash}

///|
pub extend AppCompatDialog with Show::{output, to_string}

///|
pub impl @debug.Debug for AppCompatDialog with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AppCompatDialog",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AppCompatDialog with @debug.Debug::{to_repr}

///|
pub(open) trait IsAppCompatDialog {
  fn as_app_compat_dialog(Self) -> AppCompatDialog
}

///|
pub impl IsAppCompatDialog for AppCompatDialog with fn as_app_compat_dialog(
  self,
) {
  self
}

///|
pub extend AppCompatDialog with IsAppCompatDialog::{as_app_compat_dialog}

///|
pub impl @AndroidApp.IsDialog for AppCompatDialog with fn as_dialog(self) {
  @AndroidApp.Dialog::from_jobject(self.0)
}

///|
pub extend AppCompatDialog with @AndroidApp.IsDialog::{as_dialog}

///|
pub impl @AndroidContent.IsDialogInterface for AppCompatDialog with fn as_dialog_interface(
  self,
) {
  @AndroidContent.DialogInterface::from_jobject(self.0)
}

///|
pub extend AppCompatDialog with @AndroidContent.IsDialogInterface::{
  as_dialog_interface,
}

///|
pub impl @AndroidView.IsKeyEvent_Callback for AppCompatDialog with fn as_key_event_callback(
  self,
) {
  @AndroidView.KeyEvent_Callback::from_jobject(self.0)
}

///|
pub extend AppCompatDialog with @AndroidView.IsKeyEvent_Callback::{
  as_key_event_callback,
}

///|
pub impl @AndroidView.IsView_OnCreateContextMenuListener for AppCompatDialog with fn as_view_on_create_context_menu_listener(
  self,
) {
  @AndroidView.View_OnCreateContextMenuListener::from_jobject(self.0)
}

///|
pub extend AppCompatDialog with @AndroidView.IsView_OnCreateContextMenuListener::{
  as_view_on_create_context_menu_listener,
}

///|
pub impl @AndroidView.IsWindow_Callback for AppCompatDialog with fn as_window_callback(
  self,
) {
  @AndroidView.Window_Callback::from_jobject(self.0)
}

///|
pub extend AppCompatDialog with @AndroidView.IsWindow_Callback::{
  as_window_callback,
}

///|
pub impl @AndroidxActivity.IsComponentDialog for AppCompatDialog with fn as_component_dialog(
  self,
) {
  @AndroidxActivity.ComponentDialog::from_jobject(self.0)
}

///|
pub extend AppCompatDialog with @AndroidxActivity.IsComponentDialog::{
  as_component_dialog,
}

///|
pub impl @AndroidxActivity.IsOnBackPressedDispatcherOwner for AppCompatDialog with fn as_on_back_pressed_dispatcher_owner(
  self,
) {
  @AndroidxActivity.OnBackPressedDispatcherOwner::from_jobject(self.0)
}

///|
pub extend AppCompatDialog with @AndroidxActivity.IsOnBackPressedDispatcherOwner::{
  as_on_back_pressed_dispatcher_owner,
}

///|
pub impl IsAppCompatCallback for AppCompatDialog with fn as_app_compat_callback(
  self,
) {
  AppCompatCallback::from_jobject(self.0)
}

///|
pub extend AppCompatDialog with IsAppCompatCallback::{as_app_compat_callback}

///|
pub impl @AndroidxLifecycle.IsLifecycleOwner for AppCompatDialog with fn as_lifecycle_owner(
  self,
) {
  @AndroidxLifecycle.LifecycleOwner::from_jobject(self.0)
}

///|
pub extend AppCompatDialog with @AndroidxLifecycle.IsLifecycleOwner::{
  as_lifecycle_owner,
}

///|
pub impl @AndroidxNavigationevent.IsNavigationEventDispatcherOwner for AppCompatDialog with fn as_navigation_event_dispatcher_owner(
  self,
) {
  @AndroidxNavigationevent.NavigationEventDispatcherOwner::from_jobject(self.0)
}

///|
pub extend AppCompatDialog with @AndroidxNavigationevent.IsNavigationEventDispatcherOwner::{
  as_navigation_event_dispatcher_owner,
}

///|
pub impl @AndroidxSavedstate.IsSavedStateRegistryOwner for AppCompatDialog with fn as_saved_state_registry_owner(
  self,
) {
  @AndroidxSavedstate.SavedStateRegistryOwner::from_jobject(self.0)
}

///|
pub extend AppCompatDialog with @AndroidxSavedstate.IsSavedStateRegistryOwner::{
  as_saved_state_registry_owner,
}

///|
pub impl @JavaLang.IsObject for AppCompatDialog with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AppCompatDialog with @JavaLang.IsObject::{as_object}

///|
let m_app_compat_dialog__add_content_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDialog", b"addContentView", b"(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDialog#addContentView(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] AppCompatDialog::add_content_view(
  self : AppCompatDialog,
  view : T0,
  params : T1,
) -> Unit {
  m_app_compat_dialog__add_content_view.invoke_void_obj_obj(
    self.0,
    view.as_view().as_jobject(),
    params.as_view_group_layout_params().as_jobject(),
  )
}

///|
let m_app_compat_dialog__delegate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDialog", b"getDelegate", b"()Landroidx/appcompat/app/AppCompatDelegate;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDialog#getDelegate()>
pub fn AppCompatDialog::delegate(self : AppCompatDialog) -> AppCompatDelegate {
  let value = m_app_compat_dialog__delegate.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      AppCompatDelegate::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AppCompatDelegate::from_jobject(obj)
  }
}

///|
let m_app_compat_dialog__dismiss : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDialog", b"dismiss", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDialog#dismiss()>
pub fn AppCompatDialog::dismiss(self : AppCompatDialog) -> Unit {
  m_app_compat_dialog__dismiss.invoke_void_0(self.0)
}

///|
let m_app_compat_dialog__dispatch_key_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDialog", b"dispatchKeyEvent", b"(Landroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDialog#dispatchKeyEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] AppCompatDialog::dispatch_key_event(
  self : AppCompatDialog,
  event : T,
) -> Bool {
  let value = m_app_compat_dialog__dispatch_key_event.invoke_bool_obj(
    self.0,
    event.as_key_event().as_jobject(),
  )
  value
}

///|
let m_app_compat_dialog__find_view_by_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDialog", b"findViewById", b"(I)Landroid/view/View;",
  false,
)

///|
/// signature: <T:Landroid/view/View;>(I)TT;
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDialog#findViewById(int)>
pub fn AppCompatDialog::find_view_by_id(
  self : AppCompatDialog,
  id : Int32,
) -> @AndroidView.View? {
  let value = m_app_compat_dialog__find_view_by_id.invoke_obj_i32(self.0, id)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_app_compat_dialog__invalidate_options_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDialog", b"invalidateOptionsMenu", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDialog#invalidateOptionsMenu()>
pub fn AppCompatDialog::invalidate_options_menu(self : AppCompatDialog) -> Unit {
  m_app_compat_dialog__invalidate_options_menu.invoke_void_0(self.0)
}

///|
let m_app_compat_dialog__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDialog", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDialog#AppCompatDialog(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] AppCompatDialog::new(
  context : T,
) -> AppCompatDialog {
  let made = m_app_compat_dialog__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => AppCompatDialog::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AppCompatDialog::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_app_compat_dialog__new_bool_on_cancel_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDialog", b"<init>", b"(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDialog#AppCompatDialog(android.content.Context,%20boolean,%20android.content.DialogInterface.OnCancelListener)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T2 : @AndroidContent.IsDialogInterface_OnCancelListener,
] AppCompatDialog::new_bool_on_cancel_listener(
  context : T0,
  cancelable : Bool,
  cancel_listener : T2,
) -> AppCompatDialog {
  let args = m_app_compat_dialog__new_bool_on_cancel_listener.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, cancelable)
  let held2 = cancel_listener
    .as_dialog_interface_on_cancel_listener()
    .as_jobject()
  args.set_obj(2, held2)
  let made = m_app_compat_dialog__new_bool_on_cancel_listener.invoke_new(args)
  m_app_compat_dialog__new_bool_on_cancel_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => AppCompatDialog::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AppCompatDialog::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_app_compat_dialog__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDialog", b"<init>", b"(Landroid/content/Context;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDialog#AppCompatDialog(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] AppCompatDialog::new_int(
  context : T,
  theme : Int32,
) -> AppCompatDialog {
  let args = m_app_compat_dialog__new_int.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, theme)
  let made = m_app_compat_dialog__new_int.invoke_new(args)
  m_app_compat_dialog__new_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => AppCompatDialog::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AppCompatDialog::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_app_compat_dialog__on_create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDialog", b"onCreate", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDialog#onCreate(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] AppCompatDialog::on_create(
  self : AppCompatDialog,
  saved_instance_state : T,
) -> Unit {
  m_app_compat_dialog__on_create.invoke_void_obj(
    self.0,
    saved_instance_state.as_bundle().as_jobject(),
  )
}

///|
let m_app_compat_dialog__on_stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDialog", b"onStop", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDialog#onStop()>
pub fn AppCompatDialog::on_stop(self : AppCompatDialog) -> Unit {
  m_app_compat_dialog__on_stop.invoke_void_0(self.0)
}

///|
let m_app_compat_dialog__on_support_action_mode_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDialog", b"onSupportActionModeFinished", b"(Landroidx/appcompat/view/ActionMode;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDialog#onSupportActionModeFinished(androidx.appcompat.view.ActionMode)>
pub fn[T : @AndroidxAppcompatView.IsActionMode] AppCompatDialog::on_support_action_mode_finished(
  self : AppCompatDialog,
  mode : T,
) -> Unit {
  m_app_compat_dialog__on_support_action_mode_finished.invoke_void_obj(
    self.0,
    mode.as_action_mode().as_jobject(),
  )
}

///|
let m_app_compat_dialog__on_support_action_mode_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDialog", b"onSupportActionModeStarted", b"(Landroidx/appcompat/view/ActionMode;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDialog#onSupportActionModeStarted(androidx.appcompat.view.ActionMode)>
pub fn[T : @AndroidxAppcompatView.IsActionMode] AppCompatDialog::on_support_action_mode_started(
  self : AppCompatDialog,
  mode : T,
) -> Unit {
  m_app_compat_dialog__on_support_action_mode_started.invoke_void_obj(
    self.0,
    mode.as_action_mode().as_jobject(),
  )
}

///|
let m_app_compat_dialog__on_window_starting_support_action_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDialog", b"onWindowStartingSupportActionMode",
  b"(Landroidx/appcompat/view/ActionMode$Callback;)Landroidx/appcompat/view/ActionMode;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDialog#onWindowStartingSupportActionMode(androidx.appcompat.view.ActionMode.Callback)>
pub fn[T : @AndroidxAppcompatView.IsActionMode_Callback] AppCompatDialog::on_window_starting_support_action_mode(
  self : AppCompatDialog,
  callback : T,
) -> @AndroidxAppcompatView.ActionMode? {
  let value = m_app_compat_dialog__on_window_starting_support_action_mode.invoke_obj_obj(
    self.0,
    callback.as_action_mode_callback().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidxAppcompatView.ActionMode::from_jobject(obj))
  }
}

///|
let m_app_compat_dialog__set_content_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDialog", b"setContentView", b"(Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDialog#setContentView(android.view.View)>
pub fn[T : @AndroidView.IsView] AppCompatDialog::set_content_view(
  self : AppCompatDialog,
  view : T,
) -> Unit {
  m_app_compat_dialog__set_content_view.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_app_compat_dialog__set_content_view_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDialog", b"setContentView", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDialog#setContentView(int)>
pub fn AppCompatDialog::set_content_view_int(
  self : AppCompatDialog,
  layout_res_id : Int32,
) -> Unit {
  m_app_compat_dialog__set_content_view_int.invoke_void_i32(
    self.0,
    layout_res_id,
  )
}

///|
let m_app_compat_dialog__set_content_view_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDialog", b"setContentView", b"(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDialog#setContentView(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] AppCompatDialog::set_content_view_layout_params(
  self : AppCompatDialog,
  view : T0,
  params : T1,
) -> Unit {
  m_app_compat_dialog__set_content_view_layout_params.invoke_void_obj_obj(
    self.0,
    view.as_view().as_jobject(),
    params.as_view_group_layout_params().as_jobject(),
  )
}

///|
let m_app_compat_dialog__set_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDialog", b"setTitle", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDialog#setTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] AppCompatDialog::set_title(
  self : AppCompatDialog,
  title : T,
) -> Unit {
  m_app_compat_dialog__set_title.invoke_void_obj(
    self.0,
    title.to_char_sequence(),
  )
}

///|
let m_app_compat_dialog__set_title_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDialog", b"setTitle", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDialog#setTitle(int)>
pub fn AppCompatDialog::set_title_int(
  self : AppCompatDialog,
  title_id : Int32,
) -> Unit {
  m_app_compat_dialog__set_title_int.invoke_void_i32(self.0, title_id)
}

///|
let m_app_compat_dialog__support_action_bar : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDialog", b"getSupportActionBar", b"()Landroidx/appcompat/app/ActionBar;",
  false,
)

///|
/// Support library version of `android.app.Dialog#getActionBar`.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDialog#getSupportActionBar()>
pub fn AppCompatDialog::support_action_bar(
  self : AppCompatDialog,
) -> ActionBar? {
  let value = m_app_compat_dialog__support_action_bar.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ActionBar::from_jobject(obj))
  }
}

///|
let m_app_compat_dialog__support_request_window_feature : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDialog", b"supportRequestWindowFeature", b"(I)Z",
  false,
)

///|
/// Enable extended support library window features.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDialog#supportRequestWindowFeature(int)>
pub fn AppCompatDialog::support_request_window_feature(
  self : AppCompatDialog,
  feature_id : Int32,
) -> Bool {
  let value = m_app_compat_dialog__support_request_window_feature.invoke_bool_i32(
    self.0,
    feature_id,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] AppCompatDialog::cast(
  obj : T,
) -> AppCompatDialog? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentDialog#getSavedStateRegistry()>
pub fn AppCompatDialog::saved_state_registry(
  self : AppCompatDialog,
) -> @AndroidxSavedstate.SavedStateRegistry {
  self.as_component_dialog().saved_state_registry()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentDialog#getLifecycle()>
pub fn AppCompatDialog::lifecycle(
  self : AppCompatDialog,
) -> @AndroidxLifecycle.Lifecycle {
  self.as_component_dialog().lifecycle()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentDialog#onSaveInstanceState()>
pub fn AppCompatDialog::on_save_instance_state(
  self : AppCompatDialog,
) -> @AndroidOs.Bundle {
  self.as_component_dialog().on_save_instance_state()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentDialog#onStart()>
pub fn AppCompatDialog::on_start(self : AppCompatDialog) -> Unit {
  self.as_component_dialog().on_start()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentDialog#getOnBackPressedDispatcher()>
pub fn AppCompatDialog::on_back_pressed_dispatcher(
  self : AppCompatDialog,
) -> @AndroidxActivity.OnBackPressedDispatcher {
  self.as_component_dialog().on_back_pressed_dispatcher()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentDialog#getNavigationEventDispatcher()>
pub fn AppCompatDialog::navigation_event_dispatcher(
  self : AppCompatDialog,
) -> @AndroidxNavigationevent.NavigationEventDispatcher {
  self.as_component_dialog().navigation_event_dispatcher()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentDialog#onBackPressed()>
pub fn AppCompatDialog::on_back_pressed(self : AppCompatDialog) -> Unit {
  self.as_component_dialog().on_back_pressed()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentDialog#initializeViewTreeOwners()>
pub fn AppCompatDialog::initialize_view_tree_owners(
  self : AppCompatDialog,
) -> Unit {
  self.as_component_dialog().initialize_view_tree_owners()
}

///|
/// Retrieve the Context this Dialog is running in.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getContext()>
pub fn AppCompatDialog::context(
  self : AppCompatDialog,
) -> @AndroidContent.Context {
  self.as_dialog().context()
}

///|
/// Retrieve the `ActionBar` attached to this dialog, if present.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getActionBar()>
pub fn AppCompatDialog::action_bar(
  self : AppCompatDialog,
) -> @AndroidApp.ActionBar? {
  self.as_dialog().action_bar()
}

///|
/// Sets the Activity that owns this dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setOwnerActivity(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] AppCompatDialog::set_owner_activity(
  self : AppCompatDialog,
  activity : T,
) -> Unit {
  self.as_dialog().set_owner_activity(activity)
}

///|
/// Returns the Activity that owns this Dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getOwnerActivity()>
pub fn AppCompatDialog::owner_activity(
  self : AppCompatDialog,
) -> @AndroidApp.Activity? {
  self.as_dialog().owner_activity()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#isShowing()>
pub fn AppCompatDialog::is_showing(self : AppCompatDialog) -> Bool {
  self.as_dialog().is_showing()
}

///|
/// Forces immediate creation of the dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#create()>
pub fn AppCompatDialog::create(self : AppCompatDialog) -> Unit {
  self.as_dialog().create()
}

///|
/// Start the dialog and display it on screen.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#show()>
pub fn AppCompatDialog::show(self : AppCompatDialog) -> Unit {
  self.as_dialog().show()
}

///|
/// Hide the dialog, but do not dismiss it.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#hide()>
pub fn AppCompatDialog::hide(self : AppCompatDialog) -> Unit {
  self.as_dialog().hide()
}

///|
/// Restore the state of the dialog from a previously saved bundle.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onRestoreInstanceState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] AppCompatDialog::on_restore_instance_state(
  self : AppCompatDialog,
  saved_instance_state : T,
) -> Unit {
  self.as_dialog().on_restore_instance_state(saved_instance_state)
}

///|
/// Retrieve the current Window for the activity.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getWindow()>
pub fn AppCompatDialog::window(self : AppCompatDialog) -> @AndroidView.Window? {
  self.as_dialog().window()
}

///|
/// Call `android.view.Window#getCurrentFocus` on the Window if this Activity to return the currently focused view.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getCurrentFocus()>
pub fn AppCompatDialog::current_focus(
  self : AppCompatDialog,
) -> @AndroidView.View? {
  self.as_dialog().current_focus()
}

///|
/// Finds the first descendant view with the given ID or throws an IllegalArgumentException if the ID is invalid (< 0), there is no matching view in the hierarchy, or the dialog has not yet
/// signature: <T:Landroid/view/View;>(I)TT;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#requireViewById(int)>
pub fn AppCompatDialog::require_view_by_id(
  self : AppCompatDialog,
  id : Int32,
) -> @AndroidView.View raise @JniRuntime.JniError {
  self.as_dialog().require_view_by_id(id)
}

///|
/// A key was pressed down.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onKeyDown(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] AppCompatDialog::on_key_down(
  self : AppCompatDialog,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_dialog().on_key_down(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyLongPress(int, KeyEvent)` KeyEvent.Callback.onKeyLongPress()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onKeyLongPress(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] AppCompatDialog::on_key_long_press(
  self : AppCompatDialog,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_dialog().on_key_long_press(key_code, event)
}

///|
/// A key was released.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onKeyUp(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] AppCompatDialog::on_key_up(
  self : AppCompatDialog,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_dialog().on_key_up(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyMultiple(int, int, KeyEvent)` KeyEvent.Callback.onKeyMultiple()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onKeyMultiple(int,%20int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] AppCompatDialog::on_key_multiple(
  self : AppCompatDialog,
  key_code : Int32,
  repeat_count : Int32,
  event : T,
) -> Bool {
  self.as_dialog().on_key_multiple(key_code, repeat_count, event)
}

///|
/// Called when a key shortcut event is not handled by any of the views in the Dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onKeyShortcut(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] AppCompatDialog::on_key_shortcut(
  self : AppCompatDialog,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_dialog().on_key_shortcut(key_code, event)
}

///|
/// Called when a touch screen event was not handled by any of the views under it.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AppCompatDialog::on_touch_event(
  self : AppCompatDialog,
  event : T,
) -> Bool {
  self.as_dialog().on_touch_event(event)
}

///|
/// Called when the trackball was moved and not handled by any of the views inside of the activity.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AppCompatDialog::on_trackball_event(
  self : AppCompatDialog,
  event : T,
) -> Bool {
  self.as_dialog().on_trackball_event(event)
}

///|
/// Called when a generic motion event was not handled by any of the views inside of the dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AppCompatDialog::on_generic_motion_event(
  self : AppCompatDialog,
  event : T,
) -> Bool {
  self.as_dialog().on_generic_motion_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onWindowAttributesChanged(android.view.WindowManager.LayoutParams)>
pub fn[T : @AndroidView.IsWindowManager_LayoutParams] AppCompatDialog::on_window_attributes_changed(
  self : AppCompatDialog,
  params : T,
) -> Unit {
  self.as_dialog().on_window_attributes_changed(params)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onContentChanged()>
pub fn AppCompatDialog::on_content_changed(self : AppCompatDialog) -> Unit {
  self.as_dialog().on_content_changed()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onWindowFocusChanged(boolean)>
pub fn AppCompatDialog::on_window_focus_changed(
  self : AppCompatDialog,
  has_focus : Bool,
) -> Unit {
  self.as_dialog().on_window_focus_changed(has_focus)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onAttachedToWindow()>
pub fn AppCompatDialog::on_attached_to_window(self : AppCompatDialog) -> Unit {
  self.as_dialog().on_attached_to_window()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onDetachedFromWindow()>
pub fn AppCompatDialog::on_detached_from_window(self : AppCompatDialog) -> Unit {
  self.as_dialog().on_detached_from_window()
}

///|
/// Called to process a key shortcut event.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchKeyShortcutEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] AppCompatDialog::dispatch_key_shortcut_event(
  self : AppCompatDialog,
  event : T,
) -> Bool {
  self.as_dialog().dispatch_key_shortcut_event(event)
}

///|
/// Called to process touch screen events.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AppCompatDialog::dispatch_touch_event(
  self : AppCompatDialog,
  ev : T,
) -> Bool {
  self.as_dialog().dispatch_touch_event(ev)
}

///|
/// Called to process trackball events.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AppCompatDialog::dispatch_trackball_event(
  self : AppCompatDialog,
  ev : T,
) -> Bool {
  self.as_dialog().dispatch_trackball_event(ev)
}

///|
/// Called to process generic motion events.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AppCompatDialog::dispatch_generic_motion_event(
  self : AppCompatDialog,
  ev : T,
) -> Bool {
  self.as_dialog().dispatch_generic_motion_event(ev)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchPopulateAccessibilityEvent(android.view.accessibility.AccessibilityEvent)>
pub fn[T : @AndroidViewAccessibility.IsAccessibilityEvent] AppCompatDialog::dispatch_populate_accessibility_event(
  self : AppCompatDialog,
  event : T,
) -> Bool {
  self.as_dialog().dispatch_populate_accessibility_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onCreatePanelView(int)>
pub fn AppCompatDialog::on_create_panel_view(
  self : AppCompatDialog,
  feature_id : Int32,
) -> @AndroidView.View? {
  self.as_dialog().on_create_panel_view(feature_id)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onCreatePanelMenu(int,%20android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] AppCompatDialog::on_create_panel_menu(
  self : AppCompatDialog,
  feature_id : Int32,
  menu : T,
) -> Bool {
  self.as_dialog().on_create_panel_menu(feature_id, menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onPreparePanel(int,%20android.view.View,%20android.view.Menu)>
pub fn[T1 : @AndroidView.IsView, T2 : @AndroidView.IsMenu] AppCompatDialog::on_prepare_panel(
  self : AppCompatDialog,
  feature_id : Int32,
  view : T1?,
  menu : T2,
) -> Bool {
  self.as_dialog().on_prepare_panel(feature_id, view, menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onMenuOpened(int,%20android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] AppCompatDialog::on_menu_opened(
  self : AppCompatDialog,
  feature_id : Int32,
  menu : T,
) -> Bool {
  self.as_dialog().on_menu_opened(feature_id, menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onMenuItemSelected(int,%20android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] AppCompatDialog::on_menu_item_selected(
  self : AppCompatDialog,
  feature_id : Int32,
  item : T,
) -> Bool {
  self.as_dialog().on_menu_item_selected(feature_id, item)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onPanelClosed(int,%20android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] AppCompatDialog::on_panel_closed(
  self : AppCompatDialog,
  feature_id : Int32,
  menu : T,
) -> Unit {
  self.as_dialog().on_panel_closed(feature_id, menu)
}

///|
/// It is usually safe to proxy this call to the owner activity's `Activity#onCreateOptionsMenu(Menu)` if the client desires the same menu for this Dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onCreateOptionsMenu(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] AppCompatDialog::on_create_options_menu(
  self : AppCompatDialog,
  menu : T,
) -> Bool {
  self.as_dialog().on_create_options_menu(menu)
}

///|
/// It is usually safe to proxy this call to the owner activity's `Activity#onPrepareOptionsMenu(Menu)` if the client desires the same menu for this Dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onPrepareOptionsMenu(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] AppCompatDialog::on_prepare_options_menu(
  self : AppCompatDialog,
  menu : T,
) -> Bool {
  self.as_dialog().on_prepare_options_menu(menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onOptionsItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] AppCompatDialog::on_options_item_selected(
  self : AppCompatDialog,
  item : T,
) -> Bool {
  self.as_dialog().on_options_item_selected(item)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onOptionsMenuClosed(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] AppCompatDialog::on_options_menu_closed(
  self : AppCompatDialog,
  menu : T,
) -> Unit {
  self.as_dialog().on_options_menu_closed(menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#openOptionsMenu()>
pub fn AppCompatDialog::open_options_menu(self : AppCompatDialog) -> Unit {
  self.as_dialog().open_options_menu()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#closeOptionsMenu()>
pub fn AppCompatDialog::close_options_menu(self : AppCompatDialog) -> Unit {
  self.as_dialog().close_options_menu()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onCreateContextMenu(android.view.ContextMenu,%20android.view.View,%20android.view.ContextMenu.ContextMenuInfo)>
pub fn[
  T0 : @AndroidView.IsContextMenu,
  T1 : @AndroidView.IsView,
  T2 : @AndroidView.IsContextMenu_ContextMenuInfo,
] AppCompatDialog::on_create_context_menu(
  self : AppCompatDialog,
  menu : T0,
  v : T1,
  menu_info : T2,
) -> Unit {
  self.as_dialog().on_create_context_menu(menu, v, menu_info)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#registerForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] AppCompatDialog::register_for_context_menu(
  self : AppCompatDialog,
  view : T,
) -> Unit {
  self.as_dialog().register_for_context_menu(view)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#unregisterForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] AppCompatDialog::unregister_for_context_menu(
  self : AppCompatDialog,
  view : T,
) -> Unit {
  self.as_dialog().unregister_for_context_menu(view)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#openContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] AppCompatDialog::open_context_menu(
  self : AppCompatDialog,
  view : T,
) -> Unit {
  self.as_dialog().open_context_menu(view)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onContextItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] AppCompatDialog::on_context_item_selected(
  self : AppCompatDialog,
  item : T,
) -> Bool {
  self.as_dialog().on_context_item_selected(item)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onContextMenuClosed(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] AppCompatDialog::on_context_menu_closed(
  self : AppCompatDialog,
  menu : T,
) -> Unit {
  self.as_dialog().on_context_menu_closed(menu)
}

///|
/// This hook is called when the user signals the desire to start a search.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onSearchRequested(android.view.SearchEvent)>
pub fn[T : @AndroidView.IsSearchEvent] AppCompatDialog::on_search_requested_search_event(
  self : AppCompatDialog,
  search_event : T,
) -> Bool {
  self.as_dialog().on_search_requested_search_event(search_event)
}

///|
/// This hook is called when the user signals the desire to start a search.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onSearchRequested()>
pub fn AppCompatDialog::on_search_requested(self : AppCompatDialog) -> Bool {
  self.as_dialog().on_search_requested()
}

///|
/// During the onSearchRequested() callbacks, this function will return the `SearchEvent` that triggered the callback, if it exists.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getSearchEvent()>
pub fn AppCompatDialog::search_event(
  self : AppCompatDialog,
) -> @AndroidView.SearchEvent? {
  self.as_dialog().search_event()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onWindowStartingActionMode(android.view.ActionMode.Callback)>
pub fn[T : @AndroidView.IsActionMode_Callback] AppCompatDialog::on_window_starting_action_mode(
  self : AppCompatDialog,
  callback : T,
) -> @AndroidView.ActionMode? {
  self.as_dialog().on_window_starting_action_mode(callback)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onWindowStartingActionMode(android.view.ActionMode.Callback,%20int)>
pub fn[T : @AndroidView.IsActionMode_Callback] AppCompatDialog::on_window_starting_action_mode_int(
  self : AppCompatDialog,
  callback : T,
  type_ : Int32,
) -> @AndroidView.ActionMode? {
  self.as_dialog().on_window_starting_action_mode_int(callback, type_)
}

///|
/// Note that if you override this method you should always call through to the superclass implementation by calling super.onActionModeStarted(mode).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onActionModeStarted(android.view.ActionMode)>
pub fn[T : @AndroidView.IsActionMode] AppCompatDialog::on_action_mode_started(
  self : AppCompatDialog,
  mode : T,
) -> Unit {
  self.as_dialog().on_action_mode_started(mode)
}

///|
/// Note that if you override this method you should always call through to the superclass implementation by calling super.onActionModeFinished(mode).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onActionModeFinished(android.view.ActionMode)>
pub fn[T : @AndroidView.IsActionMode] AppCompatDialog::on_action_mode_finished(
  self : AppCompatDialog,
  mode : T,
) -> Unit {
  self.as_dialog().on_action_mode_finished(mode)
}

///|
/// Request that key events come to this dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#takeKeyEvents(boolean)>
pub fn AppCompatDialog::take_key_events(
  self : AppCompatDialog,
  get : Bool,
) -> Unit {
  self.as_dialog().take_key_events(get)
}

///|
/// Enable extended window features.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#requestWindowFeature(int)>
pub fn AppCompatDialog::request_window_feature(
  self : AppCompatDialog,
  feature_id : Int32,
) -> Bool {
  self.as_dialog().request_window_feature(feature_id)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawableResource`.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setFeatureDrawableResource(int,%20int)>
pub fn AppCompatDialog::set_feature_drawable_resource(
  self : AppCompatDialog,
  feature_id : Int32,
  res_id : Int32,
) -> Unit {
  self.as_dialog().set_feature_drawable_resource(feature_id, res_id)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawableUri`.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setFeatureDrawableUri(int,%20android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] AppCompatDialog::set_feature_drawable_uri(
  self : AppCompatDialog,
  feature_id : Int32,
  uri : T?,
) -> Unit {
  self.as_dialog().set_feature_drawable_uri(feature_id, uri)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawable(int, Drawable)`.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setFeatureDrawable(int,%20android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] AppCompatDialog::set_feature_drawable(
  self : AppCompatDialog,
  feature_id : Int32,
  drawable : T?,
) -> Unit {
  self.as_dialog().set_feature_drawable(feature_id, drawable)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawableAlpha`.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setFeatureDrawableAlpha(int,%20int)>
pub fn AppCompatDialog::set_feature_drawable_alpha(
  self : AppCompatDialog,
  feature_id : Int32,
  alpha : Int32,
) -> Unit {
  self.as_dialog().set_feature_drawable_alpha(feature_id, alpha)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getLayoutInflater()>
pub fn AppCompatDialog::layout_inflater(
  self : AppCompatDialog,
) -> @AndroidView.LayoutInflater {
  self.as_dialog().layout_inflater()
}

///|
/// Sets whether this dialog is cancelable with the `KeyEvent#KEYCODE_BACK BACK` key.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setCancelable(boolean)>
pub fn AppCompatDialog::set_cancelable(
  self : AppCompatDialog,
  flag : Bool,
) -> Unit {
  self.as_dialog().set_cancelable(flag)
}

///|
/// Sets whether this dialog is canceled when touched outside the window's bounds.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setCanceledOnTouchOutside(boolean)>
pub fn AppCompatDialog::set_canceled_on_touch_outside(
  self : AppCompatDialog,
  cancel : Bool,
) -> Unit {
  self.as_dialog().set_canceled_on_touch_outside(cancel)
}

///|
/// Cancel the dialog. This is essentially the same as calling `#dismiss()`, but it will also call your `DialogInterface.OnCancelListener` (if registered).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#cancel()>
pub fn AppCompatDialog::cancel(self : AppCompatDialog) -> Unit {
  self.as_dialog().cancel()
}

///|
/// Set a listener to be invoked when the dialog is canceled.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setOnCancelListener(android.content.DialogInterface.OnCancelListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnCancelListener] AppCompatDialog::set_on_cancel_listener(
  self : AppCompatDialog,
  listener : T?,
) -> Unit {
  self.as_dialog().set_on_cancel_listener(listener)
}

///|
/// Set a message to be sent when the dialog is canceled.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setCancelMessage(android.os.Message)>
pub fn[T : @AndroidOs.IsMessage] AppCompatDialog::set_cancel_message(
  self : AppCompatDialog,
  msg : T?,
) -> Unit {
  self.as_dialog().set_cancel_message(msg)
}

///|
/// Set a listener to be invoked when the dialog is dismissed.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setOnDismissListener(android.content.DialogInterface.OnDismissListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnDismissListener] AppCompatDialog::set_on_dismiss_listener(
  self : AppCompatDialog,
  listener : T?,
) -> Unit {
  self.as_dialog().set_on_dismiss_listener(listener)
}

///|
/// Sets a listener to be invoked when the dialog is shown.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setOnShowListener(android.content.DialogInterface.OnShowListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnShowListener] AppCompatDialog::set_on_show_listener(
  self : AppCompatDialog,
  listener : T?,
) -> Unit {
  self.as_dialog().set_on_show_listener(listener)
}

///|
/// Set a message to be sent when the dialog is dismissed.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setDismissMessage(android.os.Message)>
pub fn[T : @AndroidOs.IsMessage] AppCompatDialog::set_dismiss_message(
  self : AppCompatDialog,
  msg : T?,
) -> Unit {
  self.as_dialog().set_dismiss_message(msg)
}

///|
/// By default, this will use the owner Activity's suggested stream type.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setVolumeControlStream(int)>
pub fn AppCompatDialog::set_volume_control_stream(
  self : AppCompatDialog,
  stream_type : Int32,
) -> Unit {
  self.as_dialog().set_volume_control_stream(stream_type)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getVolumeControlStream()>
pub fn AppCompatDialog::volume_control_stream(self : AppCompatDialog) -> Int32 {
  self.as_dialog().volume_control_stream()
}

///|
/// Sets the callback that will be called if a key is dispatched to the dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setOnKeyListener(android.content.DialogInterface.OnKeyListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnKeyListener] AppCompatDialog::set_on_key_listener(
  self : AppCompatDialog,
  on_key_listener : T?,
) -> Unit {
  self.as_dialog().set_on_key_listener(on_key_listener)
}

///|
/// Returns the `OnBackInvokedDispatcher` instance associated with the window that this dialog is attached to.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getOnBackInvokedDispatcher()>
pub fn AppCompatDialog::on_back_invoked_dispatcher(
  self : AppCompatDialog,
) -> @AndroidWindow.OnBackInvokedDispatcher raise @JniRuntime.JniError {
  self.as_dialog().on_back_invoked_dispatcher()
}

///|
/// Called when Keyboard Shortcuts are requested for the current window.
/// signature: (Ljava/util/List<Landroid/view/KeyboardShortcutGroup;>;Landroid/view/Menu;I)V
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#onProvideKeyboardShortcuts(java.util.List,%20android.view.Menu,%20int)>
pub fn[T0 : @JavaUtil.IsList, T1 : @AndroidView.IsMenu] AppCompatDialog::on_provide_keyboard_shortcuts(
  self : AppCompatDialog,
  data : T0,
  menu : T1?,
  device_id : Int32,
) -> Unit {
  self.as_window_callback().on_provide_keyboard_shortcuts(data, menu, device_id)
}

///|
/// Called when pointer capture is enabled or disabled for the current window.
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#onPointerCaptureChanged(boolean)>
pub fn AppCompatDialog::on_pointer_capture_changed(
  self : AppCompatDialog,
  has_capture : Bool,
) -> Unit {
  self.as_window_callback().on_pointer_capture_changed(has_capture)
}
