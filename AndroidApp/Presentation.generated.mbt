///|
/// Base class for presentations.
/// Docs: <https://developer.android.com/reference/android/app/Presentation>
/// java: android.app.Presentation
pub struct Presentation(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Presentation with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Presentation with fn from_jobject(obj) {
  Presentation(obj)
}

///|
pub impl @JniRuntime.JavaObject for Presentation with fn static_class_name() {
  Some(b"android/app/Presentation")
}

///|
pub impl Eq for Presentation with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Presentation with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Presentation with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Presentation with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Presentation with Eq::{equal, not_equal}

///|
pub extend Presentation with Hash::{hash_combine, hash}

///|
pub extend Presentation with Show::{output, to_string}

///|
pub impl @debug.Debug for Presentation with fn to_repr(self) {
  @debug.Repr::opaque_("Presentation", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Presentation with @debug.Debug::{to_repr}

///|
pub(open) trait IsPresentation {
  fn as_presentation(Self) -> Presentation
}

///|
pub impl IsPresentation for Presentation with fn as_presentation(self) {
  self
}

///|
pub extend Presentation with IsPresentation::{as_presentation}

///|
pub impl IsDialog for Presentation with fn as_dialog(self) {
  Dialog::from_jobject(self.0)
}

///|
pub extend Presentation with IsDialog::{as_dialog}

///|
pub impl @AndroidContent.IsDialogInterface for Presentation with fn as_dialog_interface(
  self,
) {
  @AndroidContent.DialogInterface::from_jobject(self.0)
}

///|
pub extend Presentation with @AndroidContent.IsDialogInterface::{
  as_dialog_interface,
}

///|
pub impl @AndroidView.IsKeyEvent_Callback for Presentation with fn as_key_event_callback(
  self,
) {
  @AndroidView.KeyEvent_Callback::from_jobject(self.0)
}

///|
pub extend Presentation with @AndroidView.IsKeyEvent_Callback::{
  as_key_event_callback,
}

///|
pub impl @AndroidView.IsView_OnCreateContextMenuListener for Presentation with fn as_view_on_create_context_menu_listener(
  self,
) {
  @AndroidView.View_OnCreateContextMenuListener::from_jobject(self.0)
}

///|
pub extend Presentation with @AndroidView.IsView_OnCreateContextMenuListener::{
  as_view_on_create_context_menu_listener,
}

///|
pub impl @AndroidView.IsWindow_Callback for Presentation with fn as_window_callback(
  self,
) {
  @AndroidView.Window_Callback::from_jobject(self.0)
}

///|
pub extend Presentation with @AndroidView.IsWindow_Callback::{
  as_window_callback,
}

///|
pub impl @JavaLang.IsObject for Presentation with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Presentation with @JavaLang.IsObject::{as_object}

///|
let m_presentation__display : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Presentation", b"getDisplay", b"()Landroid/view/Display;", false,
)

///|
/// Gets the `Display` that this presentation appears on.
/// Docs: <https://developer.android.com/reference/android/app/Presentation#getDisplay()>
pub fn Presentation::display(self : Presentation) -> @AndroidView.Display? {
  let value = m_presentation__display.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.Display::from_jobject(obj))
  }
}

///|
let m_presentation__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Presentation", b"<init>", b"(Landroid/content/Context;Landroid/view/Display;)V",
  false,
)

///|
/// Creates a new presentation that is attached to the specified display using the default theme.
/// Docs: <https://developer.android.com/reference/android/app/Presentation#Presentation(android.content.Context,%20android.view.Display)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidView.IsDisplay] Presentation::new(
  outer_context : T0,
  display : T1,
) -> Presentation {
  let args = m_presentation__new.borrow_args(2)
  let held0 = outer_context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = display.as_display().as_jobject()
  args.set_obj(1, held1)
  let made = m_presentation__new.invoke_new(args)
  m_presentation__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Presentation::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Presentation::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_presentation__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Presentation", b"<init>", b"(Landroid/content/Context;Landroid/view/Display;I)V",
  false,
)

