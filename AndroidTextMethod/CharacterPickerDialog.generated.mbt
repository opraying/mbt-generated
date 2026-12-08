///|
/// Docs: <https://developer.android.com/reference/android/text/method/CharacterPickerDialog>
/// java: android.text.method.CharacterPickerDialog
pub struct CharacterPickerDialog(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CharacterPickerDialog with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CharacterPickerDialog with fn from_jobject(
  obj,
) {
  CharacterPickerDialog(obj)
}

///|
pub impl @JniRuntime.JavaObject for CharacterPickerDialog with fn static_class_name() {
  Some(b"android/text/method/CharacterPickerDialog")
}

///|
pub impl Eq for CharacterPickerDialog with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CharacterPickerDialog with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CharacterPickerDialog with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CharacterPickerDialog with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CharacterPickerDialog with Eq::{equal, not_equal}

///|
pub extend CharacterPickerDialog with Hash::{hash_combine, hash}

///|
pub extend CharacterPickerDialog with Show::{output, to_string}

///|
pub impl @debug.Debug for CharacterPickerDialog with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CharacterPickerDialog",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CharacterPickerDialog with @debug.Debug::{to_repr}

///|
pub(open) trait IsCharacterPickerDialog {
  fn as_character_picker_dialog(Self) -> CharacterPickerDialog
}

///|
pub impl IsCharacterPickerDialog for CharacterPickerDialog with fn as_character_picker_dialog(
  self,
) {
  self
}

///|
pub extend CharacterPickerDialog with IsCharacterPickerDialog::{
  as_character_picker_dialog,
}

///|
pub impl @AndroidApp.IsDialog for CharacterPickerDialog with fn as_dialog(self) {
  @AndroidApp.Dialog::from_jobject(self.0)
}

///|
pub extend CharacterPickerDialog with @AndroidApp.IsDialog::{as_dialog}

///|
pub impl @AndroidContent.IsDialogInterface for CharacterPickerDialog with fn as_dialog_interface(
  self,
) {
  @AndroidContent.DialogInterface::from_jobject(self.0)
}

///|
pub extend CharacterPickerDialog with @AndroidContent.IsDialogInterface::{
  as_dialog_interface,
}

///|
pub impl @AndroidView.IsKeyEvent_Callback for CharacterPickerDialog with fn as_key_event_callback(
  self,
) {
  @AndroidView.KeyEvent_Callback::from_jobject(self.0)
}

///|
pub extend CharacterPickerDialog with @AndroidView.IsKeyEvent_Callback::{
  as_key_event_callback,
}

///|
pub impl @AndroidView.IsView_OnClickListener for CharacterPickerDialog with fn as_view_on_click_listener(
  self,
) {
  @AndroidView.View_OnClickListener::from_jobject(self.0)
}

///|
pub extend CharacterPickerDialog with @AndroidView.IsView_OnClickListener::{
  as_view_on_click_listener,
}

///|
pub impl @AndroidView.IsView_OnCreateContextMenuListener for CharacterPickerDialog with fn as_view_on_create_context_menu_listener(
  self,
) {
  @AndroidView.View_OnCreateContextMenuListener::from_jobject(self.0)
}

///|
pub extend CharacterPickerDialog with @AndroidView.IsView_OnCreateContextMenuListener::{
  as_view_on_create_context_menu_listener,
}

///|
pub impl @AndroidView.IsWindow_Callback for CharacterPickerDialog with fn as_window_callback(
  self,
) {
  @AndroidView.Window_Callback::from_jobject(self.0)
}

///|
pub extend CharacterPickerDialog with @AndroidView.IsWindow_Callback::{
  as_window_callback,
}

///|
pub impl @AndroidWidget.IsAdapterView_OnItemClickListener for CharacterPickerDialog with fn as_adapter_view_on_item_click_listener(
  self,
) {
  @AndroidWidget.AdapterView_OnItemClickListener::from_jobject(self.0)
}

///|
pub extend CharacterPickerDialog with @AndroidWidget.IsAdapterView_OnItemClickListener::{
  as_adapter_view_on_item_click_listener,
}

///|
pub impl @JavaLang.IsObject for CharacterPickerDialog with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CharacterPickerDialog with @JavaLang.IsObject::{as_object}

///|
let m_character_picker_dialog__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/CharacterPickerDialog", b"<init>", b"(Landroid/content/Context;Landroid/view/View;Landroid/text/Editable;Ljava/lang/String;Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/CharacterPickerDialog#CharacterPickerDialog(android.content.Context,%20android.view.View,%20android.text.Editable,%20java.lang.String,%20boolean)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidView.IsView,
  T2 : @AndroidText.IsEditable,
] CharacterPickerDialog::new(
  context : T0,
  view : T1,
  text : T2,
  options : String,
  insert : Bool,
) -> CharacterPickerDialog {
  let args = m_character_picker_dialog__new.borrow_args(5)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = view.as_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = text.as_editable().as_jobject()
  args.set_obj(2, held2)
  args.set_string(3, options)
  args.set_bool(4, insert)
  let made = m_character_picker_dialog__new.invoke_new(args)
  args.drop_locals()
  m_character_picker_dialog__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => CharacterPickerDialog::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CharacterPickerDialog::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_character_picker_dialog__on_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/CharacterPickerDialog", b"onClick", b"(Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/CharacterPickerDialog#onClick(android.view.View)>
pub fn[T : @AndroidView.IsView] CharacterPickerDialog::on_click(
  self : CharacterPickerDialog,
  v : T,
) -> Unit {
  m_character_picker_dialog__on_click.invoke_void_obj(
    self.0,
    v.as_view().as_jobject(),
  )
}

///|
let m_character_picker_dialog__on_create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/CharacterPickerDialog", b"onCreate", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/CharacterPickerDialog#onCreate(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] CharacterPickerDialog::on_create(
  self : CharacterPickerDialog,
  saved_instance_state : T,
) -> Unit {
  m_character_picker_dialog__on_create.invoke_void_obj(
    self.0,
    saved_instance_state.as_bundle().as_jobject(),
  )
}

///|
let m_character_picker_dialog__on_item_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/CharacterPickerDialog", b"onItemClick", b"(Landroid/widget/AdapterView;Landroid/view/View;IJ)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/CharacterPickerDialog#onItemClick(android.widget.AdapterView,%20android.view.View,%20int,%20long)>
pub fn[T0 : @AndroidWidget.IsAdapterView, T1 : @AndroidView.IsView] CharacterPickerDialog::on_item_click(
  self : CharacterPickerDialog,
  parent : T0,
  view : T1,
  position : Int32,
  id : Int64,
) -> Unit {
  let args = m_character_picker_dialog__on_item_click.borrow_args(4)
  let held0 = parent.as_adapter_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = view.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, position)
  args.set_i64(3, id)
  m_character_picker_dialog__on_item_click.invoke_void(self.0, args)
  m_character_picker_dialog__on_item_click.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] CharacterPickerDialog::cast(
  obj : T,
) -> CharacterPickerDialog? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Retrieve the Context this Dialog is running in.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getContext()>
pub fn CharacterPickerDialog::context(
  self : CharacterPickerDialog,
) -> @AndroidContent.Context {
  self.as_dialog().context()
}

///|
/// Retrieve the `ActionBar` attached to this dialog, if present.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getActionBar()>
pub fn CharacterPickerDialog::action_bar(
  self : CharacterPickerDialog,
) -> @AndroidApp.ActionBar? {
  self.as_dialog().action_bar()
}

///|
/// Sets the Activity that owns this dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setOwnerActivity(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] CharacterPickerDialog::set_owner_activity(
  self : CharacterPickerDialog,
  activity : T,
) -> Unit {
  self.as_dialog().set_owner_activity(activity)
}

