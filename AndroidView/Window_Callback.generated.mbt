///|
/// API from a Window back to its caller.
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback>
/// java: android.view.Window$Callback
pub struct Window_Callback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Window_Callback with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Window_Callback with fn from_jobject(obj) {
  Window_Callback(obj)
}

///|
pub impl @JniRuntime.JavaObject for Window_Callback with fn static_class_name() {
  Some(b"android/view/Window$Callback")
}

///|
pub impl Eq for Window_Callback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Window_Callback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Window_Callback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Window_Callback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Window_Callback with Eq::{equal, not_equal}

///|
pub extend Window_Callback with Hash::{hash_combine, hash}

///|
pub extend Window_Callback with Show::{output, to_string}

///|
pub impl @debug.Debug for Window_Callback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Window_Callback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Window_Callback with @debug.Debug::{to_repr}

///|
pub(open) trait IsWindow_Callback {
  fn as_window_callback(Self) -> Window_Callback
}

///|
pub impl IsWindow_Callback for Window_Callback with fn as_window_callback(self) {
  self
}

///|
pub extend Window_Callback with IsWindow_Callback::{as_window_callback}

///|
pub impl @JavaLang.IsObject for Window_Callback with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Window_Callback with @JavaLang.IsObject::{as_object}

///|
let m_window_callback__dispatch_generic_motion_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window$Callback", b"dispatchGenericMotionEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Called to process generic motion events.
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#dispatchGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] Window_Callback::dispatch_generic_motion_event(
  self : Window_Callback,
  event : T,
) -> Bool {
  let value = m_window_callback__dispatch_generic_motion_event.invoke_bool_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_window_callback__dispatch_key_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window$Callback", b"dispatchKeyEvent", b"(Landroid/view/KeyEvent;)Z",
  false,
)

///|
/// Called to process key events.
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#dispatchKeyEvent(android.view.KeyEvent)>
pub fn[T : IsKeyEvent] Window_Callback::dispatch_key_event(
  self : Window_Callback,
  event : T,
) -> Bool {
  let value = m_window_callback__dispatch_key_event.invoke_bool_obj(
    self.0,
    event.as_key_event().as_jobject(),
  )
  value
}

///|
let m_window_callback__dispatch_key_shortcut_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window$Callback", b"dispatchKeyShortcutEvent", b"(Landroid/view/KeyEvent;)Z",
  false,
)

///|
/// Called to process a key shortcut event.
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#dispatchKeyShortcutEvent(android.view.KeyEvent)>
pub fn[T : IsKeyEvent] Window_Callback::dispatch_key_shortcut_event(
  self : Window_Callback,
  event : T,
) -> Bool {
  let value = m_window_callback__dispatch_key_shortcut_event.invoke_bool_obj(
    self.0,
    event.as_key_event().as_jobject(),
  )
  value
}

///|
let m_window_callback__dispatch_populate_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window$Callback", b"dispatchPopulateAccessibilityEvent", b"(Landroid/view/accessibility/AccessibilityEvent;)Z",
  false,
)

///|
/// Called to process population of `AccessibilityEvent`s.
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#dispatchPopulateAccessibilityEvent(android.view.accessibility.AccessibilityEvent)>
pub fn Window_Callback::dispatch_populate_accessibility_event(
  self : Window_Callback,
  event : @JniRuntime.JObject,
) -> Bool {
  let value = m_window_callback__dispatch_populate_accessibility_event.invoke_bool_obj(
    self.0,
    event.as_jobject(),
  )
  value
}

///|
let m_window_callback__dispatch_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window$Callback", b"dispatchTouchEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Called to process touch screen events.
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#dispatchTouchEvent(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] Window_Callback::dispatch_touch_event(
  self : Window_Callback,
  event : T,
) -> Bool {
  let value = m_window_callback__dispatch_touch_event.invoke_bool_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_window_callback__dispatch_trackball_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window$Callback", b"dispatchTrackballEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Called to process trackball events.
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#dispatchTrackballEvent(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] Window_Callback::dispatch_trackball_event(
  self : Window_Callback,
  event : T,
) -> Bool {
  let value = m_window_callback__dispatch_trackball_event.invoke_bool_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_window_callback__on_action_mode_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window$Callback", b"onActionModeFinished", b"(Landroid/view/ActionMode;)V",
  false,
)