///|
/// Creates a new presentation that is attached to the specified display using the optionally specified theme.
/// Docs: <https://developer.android.com/reference/android/app/Presentation#Presentation(android.content.Context,%20android.view.Display,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidView.IsDisplay] Presentation::new_int(
  outer_context : T0,
  display : T1,
  theme : Int32,
) -> Presentation {
  let args = m_presentation__new_int.borrow_args(3)
  let held0 = outer_context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = display.as_display().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, theme)
  let made = m_presentation__new_int.invoke_new(args)
  m_presentation__new_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Presentation::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Presentation::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_presentation__on_display_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Presentation", b"onDisplayChanged", b"()V", false,
)

///|
/// Called by the system when the properties of the `Display` to which the presentation is attached have changed.
/// Docs: <https://developer.android.com/reference/android/app/Presentation#onDisplayChanged()>
pub fn Presentation::on_display_changed(self : Presentation) -> Unit {
  m_presentation__on_display_changed.invoke_void_0(self.0)
}

///|
let m_presentation__on_display_removed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Presentation", b"onDisplayRemoved", b"()V", false,
)

///|
/// Called by the system when the `Display` to which the presentation is attached has been removed.
/// Docs: <https://developer.android.com/reference/android/app/Presentation#onDisplayRemoved()>
pub fn Presentation::on_display_removed(self : Presentation) -> Unit {
  m_presentation__on_display_removed.invoke_void_0(self.0)
}

///|
let m_presentation__on_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Presentation", b"onStart", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Presentation#onStart()>
pub fn Presentation::on_start(self : Presentation) -> Unit {
  m_presentation__on_start.invoke_void_0(self.0)
}

///|
let m_presentation__on_stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Presentation", b"onStop", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Presentation#onStop()>
pub fn Presentation::on_stop(self : Presentation) -> Unit {
  m_presentation__on_stop.invoke_void_0(self.0)
}

///|
let m_presentation__resources : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Presentation", b"getResources", b"()Landroid/content/res/Resources;",
  false,
)

///|
/// Gets the `Resources` that should be used to inflate the layout of this presentation.
/// Docs: <https://developer.android.com/reference/android/app/Presentation#getResources()>
pub fn Presentation::resources(
  self : Presentation,
) -> @AndroidContentRes.Resources? {
  let value = m_presentation__resources.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.Resources::from_jobject(obj))
  }
}

///|
let m_presentation__show : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Presentation", b"show", b"()V", false,
)

///|
/// Inherited from `Dialog#show`.
/// Docs: <https://developer.android.com/reference/android/app/Presentation#show()>
pub fn Presentation::show(self : Presentation) -> Unit {
  m_presentation__show.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] Presentation::cast(obj : T) -> Presentation? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Retrieve the Context this Dialog is running in.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getContext()>
pub fn Presentation::context(self : Presentation) -> @AndroidContent.Context {
  self.as_dialog().context()
}

///|
/// Retrieve the `ActionBar` attached to this dialog, if present.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getActionBar()>
pub fn Presentation::action_bar(self : Presentation) -> ActionBar? {
  self.as_dialog().action_bar()
}

///|
/// Sets the Activity that owns this dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setOwnerActivity(android.app.Activity)>
pub fn[T : IsActivity] Presentation::set_owner_activity(
  self : Presentation,
  activity : T,
) -> Unit {
  self.as_dialog().set_owner_activity(activity)
}

///|
/// Returns the Activity that owns this Dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getOwnerActivity()>
pub fn Presentation::owner_activity(self : Presentation) -> Activity? {
  self.as_dialog().owner_activity()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#isShowing()>
pub fn Presentation::is_showing(self : Presentation) -> Bool {
  self.as_dialog().is_showing()
}

///|
/// Forces immediate creation of the dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#create()>
pub fn Presentation::create(self : Presentation) -> Unit {
  self.as_dialog().create()
}

///|
/// Hide the dialog, but do not dismiss it.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#hide()>
pub fn Presentation::hide(self : Presentation) -> Unit {
  self.as_dialog().hide()
}

///|
/// Dismiss this dialog, removing it from the screen.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dismiss()>
pub fn Presentation::dismiss(self : Presentation) -> Unit {
  self.as_dialog().dismiss()
}

///|
/// Similar to `Activity#onCreate`, you should initialize your dialog in this method, including calling `#setContentView`.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onCreate(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Presentation::on_create(
  self : Presentation,
  saved_instance_state : T,
) -> Unit {
  self.as_dialog().on_create(saved_instance_state)
}