///|
/// Returns the Activity that owns this Dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getOwnerActivity()>
pub fn CharacterPickerDialog::owner_activity(
  self : CharacterPickerDialog,
) -> @AndroidApp.Activity? {
  self.as_dialog().owner_activity()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#isShowing()>
pub fn CharacterPickerDialog::is_showing(self : CharacterPickerDialog) -> Bool {
  self.as_dialog().is_showing()
}

///|
/// Forces immediate creation of the dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#create()>
pub fn CharacterPickerDialog::create(self : CharacterPickerDialog) -> Unit {
  self.as_dialog().create()
}

///|
/// Start the dialog and display it on screen.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#show()>
pub fn CharacterPickerDialog::show(self : CharacterPickerDialog) -> Unit {
  self.as_dialog().show()
}

///|
/// Hide the dialog, but do not dismiss it.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#hide()>
pub fn CharacterPickerDialog::hide(self : CharacterPickerDialog) -> Unit {
  self.as_dialog().hide()
}

///|
/// Dismiss this dialog, removing it from the screen.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dismiss()>
pub fn CharacterPickerDialog::dismiss(self : CharacterPickerDialog) -> Unit {
  self.as_dialog().dismiss()
}

///|
/// Called when the dialog is starting.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onStart()>
pub fn CharacterPickerDialog::on_start(self : CharacterPickerDialog) -> Unit {
  self.as_dialog().on_start()
}

///|
/// Called to tell you that you're stopping.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onStop()>
pub fn CharacterPickerDialog::on_stop(self : CharacterPickerDialog) -> Unit {
  self.as_dialog().on_stop()
}

///|
/// Saves the state of the dialog into a bundle.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onSaveInstanceState()>
pub fn CharacterPickerDialog::on_save_instance_state(
  self : CharacterPickerDialog,
) -> @AndroidOs.Bundle {
  self.as_dialog().on_save_instance_state()
}

///|
/// Restore the state of the dialog from a previously saved bundle.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onRestoreInstanceState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] CharacterPickerDialog::on_restore_instance_state(
  self : CharacterPickerDialog,
  saved_instance_state : T,
) -> Unit {
  self.as_dialog().on_restore_instance_state(saved_instance_state)
}