///|
/// Called when an action mode has been finished.
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#onActionModeFinished(android.view.ActionMode)>
pub fn[T : IsActionMode] Window_Callback::on_action_mode_finished(
  self : Window_Callback,
  mode : T,
) -> Unit {
  m_window_callback__on_action_mode_finished.invoke_void_obj(
    self.0,
    mode.as_action_mode().as_jobject(),
  )
}

///|
let m_window_callback__on_action_mode_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window$Callback", b"onActionModeStarted", b"(Landroid/view/ActionMode;)V",
  false,
)

///|
/// Called when an action mode has been started.
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#onActionModeStarted(android.view.ActionMode)>
pub fn[T : IsActionMode] Window_Callback::on_action_mode_started(
  self : Window_Callback,
  mode : T,
) -> Unit {
  m_window_callback__on_action_mode_started.invoke_void_obj(
    self.0,
    mode.as_action_mode().as_jobject(),
  )
}

///|
let m_window_callback__on_attached_to_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window$Callback", b"onAttachedToWindow", b"()V", false,
)

///|
/// Called when the window has been attached to the window manager.
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#onAttachedToWindow()>
pub fn Window_Callback::on_attached_to_window(self : Window_Callback) -> Unit {
  m_window_callback__on_attached_to_window.invoke_void_0(self.0)
}

///|
let m_window_callback__on_content_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window$Callback", b"onContentChanged", b"()V", false,
)

///|
/// This hook is called whenever the content view of the screen changes (due to a call to `Window#setContentView(View, android.view.ViewGroup.LayoutParams)` Window.setContentView} or `Window#addContentView(View, android.view` Window.addContentView}).
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#onContentChanged()>
pub fn Window_Callback::on_content_changed(self : Window_Callback) -> Unit {
  m_window_callback__on_content_changed.invoke_void_0(self.0)
}

///|
let m_window_callback__on_create_panel_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window$Callback", b"onCreatePanelMenu", b"(ILandroid/view/Menu;)Z",
  false,
)

///|
/// Initialize the contents of the menu for panel 'featureId'.
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#onCreatePanelMenu(int,%20android.view.Menu)>
pub fn[T : IsMenu] Window_Callback::on_create_panel_menu(
  self : Window_Callback,
  feature_id : Int32,
  menu : T,
) -> Bool {
  let args = m_window_callback__on_create_panel_menu.borrow_args(2)
  args.set_i32(0, feature_id)
  let held1 = menu.as_menu().as_jobject()
  args.set_obj(1, held1)
  let value = m_window_callback__on_create_panel_menu.invoke_bool(self.0, args)
  m_window_callback__on_create_panel_menu.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_window_callback__on_create_panel_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window$Callback", b"onCreatePanelView", b"(I)Landroid/view/View;",
  false,
)

///|
/// Instantiate the view to display in the panel for 'featureId'.
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#onCreatePanelView(int)>
pub fn Window_Callback::on_create_panel_view(
  self : Window_Callback,
  feature_id : Int32,
) -> View? {
  let value = m_window_callback__on_create_panel_view.invoke_obj_i32(
    self.0,
    feature_id,
  )
  match value {
    None => None
    Some(obj) => Some(View::from_jobject(obj))
  }
}

///|
let m_window_callback__on_detached_from_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window$Callback", b"onDetachedFromWindow", b"()V", false,
)

///|
/// Called when the window has been detached from the window manager.
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#onDetachedFromWindow()>
pub fn Window_Callback::on_detached_from_window(self : Window_Callback) -> Unit {
  m_window_callback__on_detached_from_window.invoke_void_0(self.0)
}

///|
let m_window_callback__on_menu_item_selected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window$Callback", b"onMenuItemSelected", b"(ILandroid/view/MenuItem;)Z",
  false,
)

