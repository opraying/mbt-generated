///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentDialog>
/// java: androidx.activity.ComponentDialog
pub struct ComponentDialog(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComponentDialog with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComponentDialog with fn from_jobject(obj) {
  ComponentDialog(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComponentDialog with fn static_class_name() {
  Some(b"androidx/activity/ComponentDialog")
}

///|
pub impl Eq for ComponentDialog with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ComponentDialog with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComponentDialog with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComponentDialog with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComponentDialog with Eq::{equal, not_equal}

///|
pub extend ComponentDialog with Hash::{hash_combine, hash}

///|
pub extend ComponentDialog with Show::{output, to_string}

///|
pub impl @debug.Debug for ComponentDialog with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ComponentDialog",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComponentDialog with @debug.Debug::{to_repr}

///|
pub(open) trait IsComponentDialog {
  fn as_component_dialog(Self) -> ComponentDialog
}

///|
pub impl IsComponentDialog for ComponentDialog with fn as_component_dialog(self) {
  self
}

///|
pub extend ComponentDialog with IsComponentDialog::{as_component_dialog}

///|
pub impl @AndroidApp.IsDialog for ComponentDialog with fn as_dialog(self) {
  @AndroidApp.Dialog::from_jobject(self.0)
}

///|
pub extend ComponentDialog with @AndroidApp.IsDialog::{as_dialog}

///|
pub impl @AndroidContent.IsDialogInterface for ComponentDialog with fn as_dialog_interface(
  self,
) {
  @AndroidContent.DialogInterface::from_jobject(self.0)
}

///|
pub extend ComponentDialog with @AndroidContent.IsDialogInterface::{
  as_dialog_interface,
}

///|
pub impl @AndroidView.IsKeyEvent_Callback for ComponentDialog with fn as_key_event_callback(
  self,
) {
  @AndroidView.KeyEvent_Callback::from_jobject(self.0)
}

///|
pub extend ComponentDialog with @AndroidView.IsKeyEvent_Callback::{
  as_key_event_callback,
}

///|
pub impl @AndroidView.IsView_OnCreateContextMenuListener for ComponentDialog with fn as_view_on_create_context_menu_listener(
  self,
) {
  @AndroidView.View_OnCreateContextMenuListener::from_jobject(self.0)
}

///|
pub extend ComponentDialog with @AndroidView.IsView_OnCreateContextMenuListener::{
  as_view_on_create_context_menu_listener,
}

///|
pub impl @AndroidView.IsWindow_Callback for ComponentDialog with fn as_window_callback(
  self,
) {
  @AndroidView.Window_Callback::from_jobject(self.0)
}

///|
pub extend ComponentDialog with @AndroidView.IsWindow_Callback::{
  as_window_callback,
}

///|
pub impl IsOnBackPressedDispatcherOwner for ComponentDialog with fn as_on_back_pressed_dispatcher_owner(
  self,
) {
  OnBackPressedDispatcherOwner::from_jobject(self.0)
}

///|
pub extend ComponentDialog with IsOnBackPressedDispatcherOwner::{
  as_on_back_pressed_dispatcher_owner,
}

///|
pub impl @AndroidxLifecycle.IsLifecycleOwner for ComponentDialog with fn as_lifecycle_owner(
  self,
) {
  @AndroidxLifecycle.LifecycleOwner::from_jobject(self.0)
}

///|
pub extend ComponentDialog with @AndroidxLifecycle.IsLifecycleOwner::{
  as_lifecycle_owner,
}

///|
pub impl @AndroidxNavigationevent.IsNavigationEventDispatcherOwner for ComponentDialog with fn as_navigation_event_dispatcher_owner(
  self,
) {
  @AndroidxNavigationevent.NavigationEventDispatcherOwner::from_jobject(self.0)
}

///|
pub extend ComponentDialog with @AndroidxNavigationevent.IsNavigationEventDispatcherOwner::{
  as_navigation_event_dispatcher_owner,
}

///|
pub impl @AndroidxSavedstate.IsSavedStateRegistryOwner for ComponentDialog with fn as_saved_state_registry_owner(
  self,
) {
  @AndroidxSavedstate.SavedStateRegistryOwner::from_jobject(self.0)
}

///|
pub extend ComponentDialog with @AndroidxSavedstate.IsSavedStateRegistryOwner::{
  as_saved_state_registry_owner,
}

///|
pub impl @JavaLang.IsObject for ComponentDialog with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ComponentDialog with @JavaLang.IsObject::{as_object}

///|
let m_component_dialog__add_content_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentDialog", b"addContentView", b"(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentDialog#addContentView(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] ComponentDialog::add_content_view(
  self : ComponentDialog,
  view : T0,
  params : T1?,
) -> Unit {
  let held1 = match params {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view_group_layout_params().as_jobject()
  }
  m_component_dialog__add_content_view.invoke_void_obj_obj(
    self.0,
    view.as_view().as_jobject(),
    held1,
  )
}

///|
let m_component_dialog__initialize_view_tree_owners : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentDialog", b"initializeViewTreeOwners", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentDialog#initializeViewTreeOwners()>
pub fn ComponentDialog::initialize_view_tree_owners(
  self : ComponentDialog,
) -> Unit {
  m_component_dialog__initialize_view_tree_owners.invoke_void_0(self.0)
}

///|
let m_component_dialog__lifecycle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentDialog", b"getLifecycle", b"()Landroidx/lifecycle/Lifecycle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentDialog#getLifecycle()>
pub fn ComponentDialog::lifecycle(
  self : ComponentDialog,
) -> @AndroidxLifecycle.Lifecycle {
  let value = m_component_dialog__lifecycle.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxLifecycle.Lifecycle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidxLifecycle.Lifecycle::from_jobject(obj)
  }
}

///|
let m_component_dialog__navigation_event_dispatcher : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentDialog", b"getNavigationEventDispatcher", b"()Landroidx/navigationevent/NavigationEventDispatcher;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentDialog#getNavigationEventDispatcher()>
pub fn ComponentDialog::navigation_event_dispatcher(
  self : ComponentDialog,
) -> @AndroidxNavigationevent.NavigationEventDispatcher {
  let value = m_component_dialog__navigation_event_dispatcher.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxNavigationevent.NavigationEventDispatcher::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxNavigationevent.NavigationEventDispatcher::from_jobject(obj)
  }
}

///|
let m_component_dialog__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentDialog", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentDialog#ComponentDialog(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] ComponentDialog::new(
  context : T,
) -> ComponentDialog {
  let made = m_component_dialog__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => ComponentDialog::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ComponentDialog::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_component_dialog__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentDialog", b"<init>", b"(Landroid/content/Context;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentDialog#ComponentDialog(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] ComponentDialog::new_int(
  context : T,
  theme_res_id : Int32,
) -> ComponentDialog {
  let args = m_component_dialog__new_int.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, theme_res_id)
  let made = m_component_dialog__new_int.invoke_new(args)
  m_component_dialog__new_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => ComponentDialog::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ComponentDialog::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_component_dialog__on_back_pressed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentDialog", b"onBackPressed", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentDialog#onBackPressed()>
pub fn ComponentDialog::on_back_pressed(self : ComponentDialog) -> Unit {
  m_component_dialog__on_back_pressed.invoke_void_0(self.0)
}

///|
let m_component_dialog__on_back_pressed_dispatcher : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentDialog", b"getOnBackPressedDispatcher", b"()Landroidx/activity/OnBackPressedDispatcher;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentDialog#getOnBackPressedDispatcher()>
pub fn ComponentDialog::on_back_pressed_dispatcher(
  self : ComponentDialog,
) -> OnBackPressedDispatcher {
  let value = m_component_dialog__on_back_pressed_dispatcher.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      OnBackPressedDispatcher::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => OnBackPressedDispatcher::from_jobject(obj)
  }
}

