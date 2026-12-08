///|
/// Base class for Dialogs.
/// Docs: <https://developer.android.com/reference/android/app/Dialog>
/// java: android.app.Dialog
pub struct Dialog(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Dialog with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Dialog with fn from_jobject(obj) {
  Dialog(obj)
}

///|
pub impl @JniRuntime.JavaObject for Dialog with fn static_class_name() {
  Some(b"android/app/Dialog")
}

///|
pub impl Eq for Dialog with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Dialog with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Dialog with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Dialog with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Dialog with Eq::{equal, not_equal}

///|
pub extend Dialog with Hash::{hash_combine, hash}

///|
pub extend Dialog with Show::{output, to_string}

///|
pub impl @debug.Debug for Dialog with fn to_repr(self) {
  @debug.Repr::opaque_("Dialog", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Dialog with @debug.Debug::{to_repr}

///|
pub(open) trait IsDialog {
  fn as_dialog(Self) -> Dialog
}

///|
pub impl IsDialog for Dialog with fn as_dialog(self) {
  self
}

///|
pub extend Dialog with IsDialog::{as_dialog}

///|
pub impl @AndroidContent.IsDialogInterface for Dialog with fn as_dialog_interface(
  self,
) {
  @AndroidContent.DialogInterface::from_jobject(self.0)
}

///|
pub extend Dialog with @AndroidContent.IsDialogInterface::{as_dialog_interface}

///|
pub impl @AndroidView.IsKeyEvent_Callback for Dialog with fn as_key_event_callback(
  self,
) {
  @AndroidView.KeyEvent_Callback::from_jobject(self.0)
}

///|
pub extend Dialog with @AndroidView.IsKeyEvent_Callback::{as_key_event_callback}

///|
pub impl @AndroidView.IsView_OnCreateContextMenuListener for Dialog with fn as_view_on_create_context_menu_listener(
  self,
) {
  @AndroidView.View_OnCreateContextMenuListener::from_jobject(self.0)
}

///|
pub extend Dialog with @AndroidView.IsView_OnCreateContextMenuListener::{
  as_view_on_create_context_menu_listener,
}

///|
pub impl @AndroidView.IsWindow_Callback for Dialog with fn as_window_callback(
  self,
) {
  @AndroidView.Window_Callback::from_jobject(self.0)
}

///|
pub extend Dialog with @AndroidView.IsWindow_Callback::{as_window_callback}

///|
pub impl @JavaLang.IsObject for Dialog with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Dialog with @JavaLang.IsObject::{as_object}

///|
let m_dialog__action_bar : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"getActionBar", b"()Landroid/app/ActionBar;", false,
)

///|
/// Retrieve the `ActionBar` attached to this dialog, if present.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getActionBar()>
pub fn Dialog::action_bar(self : Dialog) -> ActionBar? {
  let value = m_dialog__action_bar.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ActionBar::from_jobject(obj))
  }
}

///|
let m_dialog__add_content_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"addContentView", b"(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V",
  false,
)

///|
/// Add an additional content view to the screen.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#addContentView(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] Dialog::add_content_view(
  self : Dialog,
  view : T0,
  params : T1?,
) -> Unit {
  let held1 = match params {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view_group_layout_params().as_jobject()
  }
  m_dialog__add_content_view.invoke_void_obj_obj(
    self.0,
    view.as_view().as_jobject(),
    held1,
  )
}

///|
let m_dialog__cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"cancel", b"()V", false,
)

///|
/// Cancel the dialog. This is essentially the same as calling `#dismiss()`, but it will also call your `DialogInterface.OnCancelListener` (if registered).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#cancel()>
pub fn Dialog::cancel(self : Dialog) -> Unit {
  m_dialog__cancel.invoke_void_0(self.0)
}

///|
let m_dialog__close_options_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"closeOptionsMenu", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#closeOptionsMenu()>
pub fn Dialog::close_options_menu(self : Dialog) -> Unit {
  m_dialog__close_options_menu.invoke_void_0(self.0)
}

///|
let m_dialog__context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"getContext", b"()Landroid/content/Context;", false,
)

///|
/// Retrieve the Context this Dialog is running in.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getContext()>
pub fn Dialog::context(self : Dialog) -> @AndroidContent.Context {
  let value = m_dialog__context.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.Context::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.Context::from_jobject(obj)
  }
}

///|
let m_dialog__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"create", b"()V", false,
)

///|
/// Forces immediate creation of the dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#create()>
pub fn Dialog::create(self : Dialog) -> Unit {
  m_dialog__create.invoke_void_0(self.0)
}

///|
let m_dialog__current_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"getCurrentFocus", b"()Landroid/view/View;", false,
)

///|
/// Call `android.view.Window#getCurrentFocus` on the Window if this Activity to return the currently focused view.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getCurrentFocus()>
pub fn Dialog::current_focus(self : Dialog) -> @AndroidView.View? {
  let value = m_dialog__current_focus.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_dialog__dismiss : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"dismiss", b"()V", false,
)

///|
/// Dismiss this dialog, removing it from the screen.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dismiss()>
pub fn Dialog::dismiss(self : Dialog) -> Unit {
  m_dialog__dismiss.invoke_void_0(self.0)
}