///|
/// Called when a panel's menu item has been selected by the user.
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#onMenuItemSelected(int,%20android.view.MenuItem)>
pub fn[T : IsMenuItem] Window_Callback::on_menu_item_selected(
  self : Window_Callback,
  feature_id : Int32,
  item : T,
) -> Bool {
  let args = m_window_callback__on_menu_item_selected.borrow_args(2)
  args.set_i32(0, feature_id)
  let held1 = item.as_menu_item().as_jobject()
  args.set_obj(1, held1)
  let value = m_window_callback__on_menu_item_selected.invoke_bool(self.0, args)
  m_window_callback__on_menu_item_selected.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_window_callback__on_menu_opened : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window$Callback", b"onMenuOpened", b"(ILandroid/view/Menu;)Z", false,
)

///|
/// Called when a panel's menu is opened by the user.
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#onMenuOpened(int,%20android.view.Menu)>
pub fn[T : IsMenu] Window_Callback::on_menu_opened(
  self : Window_Callback,
  feature_id : Int32,
  menu : T,
) -> Bool {
  let args = m_window_callback__on_menu_opened.borrow_args(2)
  args.set_i32(0, feature_id)
  let held1 = menu.as_menu().as_jobject()
  args.set_obj(1, held1)
  let value = m_window_callback__on_menu_opened.invoke_bool(self.0, args)
  m_window_callback__on_menu_opened.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_window_callback__on_panel_closed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window$Callback", b"onPanelClosed", b"(ILandroid/view/Menu;)V",
  false,
)

///|
/// Called when a panel is being closed.
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#onPanelClosed(int,%20android.view.Menu)>
pub fn[T : IsMenu] Window_Callback::on_panel_closed(
  self : Window_Callback,
  feature_id : Int32,
  menu : T,
) -> Unit {
  m_window_callback__on_panel_closed.invoke_void_i32_obj(
    self.0,
    feature_id,
    menu.as_menu().as_jobject(),
  )
}

///|
let m_window_callback__on_pointer_capture_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window$Callback", b"onPointerCaptureChanged", b"(Z)V", false,
)

///|
/// Called when pointer capture is enabled or disabled for the current window.
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#onPointerCaptureChanged(boolean)>
pub fn Window_Callback::on_pointer_capture_changed(
  self : Window_Callback,
  has_capture : Bool,
) -> Unit {
  m_window_callback__on_pointer_capture_changed.invoke_void_bool(
    self.0,
    has_capture,
  )
}

///|
let m_window_callback__on_prepare_panel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window$Callback", b"onPreparePanel", b"(ILandroid/view/View;Landroid/view/Menu;)Z",
  false,
)

///|
/// Prepare a panel to be displayed.
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#onPreparePanel(int,%20android.view.View,%20android.view.Menu)>
pub fn[T1 : IsView, T2 : IsMenu] Window_Callback::on_prepare_panel(
  self : Window_Callback,
  feature_id : Int32,
  view : T1?,
  menu : T2,
) -> Bool {
  let args = m_window_callback__on_prepare_panel.borrow_args(3)
  args.set_i32(0, feature_id)
  let held1 = match view {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = menu.as_menu().as_jobject()
  args.set_obj(2, held2)
  let value = m_window_callback__on_prepare_panel.invoke_bool(self.0, args)
  m_window_callback__on_prepare_panel.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_window_callback__on_provide_keyboard_shortcuts : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window$Callback", b"onProvideKeyboardShortcuts", b"(Ljava/util/List;Landroid/view/Menu;I)V",
  false,
)

///|
/// Called when Keyboard Shortcuts are requested for the current window.
/// signature: (Ljava/util/List<Landroid/view/KeyboardShortcutGroup;>;Landroid/view/Menu;I)V
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#onProvideKeyboardShortcuts(java.util.List,%20android.view.Menu,%20int)>
pub fn[T0 : @JavaUtil.IsList, T1 : IsMenu] Window_Callback::on_provide_keyboard_shortcuts(
  self : Window_Callback,
  data : T0,
  menu : T1?,
  device_id : Int32,
) -> Unit {
  let args = m_window_callback__on_provide_keyboard_shortcuts.borrow_args(3)
  let held0 = data.as_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = match menu {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_menu().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, device_id)
  m_window_callback__on_provide_keyboard_shortcuts.invoke_void(self.0, args)
  m_window_callback__on_provide_keyboard_shortcuts.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_window_callback__on_search_requested : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window$Callback", b"onSearchRequested", b"()Z", false,
)

///|
/// Called when the user signals the desire to start a search.
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#onSearchRequested()>
pub fn Window_Callback::on_search_requested(self : Window_Callback) -> Bool {
  let value = m_window_callback__on_search_requested.invoke_bool_0(self.0)
  value
}

///|
let m_window_callback__on_search_requested_search_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window$Callback", b"onSearchRequested", b"(Landroid/view/SearchEvent;)Z",
  false,
)