///|
/// Retrieve the current Window for the activity.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getWindow()>
pub fn CharacterPickerDialog::window(
  self : CharacterPickerDialog,
) -> @AndroidView.Window? {
  self.as_dialog().window()
}

///|
/// Call `android.view.Window#getCurrentFocus` on the Window if this Activity to return the currently focused view.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getCurrentFocus()>
pub fn CharacterPickerDialog::current_focus(
  self : CharacterPickerDialog,
) -> @AndroidView.View? {
  self.as_dialog().current_focus()
}

///|
/// Finds the first descendant view with the given ID or `null` if the ID is invalid (< 0), there is no matching view in the hierarchy, or the dialog has not yet been fully created (for
/// signature: <T:Landroid/view/View;>(I)TT;
/// Docs: <https://developer.android.com/reference/android/app/Dialog#findViewById(int)>
pub fn CharacterPickerDialog::find_view_by_id(
  self : CharacterPickerDialog,
  id : Int32,
) -> @AndroidView.View? {
  self.as_dialog().find_view_by_id(id)
}

///|
/// Finds the first descendant view with the given ID or throws an IllegalArgumentException if the ID is invalid (< 0), there is no matching view in the hierarchy, or the dialog has not yet
/// signature: <T:Landroid/view/View;>(I)TT;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#requireViewById(int)>
pub fn CharacterPickerDialog::require_view_by_id(
  self : CharacterPickerDialog,
  id : Int32,
) -> @AndroidView.View raise @JniRuntime.JniError {
  self.as_dialog().require_view_by_id(id)
}

///|
/// Set the screen content from a layout resource.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setContentView(int)>
pub fn CharacterPickerDialog::set_content_view_int(
  self : CharacterPickerDialog,
  layout_res_id : Int32,
) -> Unit {
  self.as_dialog().set_content_view_int(layout_res_id)
}

///|
/// Set the screen content to an explicit view.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setContentView(android.view.View)>
pub fn[T : @AndroidView.IsView] CharacterPickerDialog::set_content_view(
  self : CharacterPickerDialog,
  view : T,
) -> Unit {
  self.as_dialog().set_content_view(view)
}

///|
/// Set the screen content to an explicit view.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setContentView(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] CharacterPickerDialog::set_content_view_layout_params(
  self : CharacterPickerDialog,
  view : T0,
  params : T1?,
) -> Unit {
  self.as_dialog().set_content_view_layout_params(view, params)
}