///|
let m_component_dialog__on_create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentDialog", b"onCreate", b"(Landroid/os/Bundle;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentDialog#onCreate(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ComponentDialog::on_create(
  self : ComponentDialog,
  saved_instance_state : T?,
) -> Unit {
  let held0 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_component_dialog__on_create.invoke_void_obj(self.0, held0)
}

///|
let m_component_dialog__on_save_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentDialog", b"onSaveInstanceState", b"()Landroid/os/Bundle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentDialog#onSaveInstanceState()>
pub fn ComponentDialog::on_save_instance_state(
  self : ComponentDialog,
) -> @AndroidOs.Bundle {
  let value = m_component_dialog__on_save_instance_state.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Bundle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Bundle::from_jobject(obj)
  }
}

///|
let m_component_dialog__on_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentDialog", b"onStart", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentDialog#onStart()>
pub fn ComponentDialog::on_start(self : ComponentDialog) -> Unit {
  m_component_dialog__on_start.invoke_void_0(self.0)
}

///|
let m_component_dialog__on_stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentDialog", b"onStop", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentDialog#onStop()>
pub fn ComponentDialog::on_stop(self : ComponentDialog) -> Unit {
  m_component_dialog__on_stop.invoke_void_0(self.0)
}

///|
let m_component_dialog__saved_state_registry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentDialog", b"getSavedStateRegistry", b"()Landroidx/savedstate/SavedStateRegistry;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentDialog#getSavedStateRegistry()>
pub fn ComponentDialog::saved_state_registry(
  self : ComponentDialog,
) -> @AndroidxSavedstate.SavedStateRegistry {
  let value = m_component_dialog__saved_state_registry.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxSavedstate.SavedStateRegistry::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidxSavedstate.SavedStateRegistry::from_jobject(obj)
  }
}