///|
let m_dialog__dispatch_generic_motion_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"dispatchGenericMotionEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Called to process generic motion events.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] Dialog::dispatch_generic_motion_event(
  self : Dialog,
  ev : T,
) -> Bool {
  let value = m_dialog__dispatch_generic_motion_event.invoke_bool_obj(
    self.0,
    ev.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_dialog__dispatch_key_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"dispatchKeyEvent", b"(Landroid/view/KeyEvent;)Z", false,
)

///|
/// Called to process key events.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchKeyEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] Dialog::dispatch_key_event(
  self : Dialog,
  event : T,
) -> Bool {
  let value = m_dialog__dispatch_key_event.invoke_bool_obj(
    self.0,
    event.as_key_event().as_jobject(),
  )
  value
}

///|
let m_dialog__dispatch_key_shortcut_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"dispatchKeyShortcutEvent", b"(Landroid/view/KeyEvent;)Z",
  false,
)

///|
/// Called to process a key shortcut event.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchKeyShortcutEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] Dialog::dispatch_key_shortcut_event(
  self : Dialog,
  event : T,
) -> Bool {
  let value = m_dialog__dispatch_key_shortcut_event.invoke_bool_obj(
    self.0,
    event.as_key_event().as_jobject(),
  )
  value
}

///|
let m_dialog__dispatch_populate_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"dispatchPopulateAccessibilityEvent", b"(Landroid/view/accessibility/AccessibilityEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchPopulateAccessibilityEvent(android.view.accessibility.AccessibilityEvent)>
pub fn[T : @AndroidViewAccessibility.IsAccessibilityEvent] Dialog::dispatch_populate_accessibility_event(
  self : Dialog,
  event : T,
) -> Bool {
  let value = m_dialog__dispatch_populate_accessibility_event.invoke_bool_obj(
    self.0,
    event.as_accessibility_event().as_jobject(),
  )
  value
}

///|
let m_dialog__dispatch_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"dispatchTouchEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Called to process touch screen events.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] Dialog::dispatch_touch_event(
  self : Dialog,
  ev : T,
) -> Bool {
  let value = m_dialog__dispatch_touch_event.invoke_bool_obj(
    self.0,
    ev.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_dialog__dispatch_trackball_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"dispatchTrackballEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Called to process trackball events.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] Dialog::dispatch_trackball_event(
  self : Dialog,
  ev : T,
) -> Bool {
  let value = m_dialog__dispatch_trackball_event.invoke_bool_obj(
    self.0,
    ev.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_dialog__find_view_by_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"findViewById", b"(I)Landroid/view/View;", false,
)

///|
/// Finds the first descendant view with the given ID or `null` if the ID is invalid (< 0), there is no matching view in the hierarchy, or the dialog has not yet been fully created (for
/// signature: <T:Landroid/view/View;>(I)TT;
/// Docs: <https://developer.android.com/reference/android/app/Dialog#findViewById(int)>
pub fn Dialog::find_view_by_id(self : Dialog, id : Int32) -> @AndroidView.View? {
  let value = m_dialog__find_view_by_id.invoke_obj_i32(self.0, id)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_dialog__hide : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"hide", b"()V", false,
)

///|
/// Hide the dialog, but do not dismiss it.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#hide()>
pub fn Dialog::hide(self : Dialog) -> Unit {
  m_dialog__hide.invoke_void_0(self.0)
}

///|
let m_dialog__invalidate_options_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"invalidateOptionsMenu", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#invalidateOptionsMenu()>
pub fn Dialog::invalidate_options_menu(self : Dialog) -> Unit {
  m_dialog__invalidate_options_menu.invoke_void_0(self.0)
}

///|
let m_dialog__is_showing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"isShowing", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#isShowing()>
pub fn Dialog::is_showing(self : Dialog) -> Bool {
  let value = m_dialog__is_showing.invoke_bool_0(self.0)
  value
}

///|
let m_dialog__layout_inflater : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"getLayoutInflater", b"()Landroid/view/LayoutInflater;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getLayoutInflater()>
pub fn Dialog::layout_inflater(self : Dialog) -> @AndroidView.LayoutInflater {
  let value = m_dialog__layout_inflater.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidView.LayoutInflater::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidView.LayoutInflater::from_jobject(obj)
  }
}

///|
let m_dialog__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"<init>", b"(Landroid/content/Context;)V", false,
)

///|
/// Creates a dialog window that uses the default dialog theme.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#Dialog(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] Dialog::new(context : T) -> Dialog {
  let made = m_dialog__new.invoke_new_obj(context.as_context().as_jobject())
  match made {
    Some(obj) => Dialog::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Dialog::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_dialog__new_bool_on_cancel_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"<init>", b"(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#Dialog(android.content.Context,%20boolean,%20android.content.DialogInterface.OnCancelListener)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T2 : @AndroidContent.IsDialogInterface_OnCancelListener,
] Dialog::new_bool_on_cancel_listener(
  context : T0,
  cancelable : Bool,
  cancel_listener : T2?,
) -> Dialog {
  let args = m_dialog__new_bool_on_cancel_listener.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, cancelable)
  let held2 = match cancel_listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_dialog_interface_on_cancel_listener().as_jobject()
  }
  args.set_obj(2, held2)
  let made = m_dialog__new_bool_on_cancel_listener.invoke_new(args)
  m_dialog__new_bool_on_cancel_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => Dialog::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Dialog::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_dialog__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"<init>", b"(Landroid/content/Context;I)V", false,
)

///|
/// Creates a dialog window that uses a custom dialog style.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#Dialog(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] Dialog::new_int(
  context : T,
  theme_res_id : Int32,
) -> Dialog {
  let args = m_dialog__new_int.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, theme_res_id)
  let made = m_dialog__new_int.invoke_new(args)
  m_dialog__new_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => Dialog::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Dialog::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_dialog__on_action_mode_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"onActionModeFinished", b"(Landroid/view/ActionMode;)V",
  false,
)