///|
/// Saves the state of the dialog into a bundle.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onSaveInstanceState()>
pub fn Presentation::on_save_instance_state(
  self : Presentation,
) -> @AndroidOs.Bundle {
  self.as_dialog().on_save_instance_state()
}

///|
/// Restore the state of the dialog from a previously saved bundle.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onRestoreInstanceState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Presentation::on_restore_instance_state(
  self : Presentation,
  saved_instance_state : T,
) -> Unit {
  self.as_dialog().on_restore_instance_state(saved_instance_state)
}

///|
/// Retrieve the current Window for the activity.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getWindow()>
pub fn Presentation::window(self : Presentation) -> @AndroidView.Window? {
  self.as_dialog().window()
}

///|
/// Call `android.view.Window#getCurrentFocus` on the Window if this Activity to return the currently focused view.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getCurrentFocus()>
pub fn Presentation::current_focus(self : Presentation) -> @AndroidView.View? {
  self.as_dialog().current_focus()
}

///|
/// Finds the first descendant view with the given ID or `null` if the ID is invalid (< 0), there is no matching view in the hierarchy, or the dialog has not yet been fully created (for
/// signature: <T:Landroid/view/View;>(I)TT;
/// Docs: <https://developer.android.com/reference/android/app/Dialog#findViewById(int)>
pub fn Presentation::find_view_by_id(
  self : Presentation,
  id : Int32,
) -> @AndroidView.View? {
  self.as_dialog().find_view_by_id(id)
}

///|
/// Finds the first descendant view with the given ID or throws an IllegalArgumentException if the ID is invalid (< 0), there is no matching view in the hierarchy, or the dialog has not yet
/// signature: <T:Landroid/view/View;>(I)TT;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#requireViewById(int)>
pub fn Presentation::require_view_by_id(
  self : Presentation,
  id : Int32,
) -> @AndroidView.View raise @JniRuntime.JniError {
  self.as_dialog().require_view_by_id(id)
}

///|
/// Set the screen content from a layout resource.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setContentView(int)>
pub fn Presentation::set_content_view_int(
  self : Presentation,
  layout_res_id : Int32,
) -> Unit {
  self.as_dialog().set_content_view_int(layout_res_id)
}

///|
/// Set the screen content to an explicit view.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setContentView(android.view.View)>
pub fn[T : @AndroidView.IsView] Presentation::set_content_view(
  self : Presentation,
  view : T,
) -> Unit {
  self.as_dialog().set_content_view(view)
}

///|
/// Set the screen content to an explicit view.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setContentView(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] Presentation::set_content_view_layout_params(
  self : Presentation,
  view : T0,
  params : T1?,
) -> Unit {
  self.as_dialog().set_content_view_layout_params(view, params)
}

///|
/// Add an additional content view to the screen.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#addContentView(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] Presentation::add_content_view(
  self : Presentation,
  view : T0,
  params : T1?,
) -> Unit {
  self.as_dialog().add_content_view(view, params)
}

///|
/// Set the title text for this dialog's window.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Presentation::set_title(
  self : Presentation,
  title : T,
) -> Unit {
  self.as_dialog().set_title(title)
}

///|
/// Set the title text for this dialog's window.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setTitle(int)>
pub fn Presentation::set_title_int(
  self : Presentation,
  title_id : Int32,
) -> Unit {
  self.as_dialog().set_title_int(title_id)
}

///|
/// A key was pressed down.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onKeyDown(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] Presentation::on_key_down(
  self : Presentation,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_dialog().on_key_down(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyLongPress(int, KeyEvent)` KeyEvent.Callback.onKeyLongPress()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onKeyLongPress(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] Presentation::on_key_long_press(
  self : Presentation,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_dialog().on_key_long_press(key_code, event)
}

///|
/// A key was released.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onKeyUp(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] Presentation::on_key_up(
  self : Presentation,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_dialog().on_key_up(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyMultiple(int, int, KeyEvent)` KeyEvent.Callback.onKeyMultiple()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onKeyMultiple(int,%20int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] Presentation::on_key_multiple(
  self : Presentation,
  key_code : Int32,
  repeat_count : Int32,
  event : T,
) -> Bool {
  self.as_dialog().on_key_multiple(key_code, repeat_count, event)
}

///|
/// Called when the dialog has detected the user's press of the back key.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onBackPressed()>
pub fn Presentation::on_back_pressed(self : Presentation) -> Unit {
  self.as_dialog().on_back_pressed()
}

///|
/// Called when a key shortcut event is not handled by any of the views in the Dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onKeyShortcut(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] Presentation::on_key_shortcut(
  self : Presentation,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_dialog().on_key_shortcut(key_code, event)
}