///|
let m_component_dialog__set_content_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentDialog", b"setContentView", b"(Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentDialog#setContentView(android.view.View)>
pub fn[T : @AndroidView.IsView] ComponentDialog::set_content_view(
  self : ComponentDialog,
  view : T,
) -> Unit {
  m_component_dialog__set_content_view.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_component_dialog__set_content_view_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentDialog", b"setContentView", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentDialog#setContentView(int)>
pub fn ComponentDialog::set_content_view_int(
  self : ComponentDialog,
  layout_res_id : Int32,
) -> Unit {
  m_component_dialog__set_content_view_int.invoke_void_i32(
    self.0,
    layout_res_id,
  )
}

///|
let m_component_dialog__set_content_view_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentDialog", b"setContentView", b"(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentDialog#setContentView(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] ComponentDialog::set_content_view_layout_params(
  self : ComponentDialog,
  view : T0,
  params : T1?,
) -> Unit {
  let held1 = match params {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view_group_layout_params().as_jobject()
  }
  m_component_dialog__set_content_view_layout_params.invoke_void_obj_obj(
    self.0,
    view.as_view().as_jobject(),
    held1,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ComponentDialog::cast(
  obj : T,
) -> ComponentDialog? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Retrieve the Context this Dialog is running in.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getContext()>
pub fn ComponentDialog::context(
  self : ComponentDialog,
) -> @AndroidContent.Context {
  self.as_dialog().context()
}

///|
/// Retrieve the `ActionBar` attached to this dialog, if present.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getActionBar()>
pub fn ComponentDialog::action_bar(
  self : ComponentDialog,
) -> @AndroidApp.ActionBar? {
  self.as_dialog().action_bar()
}

///|
/// Sets the Activity that owns this dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setOwnerActivity(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] ComponentDialog::set_owner_activity(
  self : ComponentDialog,
  activity : T,
) -> Unit {
  self.as_dialog().set_owner_activity(activity)
}

///|
/// Returns the Activity that owns this Dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getOwnerActivity()>
pub fn ComponentDialog::owner_activity(
  self : ComponentDialog,
) -> @AndroidApp.Activity? {
  self.as_dialog().owner_activity()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#isShowing()>
pub fn ComponentDialog::is_showing(self : ComponentDialog) -> Bool {
  self.as_dialog().is_showing()
}

///|
/// Forces immediate creation of the dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#create()>
pub fn ComponentDialog::create(self : ComponentDialog) -> Unit {
  self.as_dialog().create()
}

///|
/// Start the dialog and display it on screen.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#show()>
pub fn ComponentDialog::show(self : ComponentDialog) -> Unit {
  self.as_dialog().show()
}

///|
/// Hide the dialog, but do not dismiss it.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#hide()>
pub fn ComponentDialog::hide(self : ComponentDialog) -> Unit {
  self.as_dialog().hide()
}

///|
/// Dismiss this dialog, removing it from the screen.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dismiss()>
pub fn ComponentDialog::dismiss(self : ComponentDialog) -> Unit {
  self.as_dialog().dismiss()
}

///|
/// Restore the state of the dialog from a previously saved bundle.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onRestoreInstanceState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ComponentDialog::on_restore_instance_state(
  self : ComponentDialog,
  saved_instance_state : T,
) -> Unit {
  self.as_dialog().on_restore_instance_state(saved_instance_state)
}

///|
/// Retrieve the current Window for the activity.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getWindow()>
pub fn ComponentDialog::window(self : ComponentDialog) -> @AndroidView.Window? {
  self.as_dialog().window()
}

///|
/// Call `android.view.Window#getCurrentFocus` on the Window if this Activity to return the currently focused view.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getCurrentFocus()>
pub fn ComponentDialog::current_focus(
  self : ComponentDialog,
) -> @AndroidView.View? {
  self.as_dialog().current_focus()
}

///|
/// Finds the first descendant view with the given ID or `null` if the ID is invalid (< 0), there is no matching view in the hierarchy, or the dialog has not yet been fully created (for
/// signature: <T:Landroid/view/View;>(I)TT;
/// Docs: <https://developer.android.com/reference/android/app/Dialog#findViewById(int)>
pub fn ComponentDialog::find_view_by_id(
  self : ComponentDialog,
  id : Int32,
) -> @AndroidView.View? {
  self.as_dialog().find_view_by_id(id)
}

///|
/// Finds the first descendant view with the given ID or throws an IllegalArgumentException if the ID is invalid (< 0), there is no matching view in the hierarchy, or the dialog has not yet
/// signature: <T:Landroid/view/View;>(I)TT;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#requireViewById(int)>
pub fn ComponentDialog::require_view_by_id(
  self : ComponentDialog,
  id : Int32,
) -> @AndroidView.View raise @JniRuntime.JniError {
  self.as_dialog().require_view_by_id(id)
}

///|
/// Set the title text for this dialog's window.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] ComponentDialog::set_title(
  self : ComponentDialog,
  title : T,
) -> Unit {
  self.as_dialog().set_title(title)
}

///|
/// Set the title text for this dialog's window.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setTitle(int)>
pub fn ComponentDialog::set_title_int(
  self : ComponentDialog,
  title_id : Int32,
) -> Unit {
  self.as_dialog().set_title_int(title_id)
}

///|
/// A key was pressed down.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onKeyDown(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] ComponentDialog::on_key_down(
  self : ComponentDialog,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_dialog().on_key_down(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyLongPress(int, KeyEvent)` KeyEvent.Callback.onKeyLongPress()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onKeyLongPress(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] ComponentDialog::on_key_long_press(
  self : ComponentDialog,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_dialog().on_key_long_press(key_code, event)
}

///|
/// A key was released.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onKeyUp(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] ComponentDialog::on_key_up(
  self : ComponentDialog,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_dialog().on_key_up(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyMultiple(int, int, KeyEvent)` KeyEvent.Callback.onKeyMultiple()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onKeyMultiple(int,%20int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] ComponentDialog::on_key_multiple(
  self : ComponentDialog,
  key_code : Int32,
  repeat_count : Int32,
  event : T,
) -> Bool {
  self.as_dialog().on_key_multiple(key_code, repeat_count, event)
}

///|
/// Called when a key shortcut event is not handled by any of the views in the Dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onKeyShortcut(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] ComponentDialog::on_key_shortcut(
  self : ComponentDialog,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_dialog().on_key_shortcut(key_code, event)
}

///|
/// Called when a touch screen event was not handled by any of the views under it.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] ComponentDialog::on_touch_event(
  self : ComponentDialog,
  event : T,
) -> Bool {
  self.as_dialog().on_touch_event(event)
}

///|
/// Called when the trackball was moved and not handled by any of the views inside of the activity.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] ComponentDialog::on_trackball_event(
  self : ComponentDialog,
  event : T,
) -> Bool {
  self.as_dialog().on_trackball_event(event)
}