///|
/// Note that if you override this method you should always call through to the superclass implementation by calling super.onActionModeFinished(mode).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onActionModeFinished(android.view.ActionMode)>
pub fn[T : @AndroidView.IsActionMode] Dialog::on_action_mode_finished(
  self : Dialog,
  mode : T,
) -> Unit {
  m_dialog__on_action_mode_finished.invoke_void_obj(
    self.0,
    mode.as_action_mode().as_jobject(),
  )
}

///|
let m_dialog__on_action_mode_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"onActionModeStarted", b"(Landroid/view/ActionMode;)V",
  false,
)

///|
/// Note that if you override this method you should always call through to the superclass implementation by calling super.onActionModeStarted(mode).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onActionModeStarted(android.view.ActionMode)>
pub fn[T : @AndroidView.IsActionMode] Dialog::on_action_mode_started(
  self : Dialog,
  mode : T,
) -> Unit {
  m_dialog__on_action_mode_started.invoke_void_obj(
    self.0,
    mode.as_action_mode().as_jobject(),
  )
}

///|
let m_dialog__on_attached_to_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"onAttachedToWindow", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onAttachedToWindow()>
pub fn Dialog::on_attached_to_window(self : Dialog) -> Unit {
  m_dialog__on_attached_to_window.invoke_void_0(self.0)
}

///|
let m_dialog__on_back_invoked_dispatcher : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"getOnBackInvokedDispatcher", b"()Landroid/window/OnBackInvokedDispatcher;",
  false,
)

///|
/// Returns the `OnBackInvokedDispatcher` instance associated with the window that this dialog is attached to.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getOnBackInvokedDispatcher()>
pub fn Dialog::on_back_invoked_dispatcher(
  self : Dialog,
) -> @AndroidWindow.OnBackInvokedDispatcher raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_dialog__on_back_invoked_dispatcher.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidWindow.OnBackInvokedDispatcher::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidWindow.OnBackInvokedDispatcher::from_jobject(obj)
  }
}

///|
pub fn Dialog::on_back_invoked_dispatcher_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_dialog__on_back_pressed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"onBackPressed", b"()V", false,
)

///|
/// Called when the dialog has detected the user's press of the back key.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onBackPressed()>
pub fn Dialog::on_back_pressed(self : Dialog) -> Unit {
  m_dialog__on_back_pressed.invoke_void_0(self.0)
}

///|
let m_dialog__on_content_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"onContentChanged", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onContentChanged()>
pub fn Dialog::on_content_changed(self : Dialog) -> Unit {
  m_dialog__on_content_changed.invoke_void_0(self.0)
}

///|
let m_dialog__on_context_item_selected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"onContextItemSelected", b"(Landroid/view/MenuItem;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onContextItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] Dialog::on_context_item_selected(
  self : Dialog,
  item : T,
) -> Bool {
  let value = m_dialog__on_context_item_selected.invoke_bool_obj(
    self.0,
    item.as_menu_item().as_jobject(),
  )
  value
}

///|
let m_dialog__on_context_menu_closed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"onContextMenuClosed", b"(Landroid/view/Menu;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onContextMenuClosed(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] Dialog::on_context_menu_closed(
  self : Dialog,
  menu : T,
) -> Unit {
  m_dialog__on_context_menu_closed.invoke_void_obj(
    self.0,
    menu.as_menu().as_jobject(),
  )
}

///|
let m_dialog__on_create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"onCreate", b"(Landroid/os/Bundle;)V", false,
)

///|
/// Similar to `Activity#onCreate`, you should initialize your dialog in this method, including calling `#setContentView`.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onCreate(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Dialog::on_create(
  self : Dialog,
  saved_instance_state : T,
) -> Unit {
  m_dialog__on_create.invoke_void_obj(
    self.0,
    saved_instance_state.as_bundle().as_jobject(),
  )
}

///|
let m_dialog__on_create_context_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"onCreateContextMenu", b"(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onCreateContextMenu(android.view.ContextMenu,%20android.view.View,%20android.view.ContextMenu.ContextMenuInfo)>
pub fn[
  T0 : @AndroidView.IsContextMenu,
  T1 : @AndroidView.IsView,
  T2 : @AndroidView.IsContextMenu_ContextMenuInfo,
] Dialog::on_create_context_menu(
  self : Dialog,
  menu : T0,
  v : T1,
  menu_info : T2,
) -> Unit {
  let args = m_dialog__on_create_context_menu.borrow_args(3)
  let held0 = menu.as_context_menu().as_jobject()
  args.set_obj(0, held0)
  let held1 = v.as_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = menu_info.as_context_menu_context_menu_info().as_jobject()
  args.set_obj(2, held2)
  m_dialog__on_create_context_menu.invoke_void(self.0, args)
  m_dialog__on_create_context_menu.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_dialog__on_create_options_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"onCreateOptionsMenu", b"(Landroid/view/Menu;)Z", false,
)

///|
/// It is usually safe to proxy this call to the owner activity's `Activity#onCreateOptionsMenu(Menu)` if the client desires the same menu for this Dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onCreateOptionsMenu(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] Dialog::on_create_options_menu(
  self : Dialog,
  menu : T,
) -> Bool {
  let value = m_dialog__on_create_options_menu.invoke_bool_obj(
    self.0,
    menu.as_menu().as_jobject(),
  )
  value
}