///|
/// Add an additional content view to the screen.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#addContentView(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] CharacterPickerDialog::add_content_view(
  self : CharacterPickerDialog,
  view : T0,
  params : T1?,
) -> Unit {
  self.as_dialog().add_content_view(view, params)
}

///|
/// Set the title text for this dialog's window.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] CharacterPickerDialog::set_title(
  self : CharacterPickerDialog,
  title : T,
) -> Unit {
  self.as_dialog().set_title(title)
}

///|
/// Set the title text for this dialog's window.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setTitle(int)>
pub fn CharacterPickerDialog::set_title_int(
  self : CharacterPickerDialog,
  title_id : Int32,
) -> Unit {
  self.as_dialog().set_title_int(title_id)
}

///|
/// A key was pressed down.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onKeyDown(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] CharacterPickerDialog::on_key_down(
  self : CharacterPickerDialog,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_dialog().on_key_down(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyLongPress(int, KeyEvent)` KeyEvent.Callback.onKeyLongPress()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onKeyLongPress(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] CharacterPickerDialog::on_key_long_press(
  self : CharacterPickerDialog,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_dialog().on_key_long_press(key_code, event)
}

///|
/// A key was released.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onKeyUp(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] CharacterPickerDialog::on_key_up(
  self : CharacterPickerDialog,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_dialog().on_key_up(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyMultiple(int, int, KeyEvent)` KeyEvent.Callback.onKeyMultiple()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onKeyMultiple(int,%20int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] CharacterPickerDialog::on_key_multiple(
  self : CharacterPickerDialog,
  key_code : Int32,
  repeat_count : Int32,
  event : T,
) -> Bool {
  self.as_dialog().on_key_multiple(key_code, repeat_count, event)
}

///|
/// Called when the dialog has detected the user's press of the back key.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onBackPressed()>
pub fn CharacterPickerDialog::on_back_pressed(
  self : CharacterPickerDialog,
) -> Unit {
  self.as_dialog().on_back_pressed()
}

///|
/// Called when a key shortcut event is not handled by any of the views in the Dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onKeyShortcut(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] CharacterPickerDialog::on_key_shortcut(
  self : CharacterPickerDialog,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_dialog().on_key_shortcut(key_code, event)
}

///|
/// Called when a touch screen event was not handled by any of the views under it.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] CharacterPickerDialog::on_touch_event(
  self : CharacterPickerDialog,
  event : T,
) -> Bool {
  self.as_dialog().on_touch_event(event)
}

///|
/// Called when the trackball was moved and not handled by any of the views inside of the activity.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] CharacterPickerDialog::on_trackball_event(
  self : CharacterPickerDialog,
  event : T,
) -> Bool {
  self.as_dialog().on_trackball_event(event)
}