///|
/// Called when a touch screen event was not handled by any of the views under it.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] Presentation::on_touch_event(
  self : Presentation,
  event : T,
) -> Bool {
  self.as_dialog().on_touch_event(event)
}

///|
/// Called when the trackball was moved and not handled by any of the views inside of the activity.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] Presentation::on_trackball_event(
  self : Presentation,
  event : T,
) -> Bool {
  self.as_dialog().on_trackball_event(event)
}

///|
/// Called when a generic motion event was not handled by any of the views inside of the dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] Presentation::on_generic_motion_event(
  self : Presentation,
  event : T,
) -> Bool {
  self.as_dialog().on_generic_motion_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onWindowAttributesChanged(android.view.WindowManager.LayoutParams)>
pub fn[T : @AndroidView.IsWindowManager_LayoutParams] Presentation::on_window_attributes_changed(
  self : Presentation,
  params : T,
) -> Unit {
  self.as_dialog().on_window_attributes_changed(params)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onContentChanged()>
pub fn Presentation::on_content_changed(self : Presentation) -> Unit {
  self.as_dialog().on_content_changed()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onWindowFocusChanged(boolean)>
pub fn Presentation::on_window_focus_changed(
  self : Presentation,
  has_focus : Bool,
) -> Unit {
  self.as_dialog().on_window_focus_changed(has_focus)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onAttachedToWindow()>
pub fn Presentation::on_attached_to_window(self : Presentation) -> Unit {
  self.as_dialog().on_attached_to_window()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onDetachedFromWindow()>
pub fn Presentation::on_detached_from_window(self : Presentation) -> Unit {
  self.as_dialog().on_detached_from_window()
}

///|
/// Called to process key events.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchKeyEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] Presentation::dispatch_key_event(
  self : Presentation,
  event : T,
) -> Bool {
  self.as_dialog().dispatch_key_event(event)
}

///|
/// Called to process a key shortcut event.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchKeyShortcutEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] Presentation::dispatch_key_shortcut_event(
  self : Presentation,
  event : T,
) -> Bool {
  self.as_dialog().dispatch_key_shortcut_event(event)
}

///|
/// Called to process touch screen events.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] Presentation::dispatch_touch_event(
  self : Presentation,
  ev : T,
) -> Bool {
  self.as_dialog().dispatch_touch_event(ev)
}

///|
/// Called to process trackball events.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] Presentation::dispatch_trackball_event(
  self : Presentation,
  ev : T,
) -> Bool {
  self.as_dialog().dispatch_trackball_event(ev)
}

///|
/// Called to process generic motion events.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] Presentation::dispatch_generic_motion_event(
  self : Presentation,
  ev : T,
) -> Bool {
  self.as_dialog().dispatch_generic_motion_event(ev)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchPopulateAccessibilityEvent(android.view.accessibility.AccessibilityEvent)>
pub fn[T : @AndroidViewAccessibility.IsAccessibilityEvent] Presentation::dispatch_populate_accessibility_event(
  self : Presentation,
  event : T,
) -> Bool {
  self.as_dialog().dispatch_populate_accessibility_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onCreatePanelView(int)>
pub fn Presentation::on_create_panel_view(
  self : Presentation,
  feature_id : Int32,
) -> @AndroidView.View? {
  self.as_dialog().on_create_panel_view(feature_id)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onCreatePanelMenu(int,%20android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] Presentation::on_create_panel_menu(
  self : Presentation,
  feature_id : Int32,
  menu : T,
) -> Bool {
  self.as_dialog().on_create_panel_menu(feature_id, menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onPreparePanel(int,%20android.view.View,%20android.view.Menu)>
pub fn[T1 : @AndroidView.IsView, T2 : @AndroidView.IsMenu] Presentation::on_prepare_panel(
  self : Presentation,
  feature_id : Int32,
  view : T1?,
  menu : T2,
) -> Bool {
  self.as_dialog().on_prepare_panel(feature_id, view, menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onMenuOpened(int,%20android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] Presentation::on_menu_opened(
  self : Presentation,
  feature_id : Int32,
  menu : T,
) -> Bool {
  self.as_dialog().on_menu_opened(feature_id, menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onMenuItemSelected(int,%20android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] Presentation::on_menu_item_selected(
  self : Presentation,
  feature_id : Int32,
  item : T,
) -> Bool {
  self.as_dialog().on_menu_item_selected(feature_id, item)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onPanelClosed(int,%20android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] Presentation::on_panel_closed(
  self : Presentation,
  feature_id : Int32,
  menu : T,
) -> Unit {
  self.as_dialog().on_panel_closed(feature_id, menu)
}

///|
/// It is usually safe to proxy this call to the owner activity's `Activity#onCreateOptionsMenu(Menu)` if the client desires the same menu for this Dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onCreateOptionsMenu(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] Presentation::on_create_options_menu(
  self : Presentation,
  menu : T,
) -> Bool {
  self.as_dialog().on_create_options_menu(menu)
}

///|
/// It is usually safe to proxy this call to the owner activity's `Activity#onPrepareOptionsMenu(Menu)` if the client desires the same menu for this Dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onPrepareOptionsMenu(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] Presentation::on_prepare_options_menu(
  self : Presentation,
  menu : T,
) -> Bool {
  self.as_dialog().on_prepare_options_menu(menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onOptionsItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] Presentation::on_options_item_selected(
  self : Presentation,
  item : T,
) -> Bool {
  self.as_dialog().on_options_item_selected(item)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onOptionsMenuClosed(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] Presentation::on_options_menu_closed(
  self : Presentation,
  menu : T,
) -> Unit {
  self.as_dialog().on_options_menu_closed(menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#openOptionsMenu()>
pub fn Presentation::open_options_menu(self : Presentation) -> Unit {
  self.as_dialog().open_options_menu()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#closeOptionsMenu()>
pub fn Presentation::close_options_menu(self : Presentation) -> Unit {
  self.as_dialog().close_options_menu()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#invalidateOptionsMenu()>
pub fn Presentation::invalidate_options_menu(self : Presentation) -> Unit {
  self.as_dialog().invalidate_options_menu()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onCreateContextMenu(android.view.ContextMenu,%20android.view.View,%20android.view.ContextMenu.ContextMenuInfo)>
pub fn[
  T0 : @AndroidView.IsContextMenu,
  T1 : @AndroidView.IsView,
  T2 : @AndroidView.IsContextMenu_ContextMenuInfo,
] Presentation::on_create_context_menu(
  self : Presentation,
  menu : T0,
  v : T1,
  menu_info : T2,
) -> Unit {
  self.as_dialog().on_create_context_menu(menu, v, menu_info)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#registerForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] Presentation::register_for_context_menu(
  self : Presentation,
  view : T,
) -> Unit {
  self.as_dialog().register_for_context_menu(view)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#unregisterForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] Presentation::unregister_for_context_menu(
  self : Presentation,
  view : T,
) -> Unit {
  self.as_dialog().unregister_for_context_menu(view)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#openContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] Presentation::open_context_menu(
  self : Presentation,
  view : T,
) -> Unit {
  self.as_dialog().open_context_menu(view)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onContextItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] Presentation::on_context_item_selected(
  self : Presentation,
  item : T,
) -> Bool {
  self.as_dialog().on_context_item_selected(item)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onContextMenuClosed(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] Presentation::on_context_menu_closed(
  self : Presentation,
  menu : T,
) -> Unit {
  self.as_dialog().on_context_menu_closed(menu)
}

///|
/// This hook is called when the user signals the desire to start a search.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onSearchRequested(android.view.SearchEvent)>
pub fn[T : @AndroidView.IsSearchEvent] Presentation::on_search_requested_search_event(
  self : Presentation,
  search_event : T,
) -> Bool {
  self.as_dialog().on_search_requested_search_event(search_event)
}

///|
/// This hook is called when the user signals the desire to start a search.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onSearchRequested()>
pub fn Presentation::on_search_requested(self : Presentation) -> Bool {
  self.as_dialog().on_search_requested()
}

///|
/// During the onSearchRequested() callbacks, this function will return the `SearchEvent` that triggered the callback, if it exists.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getSearchEvent()>
pub fn Presentation::search_event(
  self : Presentation,
) -> @AndroidView.SearchEvent? {
  self.as_dialog().search_event()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onWindowStartingActionMode(android.view.ActionMode.Callback)>
pub fn[T : @AndroidView.IsActionMode_Callback] Presentation::on_window_starting_action_mode(
  self : Presentation,
  callback : T,
) -> @AndroidView.ActionMode? {
  self.as_dialog().on_window_starting_action_mode(callback)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onWindowStartingActionMode(android.view.ActionMode.Callback,%20int)>
pub fn[T : @AndroidView.IsActionMode_Callback] Presentation::on_window_starting_action_mode_int(
  self : Presentation,
  callback : T,
  type_ : Int32,
) -> @AndroidView.ActionMode? {
  self.as_dialog().on_window_starting_action_mode_int(callback, type_)
}

///|
/// Note that if you override this method you should always call through to the superclass implementation by calling super.onActionModeStarted(mode).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onActionModeStarted(android.view.ActionMode)>
pub fn[T : @AndroidView.IsActionMode] Presentation::on_action_mode_started(
  self : Presentation,
  mode : T,
) -> Unit {
  self.as_dialog().on_action_mode_started(mode)
}

///|
/// Note that if you override this method you should always call through to the superclass implementation by calling super.onActionModeFinished(mode).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onActionModeFinished(android.view.ActionMode)>
pub fn[T : @AndroidView.IsActionMode] Presentation::on_action_mode_finished(
  self : Presentation,
  mode : T,
) -> Unit {
  self.as_dialog().on_action_mode_finished(mode)
}

///|
/// Request that key events come to this dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#takeKeyEvents(boolean)>
pub fn Presentation::take_key_events(self : Presentation, get : Bool) -> Unit {
  self.as_dialog().take_key_events(get)
}

///|
/// Enable extended window features.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#requestWindowFeature(int)>
pub fn Presentation::request_window_feature(
  self : Presentation,
  feature_id : Int32,
) -> Bool {
  self.as_dialog().request_window_feature(feature_id)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawableResource`.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setFeatureDrawableResource(int,%20int)>
pub fn Presentation::set_feature_drawable_resource(
  self : Presentation,
  feature_id : Int32,
  res_id : Int32,
) -> Unit {
  self.as_dialog().set_feature_drawable_resource(feature_id, res_id)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawableUri`.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setFeatureDrawableUri(int,%20android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] Presentation::set_feature_drawable_uri(
  self : Presentation,
  feature_id : Int32,
  uri : T?,
) -> Unit {
  self.as_dialog().set_feature_drawable_uri(feature_id, uri)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawable(int, Drawable)`.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setFeatureDrawable(int,%20android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] Presentation::set_feature_drawable(
  self : Presentation,
  feature_id : Int32,
  drawable : T?,
) -> Unit {
  self.as_dialog().set_feature_drawable(feature_id, drawable)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawableAlpha`.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setFeatureDrawableAlpha(int,%20int)>
pub fn Presentation::set_feature_drawable_alpha(
  self : Presentation,
  feature_id : Int32,
  alpha : Int32,
) -> Unit {
  self.as_dialog().set_feature_drawable_alpha(feature_id, alpha)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getLayoutInflater()>
pub fn Presentation::layout_inflater(
  self : Presentation,
) -> @AndroidView.LayoutInflater {
  self.as_dialog().layout_inflater()
}

///|
/// Sets whether this dialog is cancelable with the `KeyEvent#KEYCODE_BACK BACK` key.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setCancelable(boolean)>
pub fn Presentation::set_cancelable(self : Presentation, flag : Bool) -> Unit {
  self.as_dialog().set_cancelable(flag)
}

///|
/// Sets whether this dialog is canceled when touched outside the window's bounds.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setCanceledOnTouchOutside(boolean)>
pub fn Presentation::set_canceled_on_touch_outside(
  self : Presentation,
  cancel : Bool,
) -> Unit {
  self.as_dialog().set_canceled_on_touch_outside(cancel)
}

///|
/// Cancel the dialog. This is essentially the same as calling `#dismiss()`, but it will also call your `DialogInterface.OnCancelListener` (if registered).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#cancel()>
pub fn Presentation::cancel(self : Presentation) -> Unit {
  self.as_dialog().cancel()
}

///|
/// Set a listener to be invoked when the dialog is canceled.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setOnCancelListener(android.content.DialogInterface.OnCancelListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnCancelListener] Presentation::set_on_cancel_listener(
  self : Presentation,
  listener : T?,
) -> Unit {
  self.as_dialog().set_on_cancel_listener(listener)
}

///|
/// Set a message to be sent when the dialog is canceled.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setCancelMessage(android.os.Message)>
pub fn[T : @AndroidOs.IsMessage] Presentation::set_cancel_message(
  self : Presentation,
  msg : T?,
) -> Unit {
  self.as_dialog().set_cancel_message(msg)
}

///|
/// Set a listener to be invoked when the dialog is dismissed.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setOnDismissListener(android.content.DialogInterface.OnDismissListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnDismissListener] Presentation::set_on_dismiss_listener(
  self : Presentation,
  listener : T?,
) -> Unit {
  self.as_dialog().set_on_dismiss_listener(listener)
}

///|
/// Sets a listener to be invoked when the dialog is shown.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setOnShowListener(android.content.DialogInterface.OnShowListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnShowListener] Presentation::set_on_show_listener(
  self : Presentation,
  listener : T?,
) -> Unit {
  self.as_dialog().set_on_show_listener(listener)
}

///|
/// Set a message to be sent when the dialog is dismissed.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setDismissMessage(android.os.Message)>
pub fn[T : @AndroidOs.IsMessage] Presentation::set_dismiss_message(
  self : Presentation,
  msg : T?,
) -> Unit {
  self.as_dialog().set_dismiss_message(msg)
}

///|
/// By default, this will use the owner Activity's suggested stream type.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setVolumeControlStream(int)>
pub fn Presentation::set_volume_control_stream(
  self : Presentation,
  stream_type : Int32,
) -> Unit {
  self.as_dialog().set_volume_control_stream(stream_type)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getVolumeControlStream()>
pub fn Presentation::volume_control_stream(self : Presentation) -> Int32 {
  self.as_dialog().volume_control_stream()
}

///|
/// Sets the callback that will be called if a key is dispatched to the dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setOnKeyListener(android.content.DialogInterface.OnKeyListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnKeyListener] Presentation::set_on_key_listener(
  self : Presentation,
  on_key_listener : T?,
) -> Unit {
  self.as_dialog().set_on_key_listener(on_key_listener)
}

///|
/// Returns the `OnBackInvokedDispatcher` instance associated with the window that this dialog is attached to.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getOnBackInvokedDispatcher()>
pub fn Presentation::on_back_invoked_dispatcher(
  self : Presentation,
) -> @AndroidWindow.OnBackInvokedDispatcher raise @JniRuntime.JniError {
  self.as_dialog().on_back_invoked_dispatcher()
}

///|
/// Called when Keyboard Shortcuts are requested for the current window.
/// signature: (Ljava/util/List<Landroid/view/KeyboardShortcutGroup;>;Landroid/view/Menu;I)V
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#onProvideKeyboardShortcuts(java.util.List,%20android.view.Menu,%20int)>
pub fn[T0 : @JavaUtil.IsList, T1 : @AndroidView.IsMenu] Presentation::on_provide_keyboard_shortcuts(
  self : Presentation,
  data : T0,
  menu : T1?,
  device_id : Int32,
) -> Unit {
  self.as_window_callback().on_provide_keyboard_shortcuts(data, menu, device_id)
}

///|
/// Called when pointer capture is enabled or disabled for the current window.
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#onPointerCaptureChanged(boolean)>
pub fn Presentation::on_pointer_capture_changed(
  self : Presentation,
  has_capture : Bool,
) -> Unit {
  self.as_window_callback().on_pointer_capture_changed(has_capture)
}