///|
let m_dialog__on_create_panel_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"onCreatePanelMenu", b"(ILandroid/view/Menu;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onCreatePanelMenu(int,%20android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] Dialog::on_create_panel_menu(
  self : Dialog,
  feature_id : Int32,
  menu : T,
) -> Bool {
  let args = m_dialog__on_create_panel_menu.borrow_args(2)
  args.set_i32(0, feature_id)
  let held1 = menu.as_menu().as_jobject()
  args.set_obj(1, held1)
  let value = m_dialog__on_create_panel_menu.invoke_bool(self.0, args)
  m_dialog__on_create_panel_menu.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_dialog__on_create_panel_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"onCreatePanelView", b"(I)Landroid/view/View;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onCreatePanelView(int)>
pub fn Dialog::on_create_panel_view(
  self : Dialog,
  feature_id : Int32,
) -> @AndroidView.View? {
  let value = m_dialog__on_create_panel_view.invoke_obj_i32(self.0, feature_id)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_dialog__on_detached_from_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"onDetachedFromWindow", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onDetachedFromWindow()>
pub fn Dialog::on_detached_from_window(self : Dialog) -> Unit {
  m_dialog__on_detached_from_window.invoke_void_0(self.0)
}

///|
let m_dialog__on_generic_motion_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"onGenericMotionEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Called when a generic motion event was not handled by any of the views inside of the dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] Dialog::on_generic_motion_event(
  self : Dialog,
  event : T,
) -> Bool {
  let value = m_dialog__on_generic_motion_event.invoke_bool_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_dialog__on_key_down : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"onKeyDown", b"(ILandroid/view/KeyEvent;)Z", false,
)

///|
/// A key was pressed down.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onKeyDown(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] Dialog::on_key_down(
  self : Dialog,
  key_code : Int32,
  event : T,
) -> Bool {
  let args = m_dialog__on_key_down.borrow_args(2)
  args.set_i32(0, key_code)
  let held1 = event.as_key_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_dialog__on_key_down.invoke_bool(self.0, args)
  m_dialog__on_key_down.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_dialog__on_key_long_press : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"onKeyLongPress", b"(ILandroid/view/KeyEvent;)Z", false,
)

///|
/// Default implementation of `KeyEvent.Callback#onKeyLongPress(int, KeyEvent)` KeyEvent.Callback.onKeyLongPress()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onKeyLongPress(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] Dialog::on_key_long_press(
  self : Dialog,
  key_code : Int32,
  event : T,
) -> Bool {
  let args = m_dialog__on_key_long_press.borrow_args(2)
  args.set_i32(0, key_code)
  let held1 = event.as_key_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_dialog__on_key_long_press.invoke_bool(self.0, args)
  m_dialog__on_key_long_press.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_dialog__on_key_multiple : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"onKeyMultiple", b"(IILandroid/view/KeyEvent;)Z", false,
)

///|
/// Default implementation of `KeyEvent.Callback#onKeyMultiple(int, int, KeyEvent)` KeyEvent.Callback.onKeyMultiple()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onKeyMultiple(int,%20int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] Dialog::on_key_multiple(
  self : Dialog,
  key_code : Int32,
  repeat_count : Int32,
  event : T,
) -> Bool {
  let args = m_dialog__on_key_multiple.borrow_args(3)
  args.set_i32(0, key_code)
  args.set_i32(1, repeat_count)
  let held2 = event.as_key_event().as_jobject()
  args.set_obj(2, held2)
  let value = m_dialog__on_key_multiple.invoke_bool(self.0, args)
  m_dialog__on_key_multiple.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_dialog__on_key_shortcut : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"onKeyShortcut", b"(ILandroid/view/KeyEvent;)Z", false,
)

///|
/// Called when a key shortcut event is not handled by any of the views in the Dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onKeyShortcut(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] Dialog::on_key_shortcut(
  self : Dialog,
  key_code : Int32,
  event : T,
) -> Bool {
  let args = m_dialog__on_key_shortcut.borrow_args(2)
  args.set_i32(0, key_code)
  let held1 = event.as_key_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_dialog__on_key_shortcut.invoke_bool(self.0, args)
  m_dialog__on_key_shortcut.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_dialog__on_key_up : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"onKeyUp", b"(ILandroid/view/KeyEvent;)Z", false,
)

///|
/// A key was released.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onKeyUp(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] Dialog::on_key_up(
  self : Dialog,
  key_code : Int32,
  event : T,
) -> Bool {
  let args = m_dialog__on_key_up.borrow_args(2)
  args.set_i32(0, key_code)
  let held1 = event.as_key_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_dialog__on_key_up.invoke_bool(self.0, args)
  m_dialog__on_key_up.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_dialog__on_menu_item_selected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"onMenuItemSelected", b"(ILandroid/view/MenuItem;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onMenuItemSelected(int,%20android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] Dialog::on_menu_item_selected(
  self : Dialog,
  feature_id : Int32,
  item : T,
) -> Bool {
  let args = m_dialog__on_menu_item_selected.borrow_args(2)
  args.set_i32(0, feature_id)
  let held1 = item.as_menu_item().as_jobject()
  args.set_obj(1, held1)
  let value = m_dialog__on_menu_item_selected.invoke_bool(self.0, args)
  m_dialog__on_menu_item_selected.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_dialog__on_menu_opened : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"onMenuOpened", b"(ILandroid/view/Menu;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onMenuOpened(int,%20android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] Dialog::on_menu_opened(
  self : Dialog,
  feature_id : Int32,
  menu : T,
) -> Bool {
  let args = m_dialog__on_menu_opened.borrow_args(2)
  args.set_i32(0, feature_id)
  let held1 = menu.as_menu().as_jobject()
  args.set_obj(1, held1)
  let value = m_dialog__on_menu_opened.invoke_bool(self.0, args)
  m_dialog__on_menu_opened.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_dialog__on_options_item_selected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"onOptionsItemSelected", b"(Landroid/view/MenuItem;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onOptionsItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] Dialog::on_options_item_selected(
  self : Dialog,
  item : T,
) -> Bool {
  let value = m_dialog__on_options_item_selected.invoke_bool_obj(
    self.0,
    item.as_menu_item().as_jobject(),
  )
  value
}