///|
/// Called when a generic motion event was not handled by any of the views inside of the dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] CharacterPickerDialog::on_generic_motion_event(
  self : CharacterPickerDialog,
  event : T,
) -> Bool {
  self.as_dialog().on_generic_motion_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onWindowAttributesChanged(android.view.WindowManager.LayoutParams)>
pub fn[T : @AndroidView.IsWindowManager_LayoutParams] CharacterPickerDialog::on_window_attributes_changed(
  self : CharacterPickerDialog,
  params : T,
) -> Unit {
  self.as_dialog().on_window_attributes_changed(params)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onContentChanged()>
pub fn CharacterPickerDialog::on_content_changed(
  self : CharacterPickerDialog,
) -> Unit {
  self.as_dialog().on_content_changed()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onWindowFocusChanged(boolean)>
pub fn CharacterPickerDialog::on_window_focus_changed(
  self : CharacterPickerDialog,
  has_focus : Bool,
) -> Unit {
  self.as_dialog().on_window_focus_changed(has_focus)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onAttachedToWindow()>
pub fn CharacterPickerDialog::on_attached_to_window(
  self : CharacterPickerDialog,
) -> Unit {
  self.as_dialog().on_attached_to_window()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onDetachedFromWindow()>
pub fn CharacterPickerDialog::on_detached_from_window(
  self : CharacterPickerDialog,
) -> Unit {
  self.as_dialog().on_detached_from_window()
}

///|
/// Called to process key events.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchKeyEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] CharacterPickerDialog::dispatch_key_event(
  self : CharacterPickerDialog,
  event : T,
) -> Bool {
  self.as_dialog().dispatch_key_event(event)
}

///|
/// Called to process a key shortcut event.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchKeyShortcutEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] CharacterPickerDialog::dispatch_key_shortcut_event(
  self : CharacterPickerDialog,
  event : T,
) -> Bool {
  self.as_dialog().dispatch_key_shortcut_event(event)
}

///|
/// Called to process touch screen events.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] CharacterPickerDialog::dispatch_touch_event(
  self : CharacterPickerDialog,
  ev : T,
) -> Bool {
  self.as_dialog().dispatch_touch_event(ev)
}

///|
/// Called to process trackball events.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] CharacterPickerDialog::dispatch_trackball_event(
  self : CharacterPickerDialog,
  ev : T,
) -> Bool {
  self.as_dialog().dispatch_trackball_event(ev)
}

///|
/// Called to process generic motion events.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] CharacterPickerDialog::dispatch_generic_motion_event(
  self : CharacterPickerDialog,
  ev : T,
) -> Bool {
  self.as_dialog().dispatch_generic_motion_event(ev)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchPopulateAccessibilityEvent(android.view.accessibility.AccessibilityEvent)>
pub fn[T : @AndroidViewAccessibility.IsAccessibilityEvent] CharacterPickerDialog::dispatch_populate_accessibility_event(
  self : CharacterPickerDialog,
  event : T,
) -> Bool {
  self.as_dialog().dispatch_populate_accessibility_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onCreatePanelView(int)>
pub fn CharacterPickerDialog::on_create_panel_view(
  self : CharacterPickerDialog,
  feature_id : Int32,
) -> @AndroidView.View? {
  self.as_dialog().on_create_panel_view(feature_id)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onCreatePanelMenu(int,%20android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] CharacterPickerDialog::on_create_panel_menu(
  self : CharacterPickerDialog,
  feature_id : Int32,
  menu : T,
) -> Bool {
  self.as_dialog().on_create_panel_menu(feature_id, menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onPreparePanel(int,%20android.view.View,%20android.view.Menu)>
pub fn[T1 : @AndroidView.IsView, T2 : @AndroidView.IsMenu] CharacterPickerDialog::on_prepare_panel(
  self : CharacterPickerDialog,
  feature_id : Int32,
  view : T1?,
  menu : T2,
) -> Bool {
  self.as_dialog().on_prepare_panel(feature_id, view, menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onMenuOpened(int,%20android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] CharacterPickerDialog::on_menu_opened(
  self : CharacterPickerDialog,
  feature_id : Int32,
  menu : T,
) -> Bool {
  self.as_dialog().on_menu_opened(feature_id, menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onMenuItemSelected(int,%20android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] CharacterPickerDialog::on_menu_item_selected(
  self : CharacterPickerDialog,
  feature_id : Int32,
  item : T,
) -> Bool {
  self.as_dialog().on_menu_item_selected(feature_id, item)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onPanelClosed(int,%20android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] CharacterPickerDialog::on_panel_closed(
  self : CharacterPickerDialog,
  feature_id : Int32,
  menu : T,
) -> Unit {
  self.as_dialog().on_panel_closed(feature_id, menu)
}

///|
/// It is usually safe to proxy this call to the owner activity's `Activity#onCreateOptionsMenu(Menu)` if the client desires the same menu for this Dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onCreateOptionsMenu(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] CharacterPickerDialog::on_create_options_menu(
  self : CharacterPickerDialog,
  menu : T,
) -> Bool {
  self.as_dialog().on_create_options_menu(menu)
}

///|
/// It is usually safe to proxy this call to the owner activity's `Activity#onPrepareOptionsMenu(Menu)` if the client desires the same menu for this Dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onPrepareOptionsMenu(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] CharacterPickerDialog::on_prepare_options_menu(
  self : CharacterPickerDialog,
  menu : T,
) -> Bool {
  self.as_dialog().on_prepare_options_menu(menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onOptionsItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] CharacterPickerDialog::on_options_item_selected(
  self : CharacterPickerDialog,
  item : T,
) -> Bool {
  self.as_dialog().on_options_item_selected(item)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onOptionsMenuClosed(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] CharacterPickerDialog::on_options_menu_closed(
  self : CharacterPickerDialog,
  menu : T,
) -> Unit {
  self.as_dialog().on_options_menu_closed(menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#openOptionsMenu()>
pub fn CharacterPickerDialog::open_options_menu(
  self : CharacterPickerDialog,
) -> Unit {
  self.as_dialog().open_options_menu()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#closeOptionsMenu()>
pub fn CharacterPickerDialog::close_options_menu(
  self : CharacterPickerDialog,
) -> Unit {
  self.as_dialog().close_options_menu()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#invalidateOptionsMenu()>
pub fn CharacterPickerDialog::invalidate_options_menu(
  self : CharacterPickerDialog,
) -> Unit {
  self.as_dialog().invalidate_options_menu()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onCreateContextMenu(android.view.ContextMenu,%20android.view.View,%20android.view.ContextMenu.ContextMenuInfo)>
pub fn[
  T0 : @AndroidView.IsContextMenu,
  T1 : @AndroidView.IsView,
  T2 : @AndroidView.IsContextMenu_ContextMenuInfo,
] CharacterPickerDialog::on_create_context_menu(
  self : CharacterPickerDialog,
  menu : T0,
  v : T1,
  menu_info : T2,
) -> Unit {
  self.as_dialog().on_create_context_menu(menu, v, menu_info)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#registerForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] CharacterPickerDialog::register_for_context_menu(
  self : CharacterPickerDialog,
  view : T,
) -> Unit {
  self.as_dialog().register_for_context_menu(view)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#unregisterForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] CharacterPickerDialog::unregister_for_context_menu(
  self : CharacterPickerDialog,
  view : T,
) -> Unit {
  self.as_dialog().unregister_for_context_menu(view)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#openContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] CharacterPickerDialog::open_context_menu(
  self : CharacterPickerDialog,
  view : T,
) -> Unit {
  self.as_dialog().open_context_menu(view)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onContextItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] CharacterPickerDialog::on_context_item_selected(
  self : CharacterPickerDialog,
  item : T,
) -> Bool {
  self.as_dialog().on_context_item_selected(item)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onContextMenuClosed(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] CharacterPickerDialog::on_context_menu_closed(
  self : CharacterPickerDialog,
  menu : T,
) -> Unit {
  self.as_dialog().on_context_menu_closed(menu)
}

///|
/// This hook is called when the user signals the desire to start a search.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onSearchRequested(android.view.SearchEvent)>
pub fn[T : @AndroidView.IsSearchEvent] CharacterPickerDialog::on_search_requested_search_event(
  self : CharacterPickerDialog,
  search_event : T,
) -> Bool {
  self.as_dialog().on_search_requested_search_event(search_event)
}

///|
/// This hook is called when the user signals the desire to start a search.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onSearchRequested()>
pub fn CharacterPickerDialog::on_search_requested(
  self : CharacterPickerDialog,
) -> Bool {
  self.as_dialog().on_search_requested()
}

///|
/// During the onSearchRequested() callbacks, this function will return the `SearchEvent` that triggered the callback, if it exists.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getSearchEvent()>
pub fn CharacterPickerDialog::search_event(
  self : CharacterPickerDialog,
) -> @AndroidView.SearchEvent? {
  self.as_dialog().search_event()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onWindowStartingActionMode(android.view.ActionMode.Callback)>
pub fn[T : @AndroidView.IsActionMode_Callback] CharacterPickerDialog::on_window_starting_action_mode(
  self : CharacterPickerDialog,
  callback : T,
) -> @AndroidView.ActionMode? {
  self.as_dialog().on_window_starting_action_mode(callback)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onWindowStartingActionMode(android.view.ActionMode.Callback,%20int)>
pub fn[T : @AndroidView.IsActionMode_Callback] CharacterPickerDialog::on_window_starting_action_mode_int(
  self : CharacterPickerDialog,
  callback : T,
  type_ : Int32,
) -> @AndroidView.ActionMode? {
  self.as_dialog().on_window_starting_action_mode_int(callback, type_)
}

///|
/// Note that if you override this method you should always call through to the superclass implementation by calling super.onActionModeStarted(mode).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onActionModeStarted(android.view.ActionMode)>
pub fn[T : @AndroidView.IsActionMode] CharacterPickerDialog::on_action_mode_started(
  self : CharacterPickerDialog,
  mode : T,
) -> Unit {
  self.as_dialog().on_action_mode_started(mode)
}

///|
/// Note that if you override this method you should always call through to the superclass implementation by calling super.onActionModeFinished(mode).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onActionModeFinished(android.view.ActionMode)>
pub fn[T : @AndroidView.IsActionMode] CharacterPickerDialog::on_action_mode_finished(
  self : CharacterPickerDialog,
  mode : T,
) -> Unit {
  self.as_dialog().on_action_mode_finished(mode)
}

///|
/// Request that key events come to this dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#takeKeyEvents(boolean)>
pub fn CharacterPickerDialog::take_key_events(
  self : CharacterPickerDialog,
  get : Bool,
) -> Unit {
  self.as_dialog().take_key_events(get)
}

///|
/// Enable extended window features.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#requestWindowFeature(int)>
pub fn CharacterPickerDialog::request_window_feature(
  self : CharacterPickerDialog,
  feature_id : Int32,
) -> Bool {
  self.as_dialog().request_window_feature(feature_id)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawableResource`.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setFeatureDrawableResource(int,%20int)>
pub fn CharacterPickerDialog::set_feature_drawable_resource(
  self : CharacterPickerDialog,
  feature_id : Int32,
  res_id : Int32,
) -> Unit {
  self.as_dialog().set_feature_drawable_resource(feature_id, res_id)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawableUri`.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setFeatureDrawableUri(int,%20android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] CharacterPickerDialog::set_feature_drawable_uri(
  self : CharacterPickerDialog,
  feature_id : Int32,
  uri : T?,
) -> Unit {
  self.as_dialog().set_feature_drawable_uri(feature_id, uri)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawable(int, Drawable)`.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setFeatureDrawable(int,%20android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] CharacterPickerDialog::set_feature_drawable(
  self : CharacterPickerDialog,
  feature_id : Int32,
  drawable : T?,
) -> Unit {
  self.as_dialog().set_feature_drawable(feature_id, drawable)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawableAlpha`.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setFeatureDrawableAlpha(int,%20int)>
pub fn CharacterPickerDialog::set_feature_drawable_alpha(
  self : CharacterPickerDialog,
  feature_id : Int32,
  alpha : Int32,
) -> Unit {
  self.as_dialog().set_feature_drawable_alpha(feature_id, alpha)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getLayoutInflater()>
pub fn CharacterPickerDialog::layout_inflater(
  self : CharacterPickerDialog,
) -> @AndroidView.LayoutInflater {
  self.as_dialog().layout_inflater()
}

///|
/// Sets whether this dialog is cancelable with the `KeyEvent#KEYCODE_BACK BACK` key.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setCancelable(boolean)>
pub fn CharacterPickerDialog::set_cancelable(
  self : CharacterPickerDialog,
  flag : Bool,
) -> Unit {
  self.as_dialog().set_cancelable(flag)
}

///|
/// Sets whether this dialog is canceled when touched outside the window's bounds.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setCanceledOnTouchOutside(boolean)>
pub fn CharacterPickerDialog::set_canceled_on_touch_outside(
  self : CharacterPickerDialog,
  cancel : Bool,
) -> Unit {
  self.as_dialog().set_canceled_on_touch_outside(cancel)
}

///|
/// Cancel the dialog. This is essentially the same as calling `#dismiss()`, but it will also call your `DialogInterface.OnCancelListener` (if registered).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#cancel()>
pub fn CharacterPickerDialog::cancel(self : CharacterPickerDialog) -> Unit {
  self.as_dialog().cancel()
}

///|
/// Set a listener to be invoked when the dialog is canceled.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setOnCancelListener(android.content.DialogInterface.OnCancelListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnCancelListener] CharacterPickerDialog::set_on_cancel_listener(
  self : CharacterPickerDialog,
  listener : T?,
) -> Unit {
  self.as_dialog().set_on_cancel_listener(listener)
}

///|
/// Set a message to be sent when the dialog is canceled.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setCancelMessage(android.os.Message)>
pub fn[T : @AndroidOs.IsMessage] CharacterPickerDialog::set_cancel_message(
  self : CharacterPickerDialog,
  msg : T?,
) -> Unit {
  self.as_dialog().set_cancel_message(msg)
}

///|
/// Set a listener to be invoked when the dialog is dismissed.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setOnDismissListener(android.content.DialogInterface.OnDismissListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnDismissListener] CharacterPickerDialog::set_on_dismiss_listener(
  self : CharacterPickerDialog,
  listener : T?,
) -> Unit {
  self.as_dialog().set_on_dismiss_listener(listener)
}

///|
/// Sets a listener to be invoked when the dialog is shown.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setOnShowListener(android.content.DialogInterface.OnShowListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnShowListener] CharacterPickerDialog::set_on_show_listener(
  self : CharacterPickerDialog,
  listener : T?,
) -> Unit {
  self.as_dialog().set_on_show_listener(listener)
}

///|
/// Set a message to be sent when the dialog is dismissed.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setDismissMessage(android.os.Message)>
pub fn[T : @AndroidOs.IsMessage] CharacterPickerDialog::set_dismiss_message(
  self : CharacterPickerDialog,
  msg : T?,
) -> Unit {
  self.as_dialog().set_dismiss_message(msg)
}

///|
/// By default, this will use the owner Activity's suggested stream type.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setVolumeControlStream(int)>
pub fn CharacterPickerDialog::set_volume_control_stream(
  self : CharacterPickerDialog,
  stream_type : Int32,
) -> Unit {
  self.as_dialog().set_volume_control_stream(stream_type)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getVolumeControlStream()>
pub fn CharacterPickerDialog::volume_control_stream(
  self : CharacterPickerDialog,
) -> Int32 {
  self.as_dialog().volume_control_stream()
}

///|
/// Sets the callback that will be called if a key is dispatched to the dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setOnKeyListener(android.content.DialogInterface.OnKeyListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnKeyListener] CharacterPickerDialog::set_on_key_listener(
  self : CharacterPickerDialog,
  on_key_listener : T?,
) -> Unit {
  self.as_dialog().set_on_key_listener(on_key_listener)
}

///|
/// Returns the `OnBackInvokedDispatcher` instance associated with the window that this dialog is attached to.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getOnBackInvokedDispatcher()>
pub fn CharacterPickerDialog::on_back_invoked_dispatcher(
  self : CharacterPickerDialog,
) -> @AndroidWindow.OnBackInvokedDispatcher raise @JniRuntime.JniError {
  self.as_dialog().on_back_invoked_dispatcher()
}

///|
/// Called when Keyboard Shortcuts are requested for the current window.
/// signature: (Ljava/util/List<Landroid/view/KeyboardShortcutGroup;>;Landroid/view/Menu;I)V
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#onProvideKeyboardShortcuts(java.util.List,%20android.view.Menu,%20int)>
pub fn[T0 : @JavaUtil.IsList, T1 : @AndroidView.IsMenu] CharacterPickerDialog::on_provide_keyboard_shortcuts(
  self : CharacterPickerDialog,
  data : T0,
  menu : T1?,
  device_id : Int32,
) -> Unit {
  self.as_window_callback().on_provide_keyboard_shortcuts(data, menu, device_id)
}

///|
/// Called when pointer capture is enabled or disabled for the current window.
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#onPointerCaptureChanged(boolean)>
pub fn CharacterPickerDialog::on_pointer_capture_changed(
  self : CharacterPickerDialog,
  has_capture : Bool,
) -> Unit {
  self.as_window_callback().on_pointer_capture_changed(has_capture)
}