///|
/// Called when the user signals the desire to start a search.
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#onSearchRequested(android.view.SearchEvent)>
pub fn[T : IsSearchEvent] Window_Callback::on_search_requested_search_event(
  self : Window_Callback,
  search_event : T,
) -> Bool {
  let value = m_window_callback__on_search_requested_search_event.invoke_bool_obj(
    self.0,
    search_event.as_search_event().as_jobject(),
  )
  value
}

///|
let m_window_callback__on_window_attributes_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window$Callback", b"onWindowAttributesChanged", b"(Landroid/view/WindowManager$LayoutParams;)V",
  false,
)

///|
/// This is called whenever the current window attributes change.
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#onWindowAttributesChanged(android.view.WindowManager.LayoutParams)>
pub fn[T : IsWindowManager_LayoutParams] Window_Callback::on_window_attributes_changed(
  self : Window_Callback,
  attrs : T,
) -> Unit {
  m_window_callback__on_window_attributes_changed.invoke_void_obj(
    self.0,
    attrs.as_window_manager_layout_params().as_jobject(),
  )
}

///|
let m_window_callback__on_window_focus_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window$Callback", b"onWindowFocusChanged", b"(Z)V", false,
)

///|
/// This hook is called whenever the window focus changes.
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#onWindowFocusChanged(boolean)>
pub fn Window_Callback::on_window_focus_changed(
  self : Window_Callback,
  has_focus : Bool,
) -> Unit {
  m_window_callback__on_window_focus_changed.invoke_void_bool(self.0, has_focus)
}

///|
let m_window_callback__on_window_starting_action_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window$Callback", b"onWindowStartingActionMode", b"(Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode;",
  false,
)

///|
/// Called when an action mode is being started for this window.
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#onWindowStartingActionMode(android.view.ActionMode.Callback)>
pub fn[T : IsActionMode_Callback] Window_Callback::on_window_starting_action_mode(
  self : Window_Callback,
  callback : T,
) -> ActionMode? {
  let value = m_window_callback__on_window_starting_action_mode.invoke_obj_obj(
    self.0,
    callback.as_action_mode_callback().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ActionMode::from_jobject(obj))
  }
}

///|
let m_window_callback__on_window_starting_action_mode_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window$Callback", b"onWindowStartingActionMode", b"(Landroid/view/ActionMode$Callback;I)Landroid/view/ActionMode;",
  false,
)

///|
/// Called when an action mode is being started for this window.
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#onWindowStartingActionMode(android.view.ActionMode.Callback,%20int)>
pub fn[T : IsActionMode_Callback] Window_Callback::on_window_starting_action_mode_int(
  self : Window_Callback,
  callback : T,
  type_ : Int32,
) -> ActionMode? {
  let args = m_window_callback__on_window_starting_action_mode_int.borrow_args(
    2,
  )
  let held0 = callback.as_action_mode_callback().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, type_)
  let value = m_window_callback__on_window_starting_action_mode_int.invoke_obj(
    self.0,
    args,
  )
  m_window_callback__on_window_starting_action_mode_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(ActionMode::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Window_Callback::cast(
  obj : T,
) -> Window_Callback? {
  @JniRuntime.cast(obj.as_jobject())
}