///|
let m_dialog__on_options_menu_closed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"onOptionsMenuClosed", b"(Landroid/view/Menu;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onOptionsMenuClosed(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] Dialog::on_options_menu_closed(
  self : Dialog,
  menu : T,
) -> Unit {
  m_dialog__on_options_menu_closed.invoke_void_obj(
    self.0,
    menu.as_menu().as_jobject(),
  )
}

///|
let m_dialog__on_panel_closed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"onPanelClosed", b"(ILandroid/view/Menu;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onPanelClosed(int,%20android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] Dialog::on_panel_closed(
  self : Dialog,
  feature_id : Int32,
  menu : T,
) -> Unit {
  m_dialog__on_panel_closed.invoke_void_i32_obj(
    self.0,
    feature_id,
    menu.as_menu().as_jobject(),
  )
}

///|
let m_dialog__on_prepare_options_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"onPrepareOptionsMenu", b"(Landroid/view/Menu;)Z", false,
)

///|
/// It is usually safe to proxy this call to the owner activity's `Activity#onPrepareOptionsMenu(Menu)` if the client desires the same menu for this Dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onPrepareOptionsMenu(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] Dialog::on_prepare_options_menu(
  self : Dialog,
  menu : T,
) -> Bool {
  let value = m_dialog__on_prepare_options_menu.invoke_bool_obj(
    self.0,
    menu.as_menu().as_jobject(),
  )
  value
}

///|
let m_dialog__on_prepare_panel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"onPreparePanel", b"(ILandroid/view/View;Landroid/view/Menu;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onPreparePanel(int,%20android.view.View,%20android.view.Menu)>
pub fn[T1 : @AndroidView.IsView, T2 : @AndroidView.IsMenu] Dialog::on_prepare_panel(
  self : Dialog,
  feature_id : Int32,
  view : T1?,
  menu : T2,
) -> Bool {
  let args = m_dialog__on_prepare_panel.borrow_args(3)
  args.set_i32(0, feature_id)
  let held1 = match view {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = menu.as_menu().as_jobject()
  args.set_obj(2, held2)
  let value = m_dialog__on_prepare_panel.invoke_bool(self.0, args)
  m_dialog__on_prepare_panel.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_dialog__on_restore_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"onRestoreInstanceState", b"(Landroid/os/Bundle;)V", false,
)

///|
/// Restore the state of the dialog from a previously saved bundle.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onRestoreInstanceState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Dialog::on_restore_instance_state(
  self : Dialog,
  saved_instance_state : T,
) -> Unit {
  m_dialog__on_restore_instance_state.invoke_void_obj(
    self.0,
    saved_instance_state.as_bundle().as_jobject(),
  )
}

///|
let m_dialog__on_save_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"onSaveInstanceState", b"()Landroid/os/Bundle;", false,
)

///|
/// Saves the state of the dialog into a bundle.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onSaveInstanceState()>
pub fn Dialog::on_save_instance_state(self : Dialog) -> @AndroidOs.Bundle {
  let value = m_dialog__on_save_instance_state.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Bundle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Bundle::from_jobject(obj)
  }
}

///|
let m_dialog__on_search_requested : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"onSearchRequested", b"()Z", false,
)

///|
/// This hook is called when the user signals the desire to start a search.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onSearchRequested()>
pub fn Dialog::on_search_requested(self : Dialog) -> Bool {
  let value = m_dialog__on_search_requested.invoke_bool_0(self.0)
  value
}

///|
let m_dialog__on_search_requested_search_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"onSearchRequested", b"(Landroid/view/SearchEvent;)Z",
  false,
)

///|
/// This hook is called when the user signals the desire to start a search.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onSearchRequested(android.view.SearchEvent)>
pub fn[T : @AndroidView.IsSearchEvent] Dialog::on_search_requested_search_event(
  self : Dialog,
  search_event : T,
) -> Bool {
  let value = m_dialog__on_search_requested_search_event.invoke_bool_obj(
    self.0,
    search_event.as_search_event().as_jobject(),
  )
  value
}

///|
let m_dialog__on_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"onStart", b"()V", false,
)

///|
/// Called when the dialog is starting.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onStart()>
pub fn Dialog::on_start(self : Dialog) -> Unit {
  m_dialog__on_start.invoke_void_0(self.0)
}

///|
let m_dialog__on_stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"onStop", b"()V", false,
)

///|
/// Called to tell you that you're stopping.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onStop()>
pub fn Dialog::on_stop(self : Dialog) -> Unit {
  m_dialog__on_stop.invoke_void_0(self.0)
}

///|
let m_dialog__on_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"onTouchEvent", b"(Landroid/view/MotionEvent;)Z", false,
)

///|
/// Called when a touch screen event was not handled by any of the views under it.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] Dialog::on_touch_event(
  self : Dialog,
  event : T,
) -> Bool {
  let value = m_dialog__on_touch_event.invoke_bool_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_dialog__on_trackball_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"onTrackballEvent", b"(Landroid/view/MotionEvent;)Z", false,
)