///|
/// Called when a generic motion event was not handled by any of the views inside of the dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] ComponentDialog::on_generic_motion_event(
  self : ComponentDialog,
  event : T,
) -> Bool {
  self.as_dialog().on_generic_motion_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onWindowAttributesChanged(android.view.WindowManager.LayoutParams)>
pub fn[T : @AndroidView.IsWindowManager_LayoutParams] ComponentDialog::on_window_attributes_changed(
  self : ComponentDialog,
  params : T,
) -> Unit {
  self.as_dialog().on_window_attributes_changed(params)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onContentChanged()>
pub fn ComponentDialog::on_content_changed(self : ComponentDialog) -> Unit {
  self.as_dialog().on_content_changed()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onWindowFocusChanged(boolean)>
pub fn ComponentDialog::on_window_focus_changed(
  self : ComponentDialog,
  has_focus : Bool,
) -> Unit {
  self.as_dialog().on_window_focus_changed(has_focus)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onAttachedToWindow()>
pub fn ComponentDialog::on_attached_to_window(self : ComponentDialog) -> Unit {
  self.as_dialog().on_attached_to_window()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onDetachedFromWindow()>
pub fn ComponentDialog::on_detached_from_window(self : ComponentDialog) -> Unit {
  self.as_dialog().on_detached_from_window()
}

///|
/// Called to process key events.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchKeyEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] ComponentDialog::dispatch_key_event(
  self : ComponentDialog,
  event : T,
) -> Bool {
  self.as_dialog().dispatch_key_event(event)
}

///|
/// Called to process a key shortcut event.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchKeyShortcutEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] ComponentDialog::dispatch_key_shortcut_event(
  self : ComponentDialog,
  event : T,
) -> Bool {
  self.as_dialog().dispatch_key_shortcut_event(event)
}

///|
/// Called to process touch screen events.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] ComponentDialog::dispatch_touch_event(
  self : ComponentDialog,
  ev : T,
) -> Bool {
  self.as_dialog().dispatch_touch_event(ev)
}

///|
/// Called to process trackball events.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] ComponentDialog::dispatch_trackball_event(
  self : ComponentDialog,
  ev : T,
) -> Bool {
  self.as_dialog().dispatch_trackball_event(ev)
}

///|
/// Called to process generic motion events.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] ComponentDialog::dispatch_generic_motion_event(
  self : ComponentDialog,
  ev : T,
) -> Bool {
  self.as_dialog().dispatch_generic_motion_event(ev)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchPopulateAccessibilityEvent(android.view.accessibility.AccessibilityEvent)>
pub fn[T : @AndroidViewAccessibility.IsAccessibilityEvent] ComponentDialog::dispatch_populate_accessibility_event(
  self : ComponentDialog,
  event : T,
) -> Bool {
  self.as_dialog().dispatch_populate_accessibility_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onCreatePanelView(int)>
pub fn ComponentDialog::on_create_panel_view(
  self : ComponentDialog,
  feature_id : Int32,
) -> @AndroidView.View? {
  self.as_dialog().on_create_panel_view(feature_id)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onCreatePanelMenu(int,%20android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] ComponentDialog::on_create_panel_menu(
  self : ComponentDialog,
  feature_id : Int32,
  menu : T,
) -> Bool {
  self.as_dialog().on_create_panel_menu(feature_id, menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onPreparePanel(int,%20android.view.View,%20android.view.Menu)>
pub fn[T1 : @AndroidView.IsView, T2 : @AndroidView.IsMenu] ComponentDialog::on_prepare_panel(
  self : ComponentDialog,
  feature_id : Int32,
  view : T1?,
  menu : T2,
) -> Bool {
  self.as_dialog().on_prepare_panel(feature_id, view, menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onMenuOpened(int,%20android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] ComponentDialog::on_menu_opened(
  self : ComponentDialog,
  feature_id : Int32,
  menu : T,
) -> Bool {
  self.as_dialog().on_menu_opened(feature_id, menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onMenuItemSelected(int,%20android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] ComponentDialog::on_menu_item_selected(
  self : ComponentDialog,
  feature_id : Int32,
  item : T,
) -> Bool {
  self.as_dialog().on_menu_item_selected(feature_id, item)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onPanelClosed(int,%20android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] ComponentDialog::on_panel_closed(
  self : ComponentDialog,
  feature_id : Int32,
  menu : T,
) -> Unit {
  self.as_dialog().on_panel_closed(feature_id, menu)
}

///|
/// It is usually safe to proxy this call to the owner activity's `Activity#onCreateOptionsMenu(Menu)` if the client desires the same menu for this Dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onCreateOptionsMenu(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] ComponentDialog::on_create_options_menu(
  self : ComponentDialog,
  menu : T,
) -> Bool {
  self.as_dialog().on_create_options_menu(menu)
}

///|
/// It is usually safe to proxy this call to the owner activity's `Activity#onPrepareOptionsMenu(Menu)` if the client desires the same menu for this Dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onPrepareOptionsMenu(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] ComponentDialog::on_prepare_options_menu(
  self : ComponentDialog,
  menu : T,
) -> Bool {
  self.as_dialog().on_prepare_options_menu(menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onOptionsItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] ComponentDialog::on_options_item_selected(
  self : ComponentDialog,
  item : T,
) -> Bool {
  self.as_dialog().on_options_item_selected(item)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onOptionsMenuClosed(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] ComponentDialog::on_options_menu_closed(
  self : ComponentDialog,
  menu : T,
) -> Unit {
  self.as_dialog().on_options_menu_closed(menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#openOptionsMenu()>
pub fn ComponentDialog::open_options_menu(self : ComponentDialog) -> Unit {
  self.as_dialog().open_options_menu()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#closeOptionsMenu()>
pub fn ComponentDialog::close_options_menu(self : ComponentDialog) -> Unit {
  self.as_dialog().close_options_menu()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#invalidateOptionsMenu()>
pub fn ComponentDialog::invalidate_options_menu(self : ComponentDialog) -> Unit {
  self.as_dialog().invalidate_options_menu()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onCreateContextMenu(android.view.ContextMenu,%20android.view.View,%20android.view.ContextMenu.ContextMenuInfo)>
pub fn[
  T0 : @AndroidView.IsContextMenu,
  T1 : @AndroidView.IsView,
  T2 : @AndroidView.IsContextMenu_ContextMenuInfo,
] ComponentDialog::on_create_context_menu(
  self : ComponentDialog,
  menu : T0,
  v : T1,
  menu_info : T2,
) -> Unit {
  self.as_dialog().on_create_context_menu(menu, v, menu_info)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#registerForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] ComponentDialog::register_for_context_menu(
  self : ComponentDialog,
  view : T,
) -> Unit {
  self.as_dialog().register_for_context_menu(view)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#unregisterForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] ComponentDialog::unregister_for_context_menu(
  self : ComponentDialog,
  view : T,
) -> Unit {
  self.as_dialog().unregister_for_context_menu(view)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#openContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] ComponentDialog::open_context_menu(
  self : ComponentDialog,
  view : T,
) -> Unit {
  self.as_dialog().open_context_menu(view)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onContextItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] ComponentDialog::on_context_item_selected(
  self : ComponentDialog,
  item : T,
) -> Bool {
  self.as_dialog().on_context_item_selected(item)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onContextMenuClosed(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] ComponentDialog::on_context_menu_closed(
  self : ComponentDialog,
  menu : T,
) -> Unit {
  self.as_dialog().on_context_menu_closed(menu)
}

///|
/// This hook is called when the user signals the desire to start a search.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onSearchRequested(android.view.SearchEvent)>
pub fn[T : @AndroidView.IsSearchEvent] ComponentDialog::on_search_requested_search_event(
  self : ComponentDialog,
  search_event : T,
) -> Bool {
  self.as_dialog().on_search_requested_search_event(search_event)
}

///|
/// This hook is called when the user signals the desire to start a search.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onSearchRequested()>
pub fn ComponentDialog::on_search_requested(self : ComponentDialog) -> Bool {
  self.as_dialog().on_search_requested()
}

///|
/// During the onSearchRequested() callbacks, this function will return the `SearchEvent` that triggered the callback, if it exists.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getSearchEvent()>
pub fn ComponentDialog::search_event(
  self : ComponentDialog,
) -> @AndroidView.SearchEvent? {
  self.as_dialog().search_event()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onWindowStartingActionMode(android.view.ActionMode.Callback)>
pub fn[T : @AndroidView.IsActionMode_Callback] ComponentDialog::on_window_starting_action_mode(
  self : ComponentDialog,
  callback : T,
) -> @AndroidView.ActionMode? {
  self.as_dialog().on_window_starting_action_mode(callback)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onWindowStartingActionMode(android.view.ActionMode.Callback,%20int)>
pub fn[T : @AndroidView.IsActionMode_Callback] ComponentDialog::on_window_starting_action_mode_int(
  self : ComponentDialog,
  callback : T,
  type_ : Int32,
) -> @AndroidView.ActionMode? {
  self.as_dialog().on_window_starting_action_mode_int(callback, type_)
}

///|
/// Note that if you override this method you should always call through to the superclass implementation by calling super.onActionModeStarted(mode).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onActionModeStarted(android.view.ActionMode)>
pub fn[T : @AndroidView.IsActionMode] ComponentDialog::on_action_mode_started(
  self : ComponentDialog,
  mode : T,
) -> Unit {
  self.as_dialog().on_action_mode_started(mode)
}

///|
/// Note that if you override this method you should always call through to the superclass implementation by calling super.onActionModeFinished(mode).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onActionModeFinished(android.view.ActionMode)>
pub fn[T : @AndroidView.IsActionMode] ComponentDialog::on_action_mode_finished(
  self : ComponentDialog,
  mode : T,
) -> Unit {
  self.as_dialog().on_action_mode_finished(mode)
}

///|
/// Request that key events come to this dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#takeKeyEvents(boolean)>
pub fn ComponentDialog::take_key_events(
  self : ComponentDialog,
  get : Bool,
) -> Unit {
  self.as_dialog().take_key_events(get)
}

///|
/// Enable extended window features.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#requestWindowFeature(int)>
pub fn ComponentDialog::request_window_feature(
  self : ComponentDialog,
  feature_id : Int32,
) -> Bool {
  self.as_dialog().request_window_feature(feature_id)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawableResource`.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setFeatureDrawableResource(int,%20int)>
pub fn ComponentDialog::set_feature_drawable_resource(
  self : ComponentDialog,
  feature_id : Int32,
  res_id : Int32,
) -> Unit {
  self.as_dialog().set_feature_drawable_resource(feature_id, res_id)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawableUri`.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setFeatureDrawableUri(int,%20android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] ComponentDialog::set_feature_drawable_uri(
  self : ComponentDialog,
  feature_id : Int32,
  uri : T?,
) -> Unit {
  self.as_dialog().set_feature_drawable_uri(feature_id, uri)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawable(int, Drawable)`.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setFeatureDrawable(int,%20android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ComponentDialog::set_feature_drawable(
  self : ComponentDialog,
  feature_id : Int32,
  drawable : T?,
) -> Unit {
  self.as_dialog().set_feature_drawable(feature_id, drawable)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawableAlpha`.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setFeatureDrawableAlpha(int,%20int)>
pub fn ComponentDialog::set_feature_drawable_alpha(
  self : ComponentDialog,
  feature_id : Int32,
  alpha : Int32,
) -> Unit {
  self.as_dialog().set_feature_drawable_alpha(feature_id, alpha)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getLayoutInflater()>
pub fn ComponentDialog::layout_inflater(
  self : ComponentDialog,
) -> @AndroidView.LayoutInflater {
  self.as_dialog().layout_inflater()
}

///|
/// Sets whether this dialog is cancelable with the `KeyEvent#KEYCODE_BACK BACK` key.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setCancelable(boolean)>
pub fn ComponentDialog::set_cancelable(
  self : ComponentDialog,
  flag : Bool,
) -> Unit {
  self.as_dialog().set_cancelable(flag)
}

///|
/// Sets whether this dialog is canceled when touched outside the window's bounds.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setCanceledOnTouchOutside(boolean)>
pub fn ComponentDialog::set_canceled_on_touch_outside(
  self : ComponentDialog,
  cancel : Bool,
) -> Unit {
  self.as_dialog().set_canceled_on_touch_outside(cancel)
}

///|
/// Cancel the dialog. This is essentially the same as calling `#dismiss()`, but it will also call your `DialogInterface.OnCancelListener` (if registered).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#cancel()>
pub fn ComponentDialog::cancel(self : ComponentDialog) -> Unit {
  self.as_dialog().cancel()
}

///|
/// Set a listener to be invoked when the dialog is canceled.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setOnCancelListener(android.content.DialogInterface.OnCancelListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnCancelListener] ComponentDialog::set_on_cancel_listener(
  self : ComponentDialog,
  listener : T?,
) -> Unit {
  self.as_dialog().set_on_cancel_listener(listener)
}

///|
/// Set a message to be sent when the dialog is canceled.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setCancelMessage(android.os.Message)>
pub fn[T : @AndroidOs.IsMessage] ComponentDialog::set_cancel_message(
  self : ComponentDialog,
  msg : T?,
) -> Unit {
  self.as_dialog().set_cancel_message(msg)
}

///|
/// Set a listener to be invoked when the dialog is dismissed.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setOnDismissListener(android.content.DialogInterface.OnDismissListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnDismissListener] ComponentDialog::set_on_dismiss_listener(
  self : ComponentDialog,
  listener : T?,
) -> Unit {
  self.as_dialog().set_on_dismiss_listener(listener)
}

///|
/// Sets a listener to be invoked when the dialog is shown.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setOnShowListener(android.content.DialogInterface.OnShowListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnShowListener] ComponentDialog::set_on_show_listener(
  self : ComponentDialog,
  listener : T?,
) -> Unit {
  self.as_dialog().set_on_show_listener(listener)
}

///|
/// Set a message to be sent when the dialog is dismissed.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setDismissMessage(android.os.Message)>
pub fn[T : @AndroidOs.IsMessage] ComponentDialog::set_dismiss_message(
  self : ComponentDialog,
  msg : T?,
) -> Unit {
  self.as_dialog().set_dismiss_message(msg)
}

///|
/// By default, this will use the owner Activity's suggested stream type.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setVolumeControlStream(int)>
pub fn ComponentDialog::set_volume_control_stream(
  self : ComponentDialog,
  stream_type : Int32,
) -> Unit {
  self.as_dialog().set_volume_control_stream(stream_type)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getVolumeControlStream()>
pub fn ComponentDialog::volume_control_stream(self : ComponentDialog) -> Int32 {
  self.as_dialog().volume_control_stream()
}

///|
/// Sets the callback that will be called if a key is dispatched to the dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setOnKeyListener(android.content.DialogInterface.OnKeyListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnKeyListener] ComponentDialog::set_on_key_listener(
  self : ComponentDialog,
  on_key_listener : T?,
) -> Unit {
  self.as_dialog().set_on_key_listener(on_key_listener)
}

///|
/// Returns the `OnBackInvokedDispatcher` instance associated with the window that this dialog is attached to.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getOnBackInvokedDispatcher()>
pub fn ComponentDialog::on_back_invoked_dispatcher(
  self : ComponentDialog,
) -> @AndroidWindow.OnBackInvokedDispatcher raise @JniRuntime.JniError {
  self.as_dialog().on_back_invoked_dispatcher()
}

///|
/// Called when Keyboard Shortcuts are requested for the current window.
/// signature: (Ljava/util/List<Landroid/view/KeyboardShortcutGroup;>;Landroid/view/Menu;I)V
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#onProvideKeyboardShortcuts(java.util.List,%20android.view.Menu,%20int)>
pub fn[T0 : @JavaUtil.IsList, T1 : @AndroidView.IsMenu] ComponentDialog::on_provide_keyboard_shortcuts(
  self : ComponentDialog,
  data : T0,
  menu : T1?,
  device_id : Int32,
) -> Unit {
  self.as_window_callback().on_provide_keyboard_shortcuts(data, menu, device_id)
}

///|
/// Called when pointer capture is enabled or disabled for the current window.
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#onPointerCaptureChanged(boolean)>
pub fn ComponentDialog::on_pointer_capture_changed(
  self : ComponentDialog,
  has_capture : Bool,
) -> Unit {
  self.as_window_callback().on_pointer_capture_changed(has_capture)
}