///|
/// Called when the trackball was moved and not handled by any of the views inside of the activity.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] Dialog::on_trackball_event(
  self : Dialog,
  event : T,
) -> Bool {
  let value = m_dialog__on_trackball_event.invoke_bool_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_dialog__on_window_attributes_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"onWindowAttributesChanged", b"(Landroid/view/WindowManager$LayoutParams;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onWindowAttributesChanged(android.view.WindowManager.LayoutParams)>
pub fn[T : @AndroidView.IsWindowManager_LayoutParams] Dialog::on_window_attributes_changed(
  self : Dialog,
  params : T,
) -> Unit {
  m_dialog__on_window_attributes_changed.invoke_void_obj(
    self.0,
    params.as_window_manager_layout_params().as_jobject(),
  )
}

///|
let m_dialog__on_window_focus_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"onWindowFocusChanged", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onWindowFocusChanged(boolean)>
pub fn Dialog::on_window_focus_changed(self : Dialog, has_focus : Bool) -> Unit {
  m_dialog__on_window_focus_changed.invoke_void_bool(self.0, has_focus)
}

///|
let m_dialog__on_window_starting_action_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"onWindowStartingActionMode", b"(Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onWindowStartingActionMode(android.view.ActionMode.Callback)>
pub fn[T : @AndroidView.IsActionMode_Callback] Dialog::on_window_starting_action_mode(
  self : Dialog,
  callback : T,
) -> @AndroidView.ActionMode? {
  let value = m_dialog__on_window_starting_action_mode.invoke_obj_obj(
    self.0,
    callback.as_action_mode_callback().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.ActionMode::from_jobject(obj))
  }
}

///|
let m_dialog__on_window_starting_action_mode_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"onWindowStartingActionMode", b"(Landroid/view/ActionMode$Callback;I)Landroid/view/ActionMode;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onWindowStartingActionMode(android.view.ActionMode.Callback,%20int)>
pub fn[T : @AndroidView.IsActionMode_Callback] Dialog::on_window_starting_action_mode_int(
  self : Dialog,
  callback : T,
  type_ : Int32,
) -> @AndroidView.ActionMode? {
  let args = m_dialog__on_window_starting_action_mode_int.borrow_args(2)
  let held0 = callback.as_action_mode_callback().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, type_)
  let value = m_dialog__on_window_starting_action_mode_int.invoke_obj(
    self.0,
    args,
  )
  m_dialog__on_window_starting_action_mode_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.ActionMode::from_jobject(obj))
  }
}

///|
let m_dialog__open_context_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"openContextMenu", b"(Landroid/view/View;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#openContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] Dialog::open_context_menu(
  self : Dialog,
  view : T,
) -> Unit {
  m_dialog__open_context_menu.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_dialog__open_options_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"openOptionsMenu", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#openOptionsMenu()>
pub fn Dialog::open_options_menu(self : Dialog) -> Unit {
  m_dialog__open_options_menu.invoke_void_0(self.0)
}

///|
let m_dialog__owner_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"getOwnerActivity", b"()Landroid/app/Activity;", false,
)

///|
/// Returns the Activity that owns this Dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getOwnerActivity()>
pub fn Dialog::owner_activity(self : Dialog) -> Activity? {
  let value = m_dialog__owner_activity.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Activity::from_jobject(obj))
  }
}

///|
let m_dialog__register_for_context_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"registerForContextMenu", b"(Landroid/view/View;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#registerForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] Dialog::register_for_context_menu(
  self : Dialog,
  view : T,
) -> Unit {
  m_dialog__register_for_context_menu.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_dialog__request_window_feature : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"requestWindowFeature", b"(I)Z", false,
)

///|
/// Enable extended window features.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#requestWindowFeature(int)>
pub fn Dialog::request_window_feature(
  self : Dialog,
  feature_id : Int32,
) -> Bool {
  let value = m_dialog__request_window_feature.invoke_bool_i32(
    self.0,
    feature_id,
  )
  value
}

///|
let m_dialog__require_view_by_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"requireViewById", b"(I)Landroid/view/View;", false,
)

///|
/// Finds the first descendant view with the given ID or throws an IllegalArgumentException if the ID is invalid (< 0), there is no matching view in the hierarchy, or the dialog has not yet
/// signature: <T:Landroid/view/View;>(I)TT;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#requireViewById(int)>
pub fn Dialog::require_view_by_id(
  self : Dialog,
  id : Int32,
) -> @AndroidView.View raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_dialog__require_view_by_id.invoke_obj_i32(self.0, id)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidView.View::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidView.View::from_jobject(obj)
  }
}

///|
pub fn Dialog::require_view_by_id_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_dialog__search_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"getSearchEvent", b"()Landroid/view/SearchEvent;", false,
)

///|
/// During the onSearchRequested() callbacks, this function will return the `SearchEvent` that triggered the callback, if it exists.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getSearchEvent()>
pub fn Dialog::search_event(self : Dialog) -> @AndroidView.SearchEvent? {
  let value = m_dialog__search_event.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.SearchEvent::from_jobject(obj))
  }
}

///|
let m_dialog__set_cancel_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"setCancelMessage", b"(Landroid/os/Message;)V", false,
)

///|
/// Set a message to be sent when the dialog is canceled.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setCancelMessage(android.os.Message)>
pub fn[T : @AndroidOs.IsMessage] Dialog::set_cancel_message(
  self : Dialog,
  msg : T?,
) -> Unit {
  let held0 = match msg {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_message().as_jobject()
  }
  m_dialog__set_cancel_message.invoke_void_obj(self.0, held0)
}

///|
let m_dialog__set_cancelable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"setCancelable", b"(Z)V", false,
)

///|
/// Sets whether this dialog is cancelable with the `KeyEvent#KEYCODE_BACK BACK` key.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setCancelable(boolean)>
pub fn Dialog::set_cancelable(self : Dialog, flag : Bool) -> Unit {
  m_dialog__set_cancelable.invoke_void_bool(self.0, flag)
}

///|
let m_dialog__set_canceled_on_touch_outside : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"setCanceledOnTouchOutside", b"(Z)V", false,
)

///|
/// Sets whether this dialog is canceled when touched outside the window's bounds.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setCanceledOnTouchOutside(boolean)>
pub fn Dialog::set_canceled_on_touch_outside(
  self : Dialog,
  cancel : Bool,
) -> Unit {
  m_dialog__set_canceled_on_touch_outside.invoke_void_bool(self.0, cancel)
}

///|
let m_dialog__set_content_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"setContentView", b"(Landroid/view/View;)V", false,
)

///|
/// Set the screen content to an explicit view.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setContentView(android.view.View)>
pub fn[T : @AndroidView.IsView] Dialog::set_content_view(
  self : Dialog,
  view : T,
) -> Unit {
  m_dialog__set_content_view.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_dialog__set_content_view_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"setContentView", b"(I)V", false,
)

///|
/// Set the screen content from a layout resource.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setContentView(int)>
pub fn Dialog::set_content_view_int(
  self : Dialog,
  layout_res_id : Int32,
) -> Unit {
  m_dialog__set_content_view_int.invoke_void_i32(self.0, layout_res_id)
}

///|
let m_dialog__set_content_view_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"setContentView", b"(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V",
  false,
)

///|
/// Set the screen content to an explicit view.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setContentView(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] Dialog::set_content_view_layout_params(
  self : Dialog,
  view : T0,
  params : T1?,
) -> Unit {
  let held1 = match params {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view_group_layout_params().as_jobject()
  }
  m_dialog__set_content_view_layout_params.invoke_void_obj_obj(
    self.0,
    view.as_view().as_jobject(),
    held1,
  )
}

///|
let m_dialog__set_dismiss_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"setDismissMessage", b"(Landroid/os/Message;)V", false,
)

///|
/// Set a message to be sent when the dialog is dismissed.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setDismissMessage(android.os.Message)>
pub fn[T : @AndroidOs.IsMessage] Dialog::set_dismiss_message(
  self : Dialog,
  msg : T?,
) -> Unit {
  let held0 = match msg {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_message().as_jobject()
  }
  m_dialog__set_dismiss_message.invoke_void_obj(self.0, held0)
}

///|
let m_dialog__set_feature_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"setFeatureDrawable", b"(ILandroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Convenience for calling `android.view.Window#setFeatureDrawable(int, Drawable)`.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setFeatureDrawable(int,%20android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] Dialog::set_feature_drawable(
  self : Dialog,
  feature_id : Int32,
  drawable : T?,
) -> Unit {
  let held1 = match drawable {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  m_dialog__set_feature_drawable.invoke_void_i32_obj(self.0, feature_id, held1)
}

///|
let m_dialog__set_feature_drawable_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"setFeatureDrawableAlpha", b"(II)V", false,
)

///|
/// Convenience for calling `android.view.Window#setFeatureDrawableAlpha`.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setFeatureDrawableAlpha(int,%20int)>
pub fn Dialog::set_feature_drawable_alpha(
  self : Dialog,
  feature_id : Int32,
  alpha : Int32,
) -> Unit {
  m_dialog__set_feature_drawable_alpha.invoke_void_i32_i32(
    self.0,
    feature_id,
    alpha,
  )
}

///|
let m_dialog__set_feature_drawable_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"setFeatureDrawableResource", b"(II)V", false,
)

///|
/// Convenience for calling `android.view.Window#setFeatureDrawableResource`.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setFeatureDrawableResource(int,%20int)>
pub fn Dialog::set_feature_drawable_resource(
  self : Dialog,
  feature_id : Int32,
  res_id : Int32,
) -> Unit {
  m_dialog__set_feature_drawable_resource.invoke_void_i32_i32(
    self.0,
    feature_id,
    res_id,
  )
}

///|
let m_dialog__set_feature_drawable_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"setFeatureDrawableUri", b"(ILandroid/net/Uri;)V", false,
)

///|
/// Convenience for calling `android.view.Window#setFeatureDrawableUri`.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setFeatureDrawableUri(int,%20android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] Dialog::set_feature_drawable_uri(
  self : Dialog,
  feature_id : Int32,
  uri : T?,
) -> Unit {
  let held1 = match uri {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_uri().as_jobject()
  }
  m_dialog__set_feature_drawable_uri.invoke_void_i32_obj(
    self.0,
    feature_id,
    held1,
  )
}

///|
let m_dialog__set_on_cancel_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"setOnCancelListener", b"(Landroid/content/DialogInterface$OnCancelListener;)V",
  false,
)

///|
/// Set a listener to be invoked when the dialog is canceled.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setOnCancelListener(android.content.DialogInterface.OnCancelListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnCancelListener] Dialog::set_on_cancel_listener(
  self : Dialog,
  listener : T?,
) -> Unit {
  let held0 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_dialog_interface_on_cancel_listener().as_jobject()
  }
  m_dialog__set_on_cancel_listener.invoke_void_obj(self.0, held0)
}

///|
let m_dialog__set_on_dismiss_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"setOnDismissListener", b"(Landroid/content/DialogInterface$OnDismissListener;)V",
  false,
)

///|
/// Set a listener to be invoked when the dialog is dismissed.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setOnDismissListener(android.content.DialogInterface.OnDismissListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnDismissListener] Dialog::set_on_dismiss_listener(
  self : Dialog,
  listener : T?,
) -> Unit {
  let held0 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_dialog_interface_on_dismiss_listener().as_jobject()
  }
  m_dialog__set_on_dismiss_listener.invoke_void_obj(self.0, held0)
}

///|
let m_dialog__set_on_key_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"setOnKeyListener", b"(Landroid/content/DialogInterface$OnKeyListener;)V",
  false,
)

///|
/// Sets the callback that will be called if a key is dispatched to the dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setOnKeyListener(android.content.DialogInterface.OnKeyListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnKeyListener] Dialog::set_on_key_listener(
  self : Dialog,
  on_key_listener : T?,
) -> Unit {
  let held0 = match on_key_listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_dialog_interface_on_key_listener().as_jobject()
  }
  m_dialog__set_on_key_listener.invoke_void_obj(self.0, held0)
}

///|
let m_dialog__set_on_show_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"setOnShowListener", b"(Landroid/content/DialogInterface$OnShowListener;)V",
  false,
)

///|
/// Sets a listener to be invoked when the dialog is shown.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setOnShowListener(android.content.DialogInterface.OnShowListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnShowListener] Dialog::set_on_show_listener(
  self : Dialog,
  listener : T?,
) -> Unit {
  let held0 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_dialog_interface_on_show_listener().as_jobject()
  }
  m_dialog__set_on_show_listener.invoke_void_obj(self.0, held0)
}

///|
let m_dialog__set_owner_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"setOwnerActivity", b"(Landroid/app/Activity;)V", false,
)

///|
/// Sets the Activity that owns this dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setOwnerActivity(android.app.Activity)>
pub fn[T : IsActivity] Dialog::set_owner_activity(
  self : Dialog,
  activity : T,
) -> Unit {
  m_dialog__set_owner_activity.invoke_void_obj(
    self.0,
    activity.as_activity().as_jobject(),
  )
}

///|
let m_dialog__set_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"setTitle", b"(Ljava/lang/CharSequence;)V", false,
)

///|
/// Set the title text for this dialog's window.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Dialog::set_title(
  self : Dialog,
  title : T,
) -> Unit {
  m_dialog__set_title.invoke_void_obj(self.0, title.to_char_sequence())
}

///|
let m_dialog__set_title_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"setTitle", b"(I)V", false,
)

///|
/// Set the title text for this dialog's window.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setTitle(int)>
pub fn Dialog::set_title_int(self : Dialog, title_id : Int32) -> Unit {
  m_dialog__set_title_int.invoke_void_i32(self.0, title_id)
}

///|
let m_dialog__set_volume_control_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"setVolumeControlStream", b"(I)V", false,
)

///|
/// By default, this will use the owner Activity's suggested stream type.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setVolumeControlStream(int)>
pub fn Dialog::set_volume_control_stream(
  self : Dialog,
  stream_type : Int32,
) -> Unit {
  m_dialog__set_volume_control_stream.invoke_void_i32(self.0, stream_type)
}

///|
let m_dialog__show : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"show", b"()V", false,
)

///|
/// Start the dialog and display it on screen.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#show()>
pub fn Dialog::show(self : Dialog) -> Unit {
  m_dialog__show.invoke_void_0(self.0)
}

///|
let m_dialog__take_key_events : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"takeKeyEvents", b"(Z)V", false,
)

///|
/// Request that key events come to this dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#takeKeyEvents(boolean)>
pub fn Dialog::take_key_events(self : Dialog, get : Bool) -> Unit {
  m_dialog__take_key_events.invoke_void_bool(self.0, get)
}

///|
let m_dialog__unregister_for_context_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"unregisterForContextMenu", b"(Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#unregisterForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] Dialog::unregister_for_context_menu(
  self : Dialog,
  view : T,
) -> Unit {
  m_dialog__unregister_for_context_menu.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_dialog__volume_control_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"getVolumeControlStream", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getVolumeControlStream()>
pub fn Dialog::volume_control_stream(self : Dialog) -> Int32 {
  let value = m_dialog__volume_control_stream.invoke_i32_0(self.0)
  value
}

///|
let m_dialog__window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Dialog", b"getWindow", b"()Landroid/view/Window;", false,
)

///|
/// Retrieve the current Window for the activity.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getWindow()>
pub fn Dialog::window(self : Dialog) -> @AndroidView.Window? {
  let value = m_dialog__window.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.Window::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Dialog::cast(obj : T) -> Dialog? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Called when Keyboard Shortcuts are requested for the current window.
/// signature: (Ljava/util/List<Landroid/view/KeyboardShortcutGroup;>;Landroid/view/Menu;I)V
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#onProvideKeyboardShortcuts(java.util.List,%20android.view.Menu,%20int)>
pub fn[T0 : @JavaUtil.IsList, T1 : @AndroidView.IsMenu] Dialog::on_provide_keyboard_shortcuts(
  self : Dialog,
  data : T0,
  menu : T1?,
  device_id : Int32,
) -> Unit {
  self.as_window_callback().on_provide_keyboard_shortcuts(data, menu, device_id)
}

///|
/// Called when pointer capture is enabled or disabled for the current window.
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#onPointerCaptureChanged(boolean)>
pub fn Dialog::on_pointer_capture_changed(
  self : Dialog,
  has_capture : Bool,
) -> Unit {
  self.as_window_callback().on_pointer_capture_changed(has_capture)
}
