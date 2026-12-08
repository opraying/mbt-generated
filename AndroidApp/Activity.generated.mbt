///|
/// An activity is a single, focused thing that the user can do.
/// Docs: <https://developer.android.com/reference/android/app/Activity>
/// java: android.app.Activity
pub struct Activity(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Activity with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Activity with fn from_jobject(obj) {
  Activity(obj)
}

///|
pub impl @JniRuntime.JavaObject for Activity with fn static_class_name() {
  Some(b"android/app/Activity")
}

///|
pub impl Eq for Activity with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Activity with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Activity with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Activity with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Activity with Eq::{equal, not_equal}

///|
pub extend Activity with Hash::{hash_combine, hash}

///|
pub extend Activity with Show::{output, to_string}

///|
pub impl @debug.Debug for Activity with fn to_repr(self) {
  @debug.Repr::opaque_("Activity", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Activity with @debug.Debug::{to_repr}

///|
pub(open) trait IsActivity {
  fn as_activity(Self) -> Activity
}

///|
pub impl IsActivity for Activity with fn as_activity(self) {
  self
}

///|
pub extend Activity with IsActivity::{as_activity}

///|
pub impl @AndroidContent.IsComponentCallbacks for Activity with fn as_component_callbacks(
  self,
) {
  @AndroidContent.ComponentCallbacks::from_jobject(self.0)
}

///|
pub extend Activity with @AndroidContent.IsComponentCallbacks::{
  as_component_callbacks,
}

///|
pub impl @AndroidContent.IsComponentCallbacks2 for Activity with fn as_component_callbacks2(
  self,
) {
  @AndroidContent.ComponentCallbacks2::from_jobject(self.0)
}

///|
pub extend Activity with @AndroidContent.IsComponentCallbacks2::{
  as_component_callbacks2,
}

///|
pub impl @AndroidContent.IsContext for Activity with fn as_context(self) {
  @AndroidContent.Context::from_jobject(self.0)
}

///|
pub extend Activity with @AndroidContent.IsContext::{as_context}

///|
pub impl @AndroidContent.IsContextWrapper for Activity with fn as_context_wrapper(
  self,
) {
  @AndroidContent.ContextWrapper::from_jobject(self.0)
}

///|
pub extend Activity with @AndroidContent.IsContextWrapper::{as_context_wrapper}

///|
pub impl @AndroidView.IsContextThemeWrapper for Activity with fn as_context_theme_wrapper(
  self,
) {
  @AndroidView.ContextThemeWrapper::from_jobject(self.0)
}

///|
pub extend Activity with @AndroidView.IsContextThemeWrapper::{
  as_context_theme_wrapper,
}

///|
pub impl @AndroidView.IsKeyEvent_Callback for Activity with fn as_key_event_callback(
  self,
) {
  @AndroidView.KeyEvent_Callback::from_jobject(self.0)
}

///|
pub extend Activity with @AndroidView.IsKeyEvent_Callback::{
  as_key_event_callback,
}

///|
pub impl @AndroidView.IsLayoutInflater_Factory for Activity with fn as_layout_inflater_factory(
  self,
) {
  @AndroidView.LayoutInflater_Factory::from_jobject(self.0)
}

///|
pub extend Activity with @AndroidView.IsLayoutInflater_Factory::{
  as_layout_inflater_factory,
}

///|
pub impl @AndroidView.IsLayoutInflater_Factory2 for Activity with fn as_layout_inflater_factory2(
  self,
) {
  @AndroidView.LayoutInflater_Factory2::from_jobject(self.0)
}

///|
pub extend Activity with @AndroidView.IsLayoutInflater_Factory2::{
  as_layout_inflater_factory2,
}

///|
pub impl @AndroidView.IsView_OnCreateContextMenuListener for Activity with fn as_view_on_create_context_menu_listener(
  self,
) {
  @AndroidView.View_OnCreateContextMenuListener::from_jobject(self.0)
}

///|
pub extend Activity with @AndroidView.IsView_OnCreateContextMenuListener::{
  as_view_on_create_context_menu_listener,
}

///|
pub impl @AndroidView.IsWindow_Callback for Activity with fn as_window_callback(
  self,
) {
  @AndroidView.Window_Callback::from_jobject(self.0)
}

///|
pub extend Activity with @AndroidView.IsWindow_Callback::{as_window_callback}

///|
pub impl @JavaLang.IsObject for Activity with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Activity with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#DEFAULT_KEYS_DIALER>
pub const Activity_DEFAULT_KEYS_DIALER : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#DEFAULT_KEYS_DISABLE>
pub const Activity_DEFAULT_KEYS_DISABLE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#DEFAULT_KEYS_SEARCH_GLOBAL>
pub const Activity_DEFAULT_KEYS_SEARCH_GLOBAL : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#DEFAULT_KEYS_SEARCH_LOCAL>
pub const Activity_DEFAULT_KEYS_SEARCH_LOCAL : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#DEFAULT_KEYS_SHORTCUT>
pub const Activity_DEFAULT_KEYS_SHORTCUT : Int32 = 2

///|
let f_activity__focused_state_set : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/Activity", b"FOCUSED_STATE_SET", b"[I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#FOCUSED_STATE_SET>
pub fn Activity::get_focused_state_set() -> @JniRuntime.JIntArray? {
  match f_activity__focused_state_set.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#FULLSCREEN_MODE_REQUEST_ENTER>
pub const Activity_FULLSCREEN_MODE_REQUEST_ENTER : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#FULLSCREEN_MODE_REQUEST_EXIT>
pub const Activity_FULLSCREEN_MODE_REQUEST_EXIT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#OVERRIDE_TRANSITION_CLOSE>
pub const Activity_OVERRIDE_TRANSITION_CLOSE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#OVERRIDE_TRANSITION_OPEN>
pub const Activity_OVERRIDE_TRANSITION_OPEN : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#RESULT_CANCELED>
pub const Activity_RESULT_CANCELED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#RESULT_FIRST_USER>
pub const Activity_RESULT_FIRST_USER : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#RESULT_OK>
pub const Activity_RESULT_OK : Int32 = -1

///|
let m_activity__action_bar : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"getActionBar", b"()Landroid/app/ActionBar;", false,
)

///|
/// Retrieve a reference to this activity's ActionBar.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getActionBar()>
pub fn Activity::action_bar(self : Activity) -> ActionBar? {
  let value = m_activity__action_bar.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ActionBar::from_jobject(obj))
  }
}

///|
let m_activity__add_content_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"addContentView", b"(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V",
  false,
)

///|
/// Add an additional content view to the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#addContentView(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] Activity::add_content_view(
  self : Activity,
  view : T0,
  params : T1,
) -> Unit {
  m_activity__add_content_view.invoke_void_obj_obj(
    self.0,
    view.as_view().as_jobject(),
    params.as_view_group_layout_params().as_jobject(),
  )
}

///|
let m_activity__application : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"getApplication", b"()Landroid/app/Application;", false,
)

///|
/// Return the application that owns this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getApplication()>
pub fn Activity::application(self : Activity) -> Application? {
  let value = m_activity__application.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Application::from_jobject(obj))
  }
}

///|
let m_activity__attach_base_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"attachBaseContext", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#attachBaseContext(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] Activity::attach_base_context(
  self : Activity,
  new_base : T,
) -> Unit {
  m_activity__attach_base_context.invoke_void_obj(
    self.0,
    new_base.as_context().as_jobject(),
  )
}

///|
let m_activity__caller : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"getCaller", b"()Landroid/app/ComponentCaller;", false,
)

///|
/// Returns the ComponentCaller instance of the app that launched this activity with the intent from `#getIntent()`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#getCaller()>
pub fn Activity::caller(
  self : Activity,
) -> ComponentCaller? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_activity__caller.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ComponentCaller::from_jobject(obj))
  }
}

///|
pub fn Activity::caller_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_activity__calling_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"getCallingActivity", b"()Landroid/content/ComponentName;",
  false,
)

///|
/// Return the name of the activity that invoked this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getCallingActivity()>
pub fn Activity::calling_activity(
  self : Activity,
) -> @AndroidContent.ComponentName? {
  let value = m_activity__calling_activity.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.ComponentName::from_jobject(obj))
  }
}

///|
let m_activity__calling_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"getCallingPackage", b"()Ljava/lang/String;", false,
)

///|
/// Return the name of the package that invoked this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getCallingPackage()>
pub fn Activity::calling_package(self : Activity) -> String? {
  let value = m_activity__calling_package.invoke_string_0(self.0)
  value
}

///|
let m_activity__changing_configurations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"getChangingConfigurations", b"()I", false,
)

///|
/// If this activity is being destroyed because it can not handle a configuration parameter being changed (and thus its `#onConfigurationChanged(Configuration)` method is not being called),
/// Docs: <https://developer.android.com/reference/android/app/Activity#getChangingConfigurations()>
pub fn Activity::changing_configurations(self : Activity) -> Int32 {
  let value = m_activity__changing_configurations.invoke_i32_0(self.0)
  value
}

///|
let m_activity__clear_override_activity_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"clearOverrideActivityTransition", b"(I)V", false,
)

///|
/// Clears the animations which are set from `#overrideActivityTransition`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#clearOverrideActivityTransition(int)>
pub fn Activity::clear_override_activity_transition(
  self : Activity,
  override_type : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_activity__clear_override_activity_transition.invoke_void_i32(
    self.0,
    override_type,
  )
}

///|
pub fn Activity::clear_override_activity_transition_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_activity__close_context_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"closeContextMenu", b"()V", false,
)

///|
/// Programmatically closes the most recently opened context menu, if showing.
/// Docs: <https://developer.android.com/reference/android/app/Activity#closeContextMenu()>
pub fn Activity::close_context_menu(self : Activity) -> Unit {
  m_activity__close_context_menu.invoke_void_0(self.0)
}

///|
let m_activity__close_options_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"closeOptionsMenu", b"()V", false,
)

///|
/// Progammatically closes the options menu.
/// Docs: <https://developer.android.com/reference/android/app/Activity#closeOptionsMenu()>
pub fn Activity::close_options_menu(self : Activity) -> Unit {
  m_activity__close_options_menu.invoke_void_0(self.0)
}

///|
let m_activity__component_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"getComponentName", b"()Landroid/content/ComponentName;",
  false,
)

///|
/// Returns the complete component name of this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getComponentName()>
pub fn Activity::component_name(
  self : Activity,
) -> @AndroidContent.ComponentName? {
  let value = m_activity__component_name.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.ComponentName::from_jobject(obj))
  }
}

///|
let m_activity__content_scene : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"getContentScene", b"()Landroid/transition/Scene;", false,
)

///|
/// Retrieve the `Scene` representing this window's current content.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getContentScene()>
pub fn Activity::content_scene(self : Activity) -> @AndroidTransition.Scene? {
  let value = m_activity__content_scene.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidTransition.Scene::from_jobject(obj))
  }
}

///|
let m_activity__content_transition_manager : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"getContentTransitionManager", b"()Landroid/transition/TransitionManager;",
  false,
)

///|
/// Retrieve the `TransitionManager` responsible for default transitions in this window.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getContentTransitionManager()>
pub fn Activity::content_transition_manager(
  self : Activity,
) -> @AndroidTransition.TransitionManager? {
  let value = m_activity__content_transition_manager.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidTransition.TransitionManager::from_jobject(obj))
  }
}

///|
let m_activity__create_pending_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"createPendingResult", b"(ILandroid/content/Intent;I)Landroid/app/PendingIntent;",
  false,
)

///|
/// Create a new PendingIntent object which you can hand to others for them to use to send result data back to your `#onActivityResult` callback.
/// Docs: <https://developer.android.com/reference/android/app/Activity#createPendingResult(int,%20android.content.Intent,%20int)>
pub fn[T : @AndroidContent.IsIntent] Activity::create_pending_result(
  self : Activity,
  request_code : Int32,
  data : T,
  flags : Int32,
) -> PendingIntent? {
  let args = m_activity__create_pending_result.borrow_args(3)
  args.set_i32(0, request_code)
  let held1 = data.as_intent().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, flags)
  let value = m_activity__create_pending_result.invoke_obj(self.0, args)
  m_activity__create_pending_result.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(PendingIntent::from_jobject(obj))
  }
}

///|
let m_activity__current_caller : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"getCurrentCaller", b"()Landroid/app/ComponentCaller;",
  false,
)

///|
/// Returns the ComponentCaller instance of the app that re-launched this activity with a new intent via `#onNewIntent` or `#onActivityResult`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#getCurrentCaller()>
pub fn Activity::current_caller(
  self : Activity,
) -> ComponentCaller raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_activity__current_caller.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ComponentCaller::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComponentCaller::from_jobject(obj)
  }
}

///|
pub fn Activity::current_caller_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_activity__current_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"getCurrentFocus", b"()Landroid/view/View;", false,
)

///|
/// Calls `android.view.Window#getCurrentFocus` on the Window of this Activity to return the currently focused view.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getCurrentFocus()>
pub fn Activity::current_focus(self : Activity) -> @AndroidView.View? {
  let value = m_activity__current_focus.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_activity__dismiss_dialog : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"dismissDialog", b"(I)V", false,
)

///|
/// Dismiss a dialog that was previously shown via `#showDialog(int)`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#dismissDialog(int)>
pub fn Activity::dismiss_dialog(self : Activity, id : Int32) -> Unit {
  m_activity__dismiss_dialog.invoke_void_i32(self.0, id)
}

///|
let m_activity__dismiss_keyboard_shortcuts_helper : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"dismissKeyboardShortcutsHelper", b"()V", false,
)

///|
/// Dismiss the Keyboard Shortcuts screen.
/// Docs: <https://developer.android.com/reference/android/app/Activity#dismissKeyboardShortcutsHelper()>
pub fn Activity::dismiss_keyboard_shortcuts_helper(self : Activity) -> Unit {
  m_activity__dismiss_keyboard_shortcuts_helper.invoke_void_0(self.0)
}

///|
let m_activity__dispatch_generic_motion_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"dispatchGenericMotionEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Called to process generic motion events.
/// Docs: <https://developer.android.com/reference/android/app/Activity#dispatchGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] Activity::dispatch_generic_motion_event(
  self : Activity,
  ev : T,
) -> Bool {
  let value = m_activity__dispatch_generic_motion_event.invoke_bool_obj(
    self.0,
    ev.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_activity__dispatch_key_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"dispatchKeyEvent", b"(Landroid/view/KeyEvent;)Z", false,
)

///|
/// Called to process key events.
/// Docs: <https://developer.android.com/reference/android/app/Activity#dispatchKeyEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] Activity::dispatch_key_event(
  self : Activity,
  event : T,
) -> Bool {
  let value = m_activity__dispatch_key_event.invoke_bool_obj(
    self.0,
    event.as_key_event().as_jobject(),
  )
  value
}

///|
let m_activity__dispatch_key_shortcut_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"dispatchKeyShortcutEvent", b"(Landroid/view/KeyEvent;)Z",
  false,
)

///|
/// Called to process a key shortcut event.
/// Docs: <https://developer.android.com/reference/android/app/Activity#dispatchKeyShortcutEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] Activity::dispatch_key_shortcut_event(
  self : Activity,
  event : T,
) -> Bool {
  let value = m_activity__dispatch_key_shortcut_event.invoke_bool_obj(
    self.0,
    event.as_key_event().as_jobject(),
  )
  value
}

///|
let m_activity__dispatch_populate_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"dispatchPopulateAccessibilityEvent", b"(Landroid/view/accessibility/AccessibilityEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#dispatchPopulateAccessibilityEvent(android.view.accessibility.AccessibilityEvent)>
pub fn[T : @AndroidViewAccessibility.IsAccessibilityEvent] Activity::dispatch_populate_accessibility_event(
  self : Activity,
  event : T,
) -> Bool {
  let value = m_activity__dispatch_populate_accessibility_event.invoke_bool_obj(
    self.0,
    event.as_accessibility_event().as_jobject(),
  )
  value
}

///|
let m_activity__dispatch_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"dispatchTouchEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Called to process touch screen events.
/// Docs: <https://developer.android.com/reference/android/app/Activity#dispatchTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] Activity::dispatch_touch_event(
  self : Activity,
  ev : T,
) -> Bool {
  let value = m_activity__dispatch_touch_event.invoke_bool_obj(
    self.0,
    ev.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_activity__dispatch_trackball_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"dispatchTrackballEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Called to process trackball events.
/// Docs: <https://developer.android.com/reference/android/app/Activity#dispatchTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] Activity::dispatch_trackball_event(
  self : Activity,
  ev : T,
) -> Bool {
  let value = m_activity__dispatch_trackball_event.invoke_bool_obj(
    self.0,
    ev.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_activity__dump : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"dump", b"(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V",
  false,
)

///|
/// Print the Activity's state into the given stream.
/// Docs: <https://developer.android.com/reference/android/app/Activity#dump(java.lang.String,%20java.io.FileDescriptor,%20java.io.PrintWriter,%20java.lang.String[])>
pub fn[T1 : @JavaIo.IsFileDescriptor, T2 : @JavaIo.IsPrintWriter] Activity::dump(
  self : Activity,
  prefix : String,
  fd : T1?,
  writer : T2,
  args_ : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Unit {
  let args = m_activity__dump.borrow_args(4)
  args.set_string(0, prefix)
  let held1 = match fd {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_file_descriptor().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = writer.as_print_writer().as_jobject()
  args.set_obj(2, held2)
  let held3 = match args_ {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(3, held3)
  m_activity__dump.invoke_void(self.0, args)
  args.drop_locals()
  m_activity__dump.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_activity__enter_picture_in_picture_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"enterPictureInPictureMode", b"()V", false,
)

///|
/// Puts the activity in picture-in-picture mode if possible in the current system state.
/// Docs: <https://developer.android.com/reference/android/app/Activity#enterPictureInPictureMode()>
pub fn Activity::enter_picture_in_picture_mode(self : Activity) -> Unit {
  m_activity__enter_picture_in_picture_mode.invoke_void_0(self.0)
}

///|
let m_activity__enter_picture_in_picture_mode_picture_in_picture_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"enterPictureInPictureMode", b"(Landroid/app/PictureInPictureParams;)Z",
  false,
)

///|
/// Puts the activity in picture-in-picture mode if possible in the current system state.
/// Docs: <https://developer.android.com/reference/android/app/Activity#enterPictureInPictureMode(android.app.PictureInPictureParams)>
pub fn[T : IsPictureInPictureParams] Activity::enter_picture_in_picture_mode_picture_in_picture_params(
  self : Activity,
  params : T,
) -> Bool {
  let value = m_activity__enter_picture_in_picture_mode_picture_in_picture_params.invoke_bool_obj(
    self.0,
    params.as_picture_in_picture_params().as_jobject(),
  )
  value
}

///|
let m_activity__find_view_by_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"findViewById", b"(I)Landroid/view/View;", false,
)

///|
/// Finds a view that was identified by the `android:id` XML attribute that was processed in `#onCreate`.
/// signature: <T:Landroid/view/View;>(I)TT;
/// Docs: <https://developer.android.com/reference/android/app/Activity#findViewById(int)>
pub fn Activity::find_view_by_id(
  self : Activity,
  id : Int32,
) -> @AndroidView.View? {
  let value = m_activity__find_view_by_id.invoke_obj_i32(self.0, id)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_activity__finish : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"finish", b"()V", false,
)

///|
/// Call this when your activity is done and should be closed.
/// Docs: <https://developer.android.com/reference/android/app/Activity#finish()>
pub fn Activity::finish(self : Activity) -> Unit {
  m_activity__finish.invoke_void_0(self.0)
}

///|
let m_activity__finish_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"finishActivity", b"(I)V", false,
)

///|
/// Force finish another activity that you had previously started with `#startActivityForResult`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#finishActivity(int)>
pub fn Activity::finish_activity(self : Activity, request_code : Int32) -> Unit {
  m_activity__finish_activity.invoke_void_i32(self.0, request_code)
}

///|
let m_activity__finish_activity_from_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"finishActivityFromChild", b"(Landroid/app/Activity;I)V",
  false,
)

///|
/// This is called when a child activity of this one calls its finishActivity().
/// Docs: <https://developer.android.com/reference/android/app/Activity#finishActivityFromChild(android.app.Activity,%20int)>
pub fn[T : IsActivity] Activity::finish_activity_from_child(
  self : Activity,
  child : T,
  request_code : Int32,
) -> Unit {
  m_activity__finish_activity_from_child.invoke_void_obj_i32(
    self.0,
    child.as_activity().as_jobject(),
    request_code,
  )
}

///|
let m_activity__finish_affinity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"finishAffinity", b"()V", false,
)

///|
/// Finish this activity as well as all activities immediately below it in the current task that have the same affinity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#finishAffinity()>
pub fn Activity::finish_affinity(self : Activity) -> Unit {
  m_activity__finish_affinity.invoke_void_0(self.0)
}

///|
let m_activity__finish_after_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"finishAfterTransition", b"()V", false,
)

///|
/// Reverses the Activity Scene entry Transition and triggers the calling Activity to reverse its exit Transition.
/// Docs: <https://developer.android.com/reference/android/app/Activity#finishAfterTransition()>
pub fn Activity::finish_after_transition(self : Activity) -> Unit {
  m_activity__finish_after_transition.invoke_void_0(self.0)
}

///|
let m_activity__finish_and_remove_task : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"finishAndRemoveTask", b"()V", false,
)

///|
/// Call this when your activity is done and should be closed and the task should be completely removed as a part of finishing the root activity of the task.
/// Docs: <https://developer.android.com/reference/android/app/Activity#finishAndRemoveTask()>
pub fn Activity::finish_and_remove_task(self : Activity) -> Unit {
  m_activity__finish_and_remove_task.invoke_void_0(self.0)
}

///|
let m_activity__finish_from_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"finishFromChild", b"(Landroid/app/Activity;)V", false,
)

///|
/// This is called when a child activity of this one calls its `#finish` method.
/// Docs: <https://developer.android.com/reference/android/app/Activity#finishFromChild(android.app.Activity)>
pub fn[T : IsActivity] Activity::finish_from_child(
  self : Activity,
  child : T,
) -> Unit {
  m_activity__finish_from_child.invoke_void_obj(
    self.0,
    child.as_activity().as_jobject(),
  )
}

///|
let m_activity__fragment_manager : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"getFragmentManager", b"()Landroid/app/FragmentManager;",
  false,
)

///|
/// Return the FragmentManager for interacting with fragments associated with this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getFragmentManager()>
pub fn Activity::fragment_manager(self : Activity) -> FragmentManager? {
  let value = m_activity__fragment_manager.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(FragmentManager::from_jobject(obj))
  }
}

///|
let m_activity__get_preferences : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"getPreferences", b"(I)Landroid/content/SharedPreferences;",
  false,
)

///|
/// Retrieve a `SharedPreferences` object for accessing preferences that are private to this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getPreferences(int)>
pub fn Activity::get_preferences(
  self : Activity,
  mode : Int32,
) -> @AndroidContent.SharedPreferences? {
  let value = m_activity__get_preferences.invoke_obj_i32(self.0, mode)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.SharedPreferences::from_jobject(obj))
  }
}

///|
let m_activity__get_system_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"getSystemService", b"(Ljava/lang/String;)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#getSystemService(java.lang.String)>
pub fn Activity::get_system_service(
  self : Activity,
  name : String,
) -> @JavaLang.Object? {
  let args = m_activity__get_system_service.borrow_args(1)
  args.set_string(0, name)
  let value = m_activity__get_system_service.invoke_obj(self.0, args)
  args.drop_locals()
  m_activity__get_system_service.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_activity__has_window_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"hasWindowFocus", b"()Z", false,
)

///|
/// Returns true if this activity's main window currently has window focus.
/// Docs: <https://developer.android.com/reference/android/app/Activity#hasWindowFocus()>
pub fn Activity::has_window_focus(self : Activity) -> Bool {
  let value = m_activity__has_window_focus.invoke_bool_0(self.0)
  value
}

///|
let m_activity__initial_caller : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"getInitialCaller", b"()Landroid/app/ComponentCaller;",
  false,
)

///|
/// Returns the ComponentCaller instance of the app that initially launched this activity.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#getInitialCaller()>
pub fn Activity::initial_caller(
  self : Activity,
) -> ComponentCaller raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_activity__initial_caller.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ComponentCaller::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComponentCaller::from_jobject(obj)
  }
}

///|
pub fn Activity::initial_caller_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_activity__intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"getIntent", b"()Landroid/content/Intent;", false,
)

///|
/// Returns the intent that started this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getIntent()>
pub fn Activity::intent(self : Activity) -> @AndroidContent.Intent? {
  let value = m_activity__intent.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
  }
}

///|
let m_activity__invalidate_options_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"invalidateOptionsMenu", b"()V", false,
)

///|
/// Declare that the options menu has changed, so should be recreated.
/// Docs: <https://developer.android.com/reference/android/app/Activity#invalidateOptionsMenu()>
pub fn Activity::invalidate_options_menu(self : Activity) -> Unit {
  m_activity__invalidate_options_menu.invoke_void_0(self.0)
}

///|
let m_activity__is_activity_transition_running : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"isActivityTransitionRunning", b"()Z", false,
)

///|
/// Returns whether there are any activity transitions currently running on this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isActivityTransitionRunning()>
pub fn Activity::is_activity_transition_running(self : Activity) -> Bool {
  let value = m_activity__is_activity_transition_running.invoke_bool_0(self.0)
  value
}

///|
let m_activity__is_changing_configurations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"isChangingConfigurations", b"()Z", false,
)

///|
/// Check to see whether this activity is in the process of being destroyed in order to be recreated with a new configuration.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isChangingConfigurations()>
pub fn Activity::is_changing_configurations(self : Activity) -> Bool {
  let value = m_activity__is_changing_configurations.invoke_bool_0(self.0)
  value
}

///|
let m_activity__is_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"isChild", b"()Z", false,
)

///|
/// Whether this is a child `Activity` of an `ActivityGroup`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isChild()>
pub fn Activity::is_child(self : Activity) -> Bool {
  let value = m_activity__is_child.invoke_bool_0(self.0)
  value
}

///|
let m_activity__is_destroyed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"isDestroyed", b"()Z", false,
)

///|
/// Returns true if the final `#onDestroy()` call has been made on the Activity, so this instance is now dead.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isDestroyed()>
pub fn Activity::is_destroyed(self : Activity) -> Bool {
  let value = m_activity__is_destroyed.invoke_bool_0(self.0)
  value
}

///|
let m_activity__is_finishing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"isFinishing", b"()Z", false,
)

///|
/// Check to see whether this activity is in the process of finishing, either because you called `#finish` on it or someone else has requested that it finished.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isFinishing()>
pub fn Activity::is_finishing(self : Activity) -> Bool {
  let value = m_activity__is_finishing.invoke_bool_0(self.0)
  value
}

///|
let m_activity__is_immersive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"isImmersive", b"()Z", false,
)

///|
/// Bit indicating that this activity is "immersive" and should not be interrupted by notifications if possible.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isImmersive()>
pub fn Activity::is_immersive(self : Activity) -> Bool {
  let value = m_activity__is_immersive.invoke_bool_0(self.0)
  value
}

///|
let m_activity__is_in_multi_window_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"isInMultiWindowMode", b"()Z", false,
)

///|
/// Returns true if the activity is currently in multi-window mode.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isInMultiWindowMode()>
pub fn Activity::is_in_multi_window_mode(self : Activity) -> Bool {
  let value = m_activity__is_in_multi_window_mode.invoke_bool_0(self.0)
  value
}

///|
let m_activity__is_in_picture_in_picture_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"isInPictureInPictureMode", b"()Z", false,
)

///|
/// Returns true if the activity is currently in picture-in-picture mode.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isInPictureInPictureMode()>
pub fn Activity::is_in_picture_in_picture_mode(self : Activity) -> Bool {
  let value = m_activity__is_in_picture_in_picture_mode.invoke_bool_0(self.0)
  value
}

///|
let m_activity__is_launched_from_bubble : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"isLaunchedFromBubble", b"()Z", false,
)

///|
/// Indicates whether this activity is launched from a bubble.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#isLaunchedFromBubble()>
pub fn Activity::is_launched_from_bubble(
  self : Activity,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_activity__is_launched_from_bubble.invoke_bool_0(self.0)
  value
}

///|
pub fn Activity::is_launched_from_bubble_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_activity__is_local_voice_interaction_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"isLocalVoiceInteractionSupported", b"()Z", false,
)

///|
/// Queries whether the currently enabled voice interaction service supports returning a voice interactor for use by the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isLocalVoiceInteractionSupported()>
pub fn Activity::is_local_voice_interaction_supported(self : Activity) -> Bool {
  let value = m_activity__is_local_voice_interaction_supported.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_activity__is_task_root : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"isTaskRoot", b"()Z", false,
)

///|
/// Return whether this activity is the root of a task.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isTaskRoot()>
pub fn Activity::is_task_root(self : Activity) -> Bool {
  let value = m_activity__is_task_root.invoke_bool_0(self.0)
  value
}

///|
let m_activity__is_voice_interaction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"isVoiceInteraction", b"()Z", false,
)

///|
/// Check whether this activity is running as part of a voice interaction with the user.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isVoiceInteraction()>
pub fn Activity::is_voice_interaction(self : Activity) -> Bool {
  let value = m_activity__is_voice_interaction.invoke_bool_0(self.0)
  value
}

///|
let m_activity__is_voice_interaction_root : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"isVoiceInteractionRoot", b"()Z", false,
)

///|
/// Like `#isVoiceInteraction`, but only returns `true` if this is also the root of a voice interaction.
/// Docs: <https://developer.android.com/reference/android/app/Activity#isVoiceInteractionRoot()>
pub fn Activity::is_voice_interaction_root(self : Activity) -> Bool {
  let value = m_activity__is_voice_interaction_root.invoke_bool_0(self.0)
  value
}

///|
let m_activity__last_non_configuration_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"getLastNonConfigurationInstance", b"()Ljava/lang/Object;",
  false,
)

///|
/// Retrieve the non-configuration instance data that was previously returned by `#onRetainNonConfigurationInstance()`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getLastNonConfigurationInstance()>
pub fn Activity::last_non_configuration_instance(
  self : Activity,
) -> @JavaLang.Object? {
  let value = m_activity__last_non_configuration_instance.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_activity__launched_from_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"getLaunchedFromPackage", b"()Ljava/lang/String;", false,
)

///|
/// Returns the package name of the app that initially launched this activity.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#getLaunchedFromPackage()>
pub fn Activity::launched_from_package(
  self : Activity,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_activity__launched_from_package.invoke_string_0(self.0)
  value
}

///|
pub fn Activity::launched_from_package_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_activity__launched_from_uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"getLaunchedFromUid", b"()I", false,
)

///|
/// Returns the uid of the app that initially launched this activity.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#getLaunchedFromUid()>
pub fn Activity::launched_from_uid(
  self : Activity,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_activity__launched_from_uid.invoke_i32_0(self.0)
  value
}

///|
pub fn Activity::launched_from_uid_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_activity__layout_inflater : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"getLayoutInflater", b"()Landroid/view/LayoutInflater;",
  false,
)

///|
/// Convenience for calling `android.view.Window#getLayoutInflater`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getLayoutInflater()>
pub fn Activity::layout_inflater(
  self : Activity,
) -> @AndroidView.LayoutInflater {
  let value = m_activity__layout_inflater.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidView.LayoutInflater::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidView.LayoutInflater::from_jobject(obj)
  }
}

///|
let m_activity__loader_manager : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"getLoaderManager", b"()Landroid/app/LoaderManager;",
  false,
)

///|
/// Return the LoaderManager for this activity, creating it if needed.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getLoaderManager()>
pub fn Activity::loader_manager(self : Activity) -> LoaderManager? {
  let value = m_activity__loader_manager.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(LoaderManager::from_jobject(obj))
  }
}

///|
let m_activity__local_class_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"getLocalClassName", b"()Ljava/lang/String;", false,
)

///|
/// Returns class name for this activity with the package prefix removed.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getLocalClassName()>
pub fn Activity::local_class_name(self : Activity) -> String {
  let value = m_activity__local_class_name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_activity__managed_query : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"managedQuery", b"(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;",
  false,
)

///|
/// Wrapper around `ContentResolver#query(android.net.Uri , String[], String, String[], String)` that gives the resulting `Cursor` to call `#startManagingCursor` so that the activity will
/// Docs: <https://developer.android.com/reference/android/app/Activity#managedQuery(android.net.Uri,%20java.lang.String[],%20java.lang.String,%20java.lang.String[],%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] Activity::managed_query(
  self : Activity,
  uri : T,
  projection : @JniRuntime.JObjectArray[@JavaLang.JString],
  selection : String,
  selection_args : @JniRuntime.JObjectArray[@JavaLang.JString],
  sort_order : String,
) -> @AndroidDatabase.Cursor? {
  let args = m_activity__managed_query.borrow_args(5)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = projection.as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, selection)
  let held3 = selection_args.as_jobject()
  args.set_obj(3, held3)
  args.set_string(4, sort_order)
  let value = m_activity__managed_query.invoke_obj(self.0, args)
  args.drop_locals()
  m_activity__managed_query.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
let m_activity__max_num_picture_in_picture_actions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"getMaxNumPictureInPictureActions", b"()I", false,
)

///|
/// Return the number of actions that will be displayed in the picture-in-picture UI when the user interacts with the activity currently in picture-in-picture mode.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getMaxNumPictureInPictureActions()>
pub fn Activity::max_num_picture_in_picture_actions(self : Activity) -> Int32 {
  let value = m_activity__max_num_picture_in_picture_actions.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_activity__media_controller : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"getMediaController", b"()Landroid/media/session/MediaController;",
  false,
)

///|
/// Gets the controller which should be receiving media key and volume events while this activity is in the foreground.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getMediaController()>
pub fn Activity::media_controller(
  self : Activity,
) -> @AndroidMediaSession.MediaController? {
  let value = m_activity__media_controller.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidMediaSession.MediaController::from_jobject(obj))
  }
}

///|
let m_activity__menu_inflater : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"getMenuInflater", b"()Landroid/view/MenuInflater;",
  false,
)

///|
/// Returns a `MenuInflater` with this context.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getMenuInflater()>
pub fn Activity::menu_inflater(self : Activity) -> @AndroidView.MenuInflater {
  let value = m_activity__menu_inflater.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidView.MenuInflater::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidView.MenuInflater::from_jobject(obj)
  }
}

///|
let m_activity__move_task_to_back : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"moveTaskToBack", b"(Z)Z", false,
)

///|
/// Move the task containing this activity to the back of the activity stack.
/// Docs: <https://developer.android.com/reference/android/app/Activity#moveTaskToBack(boolean)>
pub fn Activity::move_task_to_back(self : Activity, non_root : Bool) -> Bool {
  let args = m_activity__move_task_to_back.borrow_args(1)
  args.set_bool(0, non_root)
  let value = m_activity__move_task_to_back.invoke_bool(self.0, args)
  m_activity__move_task_to_back.release_args()
  value
}

///|
let m_activity__navigate_up_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"navigateUpTo", b"(Landroid/content/Intent;)Z", false,
)

///|
/// Navigate from this activity to the activity specified by upIntent, finishing this activity in the process.
/// Docs: <https://developer.android.com/reference/android/app/Activity#navigateUpTo(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] Activity::navigate_up_to(
  self : Activity,
  up_intent : T,
) -> Bool {
  let value = m_activity__navigate_up_to.invoke_bool_obj(
    self.0,
    up_intent.as_intent().as_jobject(),
  )
  value
}

///|
let m_activity__navigate_up_to_from_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"navigateUpToFromChild", b"(Landroid/app/Activity;Landroid/content/Intent;)Z",
  false,
)

///|
/// This is called when a child activity of this one calls its `#navigateUpTo` method.
/// Docs: <https://developer.android.com/reference/android/app/Activity#navigateUpToFromChild(android.app.Activity,%20android.content.Intent)>
pub fn[T0 : IsActivity, T1 : @AndroidContent.IsIntent] Activity::navigate_up_to_from_child(
  self : Activity,
  child : T0,
  up_intent : T1,
) -> Bool {
  let args = m_activity__navigate_up_to_from_child.borrow_args(2)
  let held0 = child.as_activity().as_jobject()
  args.set_obj(0, held0)
  let held1 = up_intent.as_intent().as_jobject()
  args.set_obj(1, held1)
  let value = m_activity__navigate_up_to_from_child.invoke_bool(self.0, args)
  m_activity__navigate_up_to_from_child.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_activity__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#Activity()>
pub fn Activity::new() -> Activity {
  let made = m_activity__new.invoke_new_0()
  match made {
    Some(obj) => Activity::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Activity::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_activity__on_action_mode_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onActionModeFinished", b"(Landroid/view/ActionMode;)V",
  false,
)

///|
/// Notifies the activity that an action mode has finished.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onActionModeFinished(android.view.ActionMode)>
pub fn[T : @AndroidView.IsActionMode] Activity::on_action_mode_finished(
  self : Activity,
  mode : T,
) -> Unit {
  m_activity__on_action_mode_finished.invoke_void_obj(
    self.0,
    mode.as_action_mode().as_jobject(),
  )
}

///|
let m_activity__on_action_mode_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onActionModeStarted", b"(Landroid/view/ActionMode;)V",
  false,
)

///|
/// Notifies the Activity that an action mode has been started.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onActionModeStarted(android.view.ActionMode)>
pub fn[T : @AndroidView.IsActionMode] Activity::on_action_mode_started(
  self : Activity,
  mode : T,
) -> Unit {
  m_activity__on_action_mode_started.invoke_void_obj(
    self.0,
    mode.as_action_mode().as_jobject(),
  )
}

///|
let m_activity__on_activity_reenter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onActivityReenter", b"(ILandroid/content/Intent;)V",
  false,
)

///|
/// Called when an activity you launched with an activity transition exposes this Activity through a returning activity transition, giving you the resultCode and any additional data from
/// Docs: <https://developer.android.com/reference/android/app/Activity#onActivityReenter(int,%20android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] Activity::on_activity_reenter(
  self : Activity,
  result_code : Int32,
  data : T,
) -> Unit {
  m_activity__on_activity_reenter.invoke_void_i32_obj(
    self.0,
    result_code,
    data.as_intent().as_jobject(),
  )
}

///|
let m_activity__on_activity_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onActivityResult", b"(IILandroid/content/Intent;)V",
  false,
)

///|
/// Called when an activity you launched exits, giving you the requestCode you started it with, the resultCode it returned, and any additional data from it.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onActivityResult(int,%20int,%20android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] Activity::on_activity_result(
  self : Activity,
  request_code : Int32,
  result_code : Int32,
  data : T,
) -> Unit {
  let args = m_activity__on_activity_result.borrow_args(3)
  args.set_i32(0, request_code)
  args.set_i32(1, result_code)
  let held2 = data.as_intent().as_jobject()
  args.set_obj(2, held2)
  m_activity__on_activity_result.invoke_void(self.0, args)
  m_activity__on_activity_result.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_activity__on_activity_result_component_caller : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onActivityResult", b"(IILandroid/content/Intent;Landroid/app/ComponentCaller;)V",
  false,
)

///|
/// Same as `#onActivityResult(int, int, Intent)`, but with an extra parameter for the ComponentCaller instance associated with the app that sent the result.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onActivityResult(int,%20int,%20android.content.Intent,%20android.app.ComponentCaller)>
pub fn[T2 : @AndroidContent.IsIntent, T3 : IsComponentCaller] Activity::on_activity_result_component_caller(
  self : Activity,
  request_code : Int32,
  result_code : Int32,
  data : T2?,
  caller : T3,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_activity__on_activity_result_component_caller.borrow_args(4)
  args.set_i32(0, request_code)
  args.set_i32(1, result_code)
  let held2 = match data {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = caller.as_component_caller().as_jobject()
  args.set_obj(3, held3)
  m_activity__on_activity_result_component_caller.invoke_void(self.0, args)
  m_activity__on_activity_result_component_caller.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
pub fn Activity::on_activity_result_component_caller_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_activity__on_apply_theme_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onApplyThemeResource", b"(Landroid/content/res/Resources$Theme;IZ)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onApplyThemeResource(android.content.res.Resources.Theme,%20int,%20boolean)>
pub fn[T : @AndroidContentRes.IsResources_Theme] Activity::on_apply_theme_resource(
  self : Activity,
  theme : T,
  resid : Int32,
  first : Bool,
) -> Unit {
  let args = m_activity__on_apply_theme_resource.borrow_args(3)
  let held0 = theme.as_resources_theme().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, resid)
  args.set_bool(2, first)
  m_activity__on_apply_theme_resource.invoke_void(self.0, args)
  m_activity__on_apply_theme_resource.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_activity__on_attach_fragment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onAttachFragment", b"(Landroid/app/Fragment;)V", false,
)

///|
/// Called when a Fragment is being attached to this activity, immediately after the call to its `Fragment#onAttach Fragment.onAttach()` method and before `Fragment#onCreate Fragment.onCreate()`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onAttachFragment(android.app.Fragment)>
pub fn[T : IsFragment] Activity::on_attach_fragment(
  self : Activity,
  fragment : T,
) -> Unit {
  m_activity__on_attach_fragment.invoke_void_obj(
    self.0,
    fragment.as_fragment().as_jobject(),
  )
}

///|
let m_activity__on_attached_to_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onAttachedToWindow", b"()V", false,
)

///|
/// Called when the main window associated with the activity has been attached to the window manager.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onAttachedToWindow()>
pub fn Activity::on_attached_to_window(self : Activity) -> Unit {
  m_activity__on_attached_to_window.invoke_void_0(self.0)
}

///|
let m_activity__on_back_invoked_dispatcher : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"getOnBackInvokedDispatcher", b"()Landroid/window/OnBackInvokedDispatcher;",
  false,
)

///|
/// Returns the `OnBackInvokedDispatcher` instance associated with the window that this activity is attached to.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#getOnBackInvokedDispatcher()>
pub fn Activity::on_back_invoked_dispatcher(
  self : Activity,
) -> @AndroidWindow.OnBackInvokedDispatcher raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_activity__on_back_invoked_dispatcher.invoke_obj_0(self.0)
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
pub fn Activity::on_back_invoked_dispatcher_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_activity__on_back_pressed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onBackPressed", b"()V", false,
)

///|
/// Called when the activity has detected the user's press of the back key.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onBackPressed()>
pub fn Activity::on_back_pressed(self : Activity) -> Unit {
  m_activity__on_back_pressed.invoke_void_0(self.0)
}

///|
let m_activity__on_child_title_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onChildTitleChanged", b"(Landroid/app/Activity;Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onChildTitleChanged(android.app.Activity,%20java.lang.CharSequence)>
pub fn[T0 : IsActivity, T1 : @JavaLang.ToCharSequence] Activity::on_child_title_changed(
  self : Activity,
  child_activity : T0,
  title : T1,
) -> Unit {
  m_activity__on_child_title_changed.invoke_void_obj_obj(
    self.0,
    child_activity.as_activity().as_jobject(),
    title.to_char_sequence(),
  )
}

///|
let m_activity__on_configuration_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onConfigurationChanged", b"(Landroid/content/res/Configuration;)V",
  false,
)

///|
/// Called by the system when the device configuration changes while your activity is running.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] Activity::on_configuration_changed(
  self : Activity,
  new_config : T,
) -> Unit {
  m_activity__on_configuration_changed.invoke_void_obj(
    self.0,
    new_config.as_configuration().as_jobject(),
  )
}

///|
let m_activity__on_content_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onContentChanged", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onContentChanged()>
pub fn Activity::on_content_changed(self : Activity) -> Unit {
  m_activity__on_content_changed.invoke_void_0(self.0)
}

///|
let m_activity__on_context_item_selected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onContextItemSelected", b"(Landroid/view/MenuItem;)Z",
  false,
)

///|
/// This hook is called whenever an item in a context menu is selected.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onContextItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] Activity::on_context_item_selected(
  self : Activity,
  item : T,
) -> Bool {
  let value = m_activity__on_context_item_selected.invoke_bool_obj(
    self.0,
    item.as_menu_item().as_jobject(),
  )
  value
}

///|
let m_activity__on_context_menu_closed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onContextMenuClosed", b"(Landroid/view/Menu;)V", false,
)

///|
/// This hook is called whenever the context menu is being closed (either by the user canceling the menu with the back/menu button, or when an item is selected).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onContextMenuClosed(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] Activity::on_context_menu_closed(
  self : Activity,
  menu : T,
) -> Unit {
  m_activity__on_context_menu_closed.invoke_void_obj(
    self.0,
    menu.as_menu().as_jobject(),
  )
}

///|
let m_activity__on_create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onCreate", b"(Landroid/os/Bundle;)V", false,
)

///|
/// Called when the activity is starting.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreate(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Activity::on_create(
  self : Activity,
  saved_instance_state : T?,
) -> Unit {
  let held0 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_activity__on_create.invoke_void_obj(self.0, held0)
}

///|
let m_activity__on_create_context_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onCreateContextMenu", b"(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V",
  false,
)

///|
/// Called when a context menu for the `view` is about to be shown.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreateContextMenu(android.view.ContextMenu,%20android.view.View,%20android.view.ContextMenu.ContextMenuInfo)>
pub fn[
  T0 : @AndroidView.IsContextMenu,
  T1 : @AndroidView.IsView,
  T2 : @AndroidView.IsContextMenu_ContextMenuInfo,
] Activity::on_create_context_menu(
  self : Activity,
  menu : T0,
  v : T1,
  menu_info : T2,
) -> Unit {
  let args = m_activity__on_create_context_menu.borrow_args(3)
  let held0 = menu.as_context_menu().as_jobject()
  args.set_obj(0, held0)
  let held1 = v.as_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = menu_info.as_context_menu_context_menu_info().as_jobject()
  args.set_obj(2, held2)
  m_activity__on_create_context_menu.invoke_void(self.0, args)
  m_activity__on_create_context_menu.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_activity__on_create_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onCreateDescription", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Generate a new description for this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreateDescription()>
pub fn Activity::on_create_description(
  self : Activity,
) -> @JavaLang.CharSequence? {
  let value = m_activity__on_create_description.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_activity__on_create_dialog : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onCreateDialog", b"(I)Landroid/app/Dialog;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreateDialog(int)>
pub fn Activity::on_create_dialog(self : Activity, id : Int32) -> Dialog? {
  let value = m_activity__on_create_dialog.invoke_obj_i32(self.0, id)
  match value {
    None => None
    Some(obj) => Some(Dialog::from_jobject(obj))
  }
}

///|
let m_activity__on_create_dialog_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onCreateDialog", b"(ILandroid/os/Bundle;)Landroid/app/Dialog;",
  false,
)

///|
/// Callback for creating dialogs that are managed (saved and restored) for you by the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreateDialog(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Activity::on_create_dialog_bundle(
  self : Activity,
  id : Int32,
  args_ : T,
) -> Dialog? {
  let value = m_activity__on_create_dialog_bundle.invoke_obj_i32_obj(
    self.0,
    id,
    args_.as_bundle().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Dialog::from_jobject(obj))
  }
}

///|
let m_activity__on_create_navigate_up_task_stack : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onCreateNavigateUpTaskStack", b"(Landroid/app/TaskStackBuilder;)V",
  false,
)

///|
/// Define the synthetic task stack that will be generated during Up navigation from a different task.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreateNavigateUpTaskStack(android.app.TaskStackBuilder)>
pub fn[T : IsTaskStackBuilder] Activity::on_create_navigate_up_task_stack(
  self : Activity,
  builder : T,
) -> Unit {
  m_activity__on_create_navigate_up_task_stack.invoke_void_obj(
    self.0,
    builder.as_task_stack_builder().as_jobject(),
  )
}

///|
let m_activity__on_create_options_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onCreateOptionsMenu", b"(Landroid/view/Menu;)Z", false,
)

///|
/// Initialize the contents of the Activity's standard options menu.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreateOptionsMenu(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] Activity::on_create_options_menu(
  self : Activity,
  menu : T,
) -> Bool {
  let value = m_activity__on_create_options_menu.invoke_bool_obj(
    self.0,
    menu.as_menu().as_jobject(),
  )
  value
}

///|
let m_activity__on_create_panel_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onCreatePanelMenu", b"(ILandroid/view/Menu;)Z", false,
)

///|
/// Default implementation of `android.view.Window.Callback#onCreatePanelMenu` for activities.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreatePanelMenu(int,%20android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] Activity::on_create_panel_menu(
  self : Activity,
  feature_id : Int32,
  menu : T,
) -> Bool {
  let args = m_activity__on_create_panel_menu.borrow_args(2)
  args.set_i32(0, feature_id)
  let held1 = menu.as_menu().as_jobject()
  args.set_obj(1, held1)
  let value = m_activity__on_create_panel_menu.invoke_bool(self.0, args)
  m_activity__on_create_panel_menu.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_activity__on_create_panel_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onCreatePanelView", b"(I)Landroid/view/View;", false,
)

///|
/// Default implementation of `android.view.Window.Callback#onCreatePanelView` for activities.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreatePanelView(int)>
pub fn Activity::on_create_panel_view(
  self : Activity,
  feature_id : Int32,
) -> @AndroidView.View? {
  let value = m_activity__on_create_panel_view.invoke_obj_i32(
    self.0,
    feature_id,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_activity__on_create_persistable_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onCreate", b"(Landroid/os/Bundle;Landroid/os/PersistableBundle;)V",
  false,
)

///|
/// Same as `#onCreate(android.os.Bundle)` but called for those activities created with the attribute `android.R.attr#persistableMode` set to persistAcrossReboots.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreate(android.os.Bundle,%20android.os.PersistableBundle)>
pub fn[T0 : @AndroidOs.IsBundle, T1 : @AndroidOs.IsPersistableBundle] Activity::on_create_persistable_bundle(
  self : Activity,
  saved_instance_state : T0?,
  persistent_state : T1?,
) -> Unit {
  let held0 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  let held1 = match persistent_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_persistable_bundle().as_jobject()
  }
  m_activity__on_create_persistable_bundle.invoke_void_obj_obj(
    self.0,
    held0,
    held1,
  )
}

///|
let m_activity__on_create_thumbnail : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onCreateThumbnail", b"(Landroid/graphics/Bitmap;Landroid/graphics/Canvas;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreateThumbnail(android.graphics.Bitmap,%20android.graphics.Canvas)>
pub fn[T0 : @AndroidGraphics.IsBitmap, T1 : @AndroidGraphics.IsCanvas] Activity::on_create_thumbnail(
  self : Activity,
  out_bitmap : T0,
  canvas : T1,
) -> Bool {
  let args = m_activity__on_create_thumbnail.borrow_args(2)
  let held0 = out_bitmap.as_bitmap().as_jobject()
  args.set_obj(0, held0)
  let held1 = canvas.as_canvas().as_jobject()
  args.set_obj(1, held1)
  let value = m_activity__on_create_thumbnail.invoke_bool(self.0, args)
  m_activity__on_create_thumbnail.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_activity__on_create_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onCreateView", b"(Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;",
  false,
)

///|
/// Standard implementation of `android.view.LayoutInflater.Factory#onCreateView` used when inflating with the LayoutInflater returned by `#getSystemService`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreateView(java.lang.String,%20android.content.Context,%20android.util.AttributeSet)>
pub fn[T1 : @AndroidContent.IsContext, T2 : @AndroidUtil.IsAttributeSet] Activity::on_create_view(
  self : Activity,
  name : String,
  context : T1,
  attrs : T2,
) -> @AndroidView.View? {
  let args = m_activity__on_create_view.borrow_args(3)
  args.set_string(0, name)
  let held1 = context.as_context().as_jobject()
  args.set_obj(1, held1)
  let held2 = attrs.as_attribute_set().as_jobject()
  args.set_obj(2, held2)
  let value = m_activity__on_create_view.invoke_obj(self.0, args)
  args.drop_locals()
  m_activity__on_create_view.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_activity__on_create_view_view_string_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onCreateView", b"(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;",
  false,
)

///|
/// Standard implementation of `android.view.LayoutInflater.Factory2#onCreateView(View, String, Context, AttributeSet)` used when inflating with the LayoutInflater returned by `#getSystemService`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onCreateView(android.view.View,%20java.lang.String,%20android.content.Context,%20android.util.AttributeSet)>
pub fn[
  T0 : @AndroidView.IsView,
  T2 : @AndroidContent.IsContext,
  T3 : @AndroidUtil.IsAttributeSet,
] Activity::on_create_view_view_string_context_attribute_set(
  self : Activity,
  parent : T0?,
  name : String,
  context : T2,
  attrs : T3,
) -> @AndroidView.View? {
  let args = m_activity__on_create_view_view_string_context_attribute_set.borrow_args(
    4,
  )
  let held0 = match parent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_string(1, name)
  let held2 = context.as_context().as_jobject()
  args.set_obj(2, held2)
  let held3 = attrs.as_attribute_set().as_jobject()
  args.set_obj(3, held3)
  let value = m_activity__on_create_view_view_string_context_attribute_set.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_activity__on_create_view_view_string_context_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_activity__on_destroy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onDestroy", b"()V", false,
)

///|
/// Perform any final cleanup before an activity is destroyed.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onDestroy()>
pub fn Activity::on_destroy(self : Activity) -> Unit {
  m_activity__on_destroy.invoke_void_0(self.0)
}

///|
let m_activity__on_detached_from_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onDetachedFromWindow", b"()V", false,
)

///|
/// Called when the main window associated with the activity has been detached from the window manager.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onDetachedFromWindow()>
pub fn Activity::on_detached_from_window(self : Activity) -> Unit {
  m_activity__on_detached_from_window.invoke_void_0(self.0)
}

///|
let m_activity__on_enter_animation_complete : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onEnterAnimationComplete", b"()V", false,
)

///|
/// Activities cannot draw during the period that their windows are animating in.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onEnterAnimationComplete()>
pub fn Activity::on_enter_animation_complete(self : Activity) -> Unit {
  m_activity__on_enter_animation_complete.invoke_void_0(self.0)
}

///|
let m_activity__on_generic_motion_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onGenericMotionEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Called when a generic motion event was not handled by any of the views inside of the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] Activity::on_generic_motion_event(
  self : Activity,
  event : T,
) -> Bool {
  let value = m_activity__on_generic_motion_event.invoke_bool_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_activity__on_get_direct_actions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onGetDirectActions", b"(Landroid/os/CancellationSignal;Ljava/util/function/Consumer;)V",
  false,
)

///|
/// Returns the list of direct actions supported by the app.
/// signature: (Landroid/os/CancellationSignal;Ljava/util/function/Consumer<Ljava/util/List<Landroid/app/DirectAction;>;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onGetDirectActions(android.os.CancellationSignal,%20java.util.function.Consumer)>
pub fn[T0 : @AndroidOs.IsCancellationSignal, T1 : @JavaUtilFunction.IsConsumer] Activity::on_get_direct_actions(
  self : Activity,
  cancellation_signal : T0,
  callback : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_activity__on_get_direct_actions.invoke_void_obj_obj(
    self.0,
    cancellation_signal.as_cancellation_signal().as_jobject(),
    callback.as_consumer().as_jobject(),
  )
}

///|
pub fn Activity::on_get_direct_actions_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_activity__on_key_down : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onKeyDown", b"(ILandroid/view/KeyEvent;)Z", false,
)

///|
/// Called when a key was pressed down and not handled by any of the views inside of the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onKeyDown(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] Activity::on_key_down(
  self : Activity,
  key_code : Int32,
  event : T,
) -> Bool {
  let args = m_activity__on_key_down.borrow_args(2)
  args.set_i32(0, key_code)
  let held1 = event.as_key_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_activity__on_key_down.invoke_bool(self.0, args)
  m_activity__on_key_down.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_activity__on_key_long_press : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onKeyLongPress", b"(ILandroid/view/KeyEvent;)Z", false,
)

///|
/// Default implementation of `KeyEvent.Callback#onKeyLongPress(int, KeyEvent)` KeyEvent.Callback.onKeyLongPress()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onKeyLongPress(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] Activity::on_key_long_press(
  self : Activity,
  key_code : Int32,
  event : T,
) -> Bool {
  let args = m_activity__on_key_long_press.borrow_args(2)
  args.set_i32(0, key_code)
  let held1 = event.as_key_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_activity__on_key_long_press.invoke_bool(self.0, args)
  m_activity__on_key_long_press.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_activity__on_key_multiple : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onKeyMultiple", b"(IILandroid/view/KeyEvent;)Z", false,
)

///|
/// Default implementation of `KeyEvent.Callback#onKeyMultiple(int, int, KeyEvent)` KeyEvent.Callback.onKeyMultiple()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onKeyMultiple(int,%20int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] Activity::on_key_multiple(
  self : Activity,
  key_code : Int32,
  repeat_count : Int32,
  event : T,
) -> Bool {
  let args = m_activity__on_key_multiple.borrow_args(3)
  args.set_i32(0, key_code)
  args.set_i32(1, repeat_count)
  let held2 = event.as_key_event().as_jobject()
  args.set_obj(2, held2)
  let value = m_activity__on_key_multiple.invoke_bool(self.0, args)
  m_activity__on_key_multiple.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_activity__on_key_shortcut : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onKeyShortcut", b"(ILandroid/view/KeyEvent;)Z", false,
)

///|
/// Called when a key shortcut event is not handled by any of the views in the Activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onKeyShortcut(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] Activity::on_key_shortcut(
  self : Activity,
  key_code : Int32,
  event : T,
) -> Bool {
  let args = m_activity__on_key_shortcut.borrow_args(2)
  args.set_i32(0, key_code)
  let held1 = event.as_key_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_activity__on_key_shortcut.invoke_bool(self.0, args)
  m_activity__on_key_shortcut.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_activity__on_key_up : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onKeyUp", b"(ILandroid/view/KeyEvent;)Z", false,
)

///|
/// Called when a key was released and not handled by any of the views inside of the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onKeyUp(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] Activity::on_key_up(
  self : Activity,
  key_code : Int32,
  event : T,
) -> Bool {
  let args = m_activity__on_key_up.borrow_args(2)
  args.set_i32(0, key_code)
  let held1 = event.as_key_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_activity__on_key_up.invoke_bool(self.0, args)
  m_activity__on_key_up.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_activity__on_local_voice_interaction_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onLocalVoiceInteractionStarted", b"()V", false,
)

///|
/// Callback to indicate that `#startLocalVoiceInteraction(Bundle)` has resulted in a voice interaction session being started.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onLocalVoiceInteractionStarted()>
pub fn Activity::on_local_voice_interaction_started(self : Activity) -> Unit {
  m_activity__on_local_voice_interaction_started.invoke_void_0(self.0)
}

///|
let m_activity__on_local_voice_interaction_stopped : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onLocalVoiceInteractionStopped", b"()V", false,
)

///|
/// Callback to indicate that the local voice interaction has stopped either because it was requested through a call to `#stopLocalVoiceInteraction()` or because it was canceled by the
/// Docs: <https://developer.android.com/reference/android/app/Activity#onLocalVoiceInteractionStopped()>
pub fn Activity::on_local_voice_interaction_stopped(self : Activity) -> Unit {
  m_activity__on_local_voice_interaction_stopped.invoke_void_0(self.0)
}

///|
let m_activity__on_low_memory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onLowMemory", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onLowMemory()>
pub fn Activity::on_low_memory(self : Activity) -> Unit {
  m_activity__on_low_memory.invoke_void_0(self.0)
}

///|
let m_activity__on_menu_item_selected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onMenuItemSelected", b"(ILandroid/view/MenuItem;)Z",
  false,
)

///|
/// Default implementation of `android.view.Window.Callback#onMenuItemSelected` for activities.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onMenuItemSelected(int,%20android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] Activity::on_menu_item_selected(
  self : Activity,
  feature_id : Int32,
  item : T,
) -> Bool {
  let args = m_activity__on_menu_item_selected.borrow_args(2)
  args.set_i32(0, feature_id)
  let held1 = item.as_menu_item().as_jobject()
  args.set_obj(1, held1)
  let value = m_activity__on_menu_item_selected.invoke_bool(self.0, args)
  m_activity__on_menu_item_selected.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_activity__on_menu_opened : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onMenuOpened", b"(ILandroid/view/Menu;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onMenuOpened(int,%20android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] Activity::on_menu_opened(
  self : Activity,
  feature_id : Int32,
  menu : T,
) -> Bool {
  let args = m_activity__on_menu_opened.borrow_args(2)
  args.set_i32(0, feature_id)
  let held1 = menu.as_menu().as_jobject()
  args.set_obj(1, held1)
  let value = m_activity__on_menu_opened.invoke_bool(self.0, args)
  m_activity__on_menu_opened.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_activity__on_multi_window_mode_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onMultiWindowModeChanged", b"(Z)V", false,
)

///|
/// Called by the system when the activity changes from fullscreen mode to multi-window mode and visa-versa.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onMultiWindowModeChanged(boolean)>
pub fn Activity::on_multi_window_mode_changed(
  self : Activity,
  is_in_multi_window_mode : Bool,
) -> Unit {
  m_activity__on_multi_window_mode_changed.invoke_void_bool(
    self.0,
    is_in_multi_window_mode,
  )
}

///|
let m_activity__on_multi_window_mode_changed_configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onMultiWindowModeChanged", b"(ZLandroid/content/res/Configuration;)V",
  false,
)

///|
/// Called by the system when the activity changes from fullscreen mode to multi-window mode and visa-versa.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onMultiWindowModeChanged(boolean,%20android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] Activity::on_multi_window_mode_changed_configuration(
  self : Activity,
  is_in_multi_window_mode : Bool,
  new_config : T,
) -> Unit {
  let args = m_activity__on_multi_window_mode_changed_configuration.borrow_args(
    2,
  )
  args.set_bool(0, is_in_multi_window_mode)
  let held1 = new_config.as_configuration().as_jobject()
  args.set_obj(1, held1)
  m_activity__on_multi_window_mode_changed_configuration.invoke_void(
    self.0,
    args,
  )
  m_activity__on_multi_window_mode_changed_configuration.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_activity__on_navigate_up : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onNavigateUp", b"()Z", false,
)

///|
/// This method is called whenever the user chooses to navigate Up within your application's activity hierarchy from the action bar.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onNavigateUp()>
pub fn Activity::on_navigate_up(self : Activity) -> Bool {
  let value = m_activity__on_navigate_up.invoke_bool_0(self.0)
  value
}

///|
let m_activity__on_navigate_up_from_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onNavigateUpFromChild", b"(Landroid/app/Activity;)Z",
  false,
)

///|
/// This is called when a child activity of this one attempts to navigate up.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onNavigateUpFromChild(android.app.Activity)>
pub fn[T : IsActivity] Activity::on_navigate_up_from_child(
  self : Activity,
  child : T,
) -> Bool {
  let value = m_activity__on_navigate_up_from_child.invoke_bool_obj(
    self.0,
    child.as_activity().as_jobject(),
  )
  value
}

///|
let m_activity__on_new_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onNewIntent", b"(Landroid/content/Intent;)V", false,
)

///|
/// This is called for activities that set launchMode to "singleTop" in their package, or if a client used the `Intent#FLAG_ACTIVITY_SINGLE_TOP` flag when calling `#startActivity`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onNewIntent(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] Activity::on_new_intent(
  self : Activity,
  intent : T,
) -> Unit {
  m_activity__on_new_intent.invoke_void_obj(
    self.0,
    intent.as_intent().as_jobject(),
  )
}

///|
let m_activity__on_new_intent_component_caller : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onNewIntent", b"(Landroid/content/Intent;Landroid/app/ComponentCaller;)V",
  false,
)

///|
/// Same as `#onNewIntent(Intent)`, but with an extra parameter for the ComponentCaller instance associated with the app that sent the intent.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onNewIntent(android.content.Intent,%20android.app.ComponentCaller)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : IsComponentCaller] Activity::on_new_intent_component_caller(
  self : Activity,
  intent : T0,
  caller : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_activity__on_new_intent_component_caller.invoke_void_obj_obj(
    self.0,
    intent.as_intent().as_jobject(),
    caller.as_component_caller().as_jobject(),
  )
}

///|
pub fn Activity::on_new_intent_component_caller_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_activity__on_options_item_selected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onOptionsItemSelected", b"(Landroid/view/MenuItem;)Z",
  false,
)

///|
/// This hook is called whenever an item in your options menu is selected.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onOptionsItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] Activity::on_options_item_selected(
  self : Activity,
  item : T,
) -> Bool {
  let value = m_activity__on_options_item_selected.invoke_bool_obj(
    self.0,
    item.as_menu_item().as_jobject(),
  )
  value
}

///|
let m_activity__on_options_menu_closed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onOptionsMenuClosed", b"(Landroid/view/Menu;)V", false,
)

///|
/// This hook is called whenever the options menu is being closed (either by the user canceling the menu with the back/menu button, or when an item is selected).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onOptionsMenuClosed(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] Activity::on_options_menu_closed(
  self : Activity,
  menu : T,
) -> Unit {
  m_activity__on_options_menu_closed.invoke_void_obj(
    self.0,
    menu.as_menu().as_jobject(),
  )
}

///|
let m_activity__on_panel_closed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onPanelClosed", b"(ILandroid/view/Menu;)V", false,
)

///|
/// Default implementation of `android.view.Window.Callback#onPanelClosed(int, Menu)` for activities.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPanelClosed(int,%20android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] Activity::on_panel_closed(
  self : Activity,
  feature_id : Int32,
  menu : T,
) -> Unit {
  m_activity__on_panel_closed.invoke_void_i32_obj(
    self.0,
    feature_id,
    menu.as_menu().as_jobject(),
  )
}

///|
let m_activity__on_pause : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onPause", b"()V", false,
)

///|
/// Called as part of the activity lifecycle when the user no longer actively interacts with the activity, but it is still visible on screen.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPause()>
pub fn Activity::on_pause(self : Activity) -> Unit {
  m_activity__on_pause.invoke_void_0(self.0)
}

///|
let m_activity__on_perform_direct_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onPerformDirectAction", b"(Ljava/lang/String;Landroid/os/Bundle;Landroid/os/CancellationSignal;Ljava/util/function/Consumer;)V",
  false,
)

///|
/// This is called to perform an action previously defined by the app.
/// signature: (Ljava/lang/String;Landroid/os/Bundle;Landroid/os/CancellationSignal;Ljava/util/function/Consumer<Landroid/os/Bundle;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPerformDirectAction(java.lang.String,%20android.os.Bundle,%20android.os.CancellationSignal,%20java.util.function.Consumer)>
pub fn[
  T1 : @AndroidOs.IsBundle,
  T2 : @AndroidOs.IsCancellationSignal,
  T3 : @JavaUtilFunction.IsConsumer,
] Activity::on_perform_direct_action(
  self : Activity,
  action_id : String,
  arguments : T1,
  cancellation_signal : T2,
  result_listener : T3,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_activity__on_perform_direct_action.borrow_args(4)
  args.set_string(0, action_id)
  let held1 = arguments.as_bundle().as_jobject()
  args.set_obj(1, held1)
  let held2 = cancellation_signal.as_cancellation_signal().as_jobject()
  args.set_obj(2, held2)
  let held3 = result_listener.as_consumer().as_jobject()
  args.set_obj(3, held3)
  m_activity__on_perform_direct_action.invoke_void(self.0, args)
  args.drop_locals()
  m_activity__on_perform_direct_action.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
pub fn Activity::on_perform_direct_action_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_activity__on_picture_in_picture_mode_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onPictureInPictureModeChanged", b"(Z)V", false,
)

///|
/// Called by the system when the activity changes to and from picture-in-picture mode.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPictureInPictureModeChanged(boolean)>
pub fn Activity::on_picture_in_picture_mode_changed(
  self : Activity,
  is_in_picture_in_picture_mode : Bool,
) -> Unit {
  m_activity__on_picture_in_picture_mode_changed.invoke_void_bool(
    self.0,
    is_in_picture_in_picture_mode,
  )
}

///|
let m_activity__on_picture_in_picture_mode_changed_configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onPictureInPictureModeChanged", b"(ZLandroid/content/res/Configuration;)V",
  false,
)

///|
/// Called by the system when the activity changes to and from picture-in-picture mode.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPictureInPictureModeChanged(boolean,%20android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] Activity::on_picture_in_picture_mode_changed_configuration(
  self : Activity,
  is_in_picture_in_picture_mode : Bool,
  new_config : T,
) -> Unit {
  let args = m_activity__on_picture_in_picture_mode_changed_configuration.borrow_args(
    2,
  )
  args.set_bool(0, is_in_picture_in_picture_mode)
  let held1 = new_config.as_configuration().as_jobject()
  args.set_obj(1, held1)
  m_activity__on_picture_in_picture_mode_changed_configuration.invoke_void(
    self.0,
    args,
  )
  m_activity__on_picture_in_picture_mode_changed_configuration.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_activity__on_picture_in_picture_requested : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onPictureInPictureRequested", b"()Z", false,
)

///|
/// This method is called by the system in various cases where picture in picture mode should be entered if supported.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPictureInPictureRequested()>
pub fn Activity::on_picture_in_picture_requested(
  self : Activity,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_activity__on_picture_in_picture_requested.invoke_bool_0(self.0)
  value
}

///|
pub fn Activity::on_picture_in_picture_requested_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_activity__on_picture_in_picture_ui_state_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onPictureInPictureUiStateChanged", b"(Landroid/app/PictureInPictureUiState;)V",
  false,
)

///|
/// Called by the system when the activity is in PiP and has state changes.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPictureInPictureUiStateChanged(android.app.PictureInPictureUiState)>
pub fn[T : IsPictureInPictureUiState] Activity::on_picture_in_picture_ui_state_changed(
  self : Activity,
  pip_state : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_activity__on_picture_in_picture_ui_state_changed.invoke_void_obj(
    self.0,
    pip_state.as_picture_in_picture_ui_state().as_jobject(),
  )
}

///|
pub fn Activity::on_picture_in_picture_ui_state_changed_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_activity__on_post_create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onPostCreate", b"(Landroid/os/Bundle;)V", false,
)

///|
/// Called when activity start-up is complete (after `#onStart` and `#onRestoreInstanceState` have been called).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPostCreate(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Activity::on_post_create(
  self : Activity,
  saved_instance_state : T?,
) -> Unit {
  let held0 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_activity__on_post_create.invoke_void_obj(self.0, held0)
}

///|
let m_activity__on_post_create_persistable_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onPostCreate", b"(Landroid/os/Bundle;Landroid/os/PersistableBundle;)V",
  false,
)

///|
/// This is the same as `#onPostCreate(Bundle)` but is called for activities created with the attribute `android.R.attr#persistableMode` set to persistAcrossReboots.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPostCreate(android.os.Bundle,%20android.os.PersistableBundle)>
pub fn[T0 : @AndroidOs.IsBundle, T1 : @AndroidOs.IsPersistableBundle] Activity::on_post_create_persistable_bundle(
  self : Activity,
  saved_instance_state : T0?,
  persistent_state : T1?,
) -> Unit {
  let held0 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  let held1 = match persistent_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_persistable_bundle().as_jobject()
  }
  m_activity__on_post_create_persistable_bundle.invoke_void_obj_obj(
    self.0,
    held0,
    held1,
  )
}

///|
let m_activity__on_post_resume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onPostResume", b"()V", false,
)

///|
/// Called when activity resume is complete (after `#onResume` has been called).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPostResume()>
pub fn Activity::on_post_resume(self : Activity) -> Unit {
  m_activity__on_post_resume.invoke_void_0(self.0)
}

///|
let m_activity__on_prepare_dialog : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onPrepareDialog", b"(ILandroid/app/Dialog;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPrepareDialog(int,%20android.app.Dialog)>
pub fn[T : IsDialog] Activity::on_prepare_dialog(
  self : Activity,
  id : Int32,
  dialog : T,
) -> Unit {
  m_activity__on_prepare_dialog.invoke_void_i32_obj(
    self.0,
    id,
    dialog.as_dialog().as_jobject(),
  )
}

///|
let m_activity__on_prepare_dialog_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onPrepareDialog", b"(ILandroid/app/Dialog;Landroid/os/Bundle;)V",
  false,
)

///|
/// Provides an opportunity to prepare a managed dialog before it is being shown.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPrepareDialog(int,%20android.app.Dialog,%20android.os.Bundle)>
pub fn[T1 : IsDialog, T2 : @AndroidOs.IsBundle] Activity::on_prepare_dialog_bundle(
  self : Activity,
  id : Int32,
  dialog : T1,
  args_ : T2,
) -> Unit {
  let args = m_activity__on_prepare_dialog_bundle.borrow_args(3)
  args.set_i32(0, id)
  let held1 = dialog.as_dialog().as_jobject()
  args.set_obj(1, held1)
  let held2 = args_.as_bundle().as_jobject()
  args.set_obj(2, held2)
  m_activity__on_prepare_dialog_bundle.invoke_void(self.0, args)
  m_activity__on_prepare_dialog_bundle.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_activity__on_prepare_navigate_up_task_stack : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onPrepareNavigateUpTaskStack", b"(Landroid/app/TaskStackBuilder;)V",
  false,
)

///|
/// Prepare the synthetic task stack that will be generated during Up navigation from a different task.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPrepareNavigateUpTaskStack(android.app.TaskStackBuilder)>
pub fn[T : IsTaskStackBuilder] Activity::on_prepare_navigate_up_task_stack(
  self : Activity,
  builder : T,
) -> Unit {
  m_activity__on_prepare_navigate_up_task_stack.invoke_void_obj(
    self.0,
    builder.as_task_stack_builder().as_jobject(),
  )
}

///|
let m_activity__on_prepare_options_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onPrepareOptionsMenu", b"(Landroid/view/Menu;)Z", false,
)

///|
/// Prepare the Screen's standard options menu to be displayed.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPrepareOptionsMenu(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] Activity::on_prepare_options_menu(
  self : Activity,
  menu : T,
) -> Bool {
  let value = m_activity__on_prepare_options_menu.invoke_bool_obj(
    self.0,
    menu.as_menu().as_jobject(),
  )
  value
}

///|
let m_activity__on_prepare_panel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onPreparePanel", b"(ILandroid/view/View;Landroid/view/Menu;)Z",
  false,
)

///|
/// Default implementation of `android.view.Window.Callback#onPreparePanel` for activities.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onPreparePanel(int,%20android.view.View,%20android.view.Menu)>
pub fn[T1 : @AndroidView.IsView, T2 : @AndroidView.IsMenu] Activity::on_prepare_panel(
  self : Activity,
  feature_id : Int32,
  view : T1?,
  menu : T2,
) -> Bool {
  let args = m_activity__on_prepare_panel.borrow_args(3)
  args.set_i32(0, feature_id)
  let held1 = match view {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = menu.as_menu().as_jobject()
  args.set_obj(2, held2)
  let value = m_activity__on_prepare_panel.invoke_bool(self.0, args)
  m_activity__on_prepare_panel.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_activity__on_provide_assist_content : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onProvideAssistContent", b"(Landroid/app/assist/AssistContent;)V",
  false,
)

///|
/// This is called when the user is requesting an assist, to provide references to content related to the current activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onProvideAssistContent(android.app.assist.AssistContent)>
pub fn[T : @AndroidAppAssist.IsAssistContent] Activity::on_provide_assist_content(
  self : Activity,
  out_content : T,
) -> Unit {
  m_activity__on_provide_assist_content.invoke_void_obj(
    self.0,
    out_content.as_assist_content().as_jobject(),
  )
}

///|
let m_activity__on_provide_assist_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onProvideAssistData", b"(Landroid/os/Bundle;)V", false,
)

///|
/// This is called when the user is requesting an assist, to build a full `Intent#ACTION_ASSIST` Intent with all of the context of the current application.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onProvideAssistData(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Activity::on_provide_assist_data(
  self : Activity,
  data : T,
) -> Unit {
  m_activity__on_provide_assist_data.invoke_void_obj(
    self.0,
    data.as_bundle().as_jobject(),
  )
}

///|
let m_activity__on_provide_keyboard_shortcuts : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onProvideKeyboardShortcuts", b"(Ljava/util/List;Landroid/view/Menu;I)V",
  false,
)

///|
/// signature: (Ljava/util/List<Landroid/view/KeyboardShortcutGroup;>;Landroid/view/Menu;I)V
/// Docs: <https://developer.android.com/reference/android/app/Activity#onProvideKeyboardShortcuts(java.util.List,%20android.view.Menu,%20int)>
pub fn[T0 : @JavaUtil.IsList, T1 : @AndroidView.IsMenu] Activity::on_provide_keyboard_shortcuts(
  self : Activity,
  data : T0,
  menu : T1,
  device_id : Int32,
) -> Unit {
  let args = m_activity__on_provide_keyboard_shortcuts.borrow_args(3)
  let held0 = data.as_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = menu.as_menu().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, device_id)
  m_activity__on_provide_keyboard_shortcuts.invoke_void(self.0, args)
  m_activity__on_provide_keyboard_shortcuts.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_activity__on_provide_referrer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onProvideReferrer", b"()Landroid/net/Uri;", false,
)

///|
/// Override to generate the desired referrer for the content currently being shown by the app.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onProvideReferrer()>
pub fn Activity::on_provide_referrer(self : Activity) -> @AndroidNet.Uri? {
  let value = m_activity__on_provide_referrer.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_activity__on_request_permissions_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onRequestPermissionsResult", b"(I[Ljava/lang/String;[I)V",
  false,
)

///|
/// Callback for the result from requesting permissions.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onRequestPermissionsResult(int,%20java.lang.String[],%20int[])>
pub fn Activity::on_request_permissions_result(
  self : Activity,
  request_code : Int32,
  permissions : @JniRuntime.JObjectArray[@JavaLang.JString],
  grant_results : @JniRuntime.JIntArray,
) -> Unit {
  let args = m_activity__on_request_permissions_result.borrow_args(3)
  args.set_i32(0, request_code)
  let held1 = permissions.as_jobject()
  args.set_obj(1, held1)
  let held2 = grant_results.as_jobject()
  args.set_obj(2, held2)
  m_activity__on_request_permissions_result.invoke_void(self.0, args)
  m_activity__on_request_permissions_result.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_activity__on_request_permissions_result_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onRequestPermissionsResult", b"(I[Ljava/lang/String;[II)V",
  false,
)

///|
/// Callback for the result from requesting permissions.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onRequestPermissionsResult(int,%20java.lang.String[],%20int[],%20int)>
pub fn Activity::on_request_permissions_result_int(
  self : Activity,
  request_code : Int32,
  permissions : @JniRuntime.JObjectArray[@JavaLang.JString],
  grant_results : @JniRuntime.JIntArray,
  device_id : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_activity__on_request_permissions_result_int.borrow_args(4)
  args.set_i32(0, request_code)
  let held1 = permissions.as_jobject()
  args.set_obj(1, held1)
  let held2 = grant_results.as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, device_id)
  m_activity__on_request_permissions_result_int.invoke_void(self.0, args)
  m_activity__on_request_permissions_result_int.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn Activity::on_request_permissions_result_int_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_activity__on_restart : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onRestart", b"()V", false,
)

///|
/// Called after `#onStop` when the current activity is being re-displayed to the user (the user has navigated back to it).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onRestart()>
pub fn Activity::on_restart(self : Activity) -> Unit {
  m_activity__on_restart.invoke_void_0(self.0)
}

///|
let m_activity__on_restore_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onRestoreInstanceState", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// This method is called after `#onStart` when the activity is being re-initialized from a previously saved state, given here in savedInstanceState.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onRestoreInstanceState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Activity::on_restore_instance_state(
  self : Activity,
  saved_instance_state : T,
) -> Unit {
  m_activity__on_restore_instance_state.invoke_void_obj(
    self.0,
    saved_instance_state.as_bundle().as_jobject(),
  )
}

///|
let m_activity__on_restore_instance_state_persistable_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onRestoreInstanceState", b"(Landroid/os/Bundle;Landroid/os/PersistableBundle;)V",
  false,
)

///|
/// This is the same as `#onRestoreInstanceState(Bundle)` but is called for activities created with the attribute `android.R.attr#persistableMode` set to persistAcrossReboots.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onRestoreInstanceState(android.os.Bundle,%20android.os.PersistableBundle)>
pub fn[T0 : @AndroidOs.IsBundle, T1 : @AndroidOs.IsPersistableBundle] Activity::on_restore_instance_state_persistable_bundle(
  self : Activity,
  saved_instance_state : T0?,
  persistent_state : T1?,
) -> Unit {
  let held0 = match saved_instance_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  let held1 = match persistent_state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_persistable_bundle().as_jobject()
  }
  m_activity__on_restore_instance_state_persistable_bundle.invoke_void_obj_obj(
    self.0,
    held0,
    held1,
  )
}

///|
let m_activity__on_resume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onResume", b"()V", false,
)

///|
/// Called after `#onRestoreInstanceState`, `#onRestart`, or `#onPause`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onResume()>
pub fn Activity::on_resume(self : Activity) -> Unit {
  m_activity__on_resume.invoke_void_0(self.0)
}

///|
let m_activity__on_retain_non_configuration_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onRetainNonConfigurationInstance", b"()Ljava/lang/Object;",
  false,
)

///|
/// Called by the system, as part of destroying an activity due to a configuration change, when it is known that a new instance will immediately be created for the new configuration.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onRetainNonConfigurationInstance()>
pub fn Activity::on_retain_non_configuration_instance(
  self : Activity,
) -> @JavaLang.Object? {
  let value = m_activity__on_retain_non_configuration_instance.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_activity__on_save_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onSaveInstanceState", b"(Landroid/os/Bundle;)V", false,
)

///|
/// Called to retrieve per-instance state from an activity before being killed so that the state can be restored in `#onCreate` or `#onRestoreInstanceState` (the `Bundle` populated by this
/// Docs: <https://developer.android.com/reference/android/app/Activity#onSaveInstanceState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Activity::on_save_instance_state(
  self : Activity,
  out_state : T,
) -> Unit {
  m_activity__on_save_instance_state.invoke_void_obj(
    self.0,
    out_state.as_bundle().as_jobject(),
  )
}

///|
let m_activity__on_save_instance_state_persistable_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onSaveInstanceState", b"(Landroid/os/Bundle;Landroid/os/PersistableBundle;)V",
  false,
)

///|
/// This is the same as `#onSaveInstanceState` but is called for activities created with the attribute `android.R.attr#persistableMode` set to persistAcrossReboots.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onSaveInstanceState(android.os.Bundle,%20android.os.PersistableBundle)>
pub fn[T0 : @AndroidOs.IsBundle, T1 : @AndroidOs.IsPersistableBundle] Activity::on_save_instance_state_persistable_bundle(
  self : Activity,
  out_state : T0,
  out_persistent_state : T1,
) -> Unit {
  m_activity__on_save_instance_state_persistable_bundle.invoke_void_obj_obj(
    self.0,
    out_state.as_bundle().as_jobject(),
    out_persistent_state.as_persistable_bundle().as_jobject(),
  )
}

///|
let m_activity__on_search_requested : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onSearchRequested", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onSearchRequested()>
pub fn Activity::on_search_requested(self : Activity) -> Bool {
  let value = m_activity__on_search_requested.invoke_bool_0(self.0)
  value
}

///|
let m_activity__on_search_requested_search_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onSearchRequested", b"(Landroid/view/SearchEvent;)Z",
  false,
)

///|
/// This hook is called when the user signals the desire to start a search.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onSearchRequested(android.view.SearchEvent)>
pub fn[T : @AndroidView.IsSearchEvent] Activity::on_search_requested_search_event(
  self : Activity,
  search_event : T?,
) -> Bool {
  let held0 = match search_event {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_search_event().as_jobject()
  }
  let value = m_activity__on_search_requested_search_event.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
let m_activity__on_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onStart", b"()V", false,
)

///|
/// Called after `#onCreate` &mdash; or after `#onRestart` when the activity had been stopped, but is now again being displayed to the user.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onStart()>
pub fn Activity::on_start(self : Activity) -> Unit {
  m_activity__on_start.invoke_void_0(self.0)
}

///|
let m_activity__on_state_not_saved : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onStateNotSaved", b"()V", false,
)

///|
/// Called when an `#onResume` is coming up, prior to other pre-resume callbacks such as `#onNewIntent` and `#onActivityResult`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onStateNotSaved()>
pub fn Activity::on_state_not_saved(self : Activity) -> Unit {
  m_activity__on_state_not_saved.invoke_void_0(self.0)
}

///|
let m_activity__on_stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onStop", b"()V", false,
)

///|
/// Called when you are no longer visible to the user.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onStop()>
pub fn Activity::on_stop(self : Activity) -> Unit {
  m_activity__on_stop.invoke_void_0(self.0)
}

///|
let m_activity__on_title_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onTitleChanged", b"(Ljava/lang/CharSequence;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onTitleChanged(java.lang.CharSequence,%20int)>
pub fn[T : @JavaLang.ToCharSequence] Activity::on_title_changed(
  self : Activity,
  title : T,
  color : Int32,
) -> Unit {
  m_activity__on_title_changed.invoke_void_obj_i32(
    self.0,
    title.to_char_sequence(),
    color,
  )
}

///|
let m_activity__on_top_resumed_activity_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onTopResumedActivityChanged", b"(Z)V", false,
)

///|
/// Called when activity gets or loses the top resumed position in the system.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#onTopResumedActivityChanged(boolean)>
pub fn Activity::on_top_resumed_activity_changed(
  self : Activity,
  is_top_resumed_activity : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_activity__on_top_resumed_activity_changed.invoke_void_bool(
    self.0,
    is_top_resumed_activity,
  )
}

///|
pub fn Activity::on_top_resumed_activity_changed_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_activity__on_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onTouchEvent", b"(Landroid/view/MotionEvent;)Z", false,
)

///|
/// Called when a touch screen event was not handled by any of the views inside of the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] Activity::on_touch_event(
  self : Activity,
  event : T,
) -> Bool {
  let value = m_activity__on_touch_event.invoke_bool_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_activity__on_trackball_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onTrackballEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Called when the trackball was moved and not handled by any of the views inside of the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] Activity::on_trackball_event(
  self : Activity,
  event : T,
) -> Bool {
  let value = m_activity__on_trackball_event.invoke_bool_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_activity__on_trim_memory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onTrimMemory", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onTrimMemory(int)>
pub fn Activity::on_trim_memory(self : Activity, level : Int32) -> Unit {
  m_activity__on_trim_memory.invoke_void_i32(self.0, level)
}

///|
let m_activity__on_user_interaction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onUserInteraction", b"()V", false,
)

///|
/// Called whenever a key, touch, or trackball event is dispatched to the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onUserInteraction()>
pub fn Activity::on_user_interaction(self : Activity) -> Unit {
  m_activity__on_user_interaction.invoke_void_0(self.0)
}

///|
let m_activity__on_user_leave_hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onUserLeaveHint", b"()V", false,
)

///|
/// Called as part of the activity lifecycle when an activity is about to go into the background as the result of user choice.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onUserLeaveHint()>
pub fn Activity::on_user_leave_hint(self : Activity) -> Unit {
  m_activity__on_user_leave_hint.invoke_void_0(self.0)
}

///|
let m_activity__on_visible_behind_canceled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onVisibleBehindCanceled", b"()V", false,
)

///|
/// Called when a translucent activity over this activity is becoming opaque or another activity is being launched.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onVisibleBehindCanceled()>
pub fn Activity::on_visible_behind_canceled(self : Activity) -> Unit {
  m_activity__on_visible_behind_canceled.invoke_void_0(self.0)
}

///|
let m_activity__on_window_attributes_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onWindowAttributesChanged", b"(Landroid/view/WindowManager$LayoutParams;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onWindowAttributesChanged(android.view.WindowManager.LayoutParams)>
pub fn[T : @AndroidView.IsWindowManager_LayoutParams] Activity::on_window_attributes_changed(
  self : Activity,
  params : T,
) -> Unit {
  m_activity__on_window_attributes_changed.invoke_void_obj(
    self.0,
    params.as_window_manager_layout_params().as_jobject(),
  )
}

///|
let m_activity__on_window_focus_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onWindowFocusChanged", b"(Z)V", false,
)

///|
/// Called when the current `Window` of the activity gains or loses focus.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onWindowFocusChanged(boolean)>
pub fn Activity::on_window_focus_changed(
  self : Activity,
  has_focus : Bool,
) -> Unit {
  m_activity__on_window_focus_changed.invoke_void_bool(self.0, has_focus)
}

///|
let m_activity__on_window_starting_action_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onWindowStartingActionMode", b"(Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode;",
  false,
)

///|
/// Give the Activity a chance to control the UI for an action mode requested by the system.
/// Docs: <https://developer.android.com/reference/android/app/Activity#onWindowStartingActionMode(android.view.ActionMode.Callback)>
pub fn[T : @AndroidView.IsActionMode_Callback] Activity::on_window_starting_action_mode(
  self : Activity,
  callback : T,
) -> @AndroidView.ActionMode? {
  let value = m_activity__on_window_starting_action_mode.invoke_obj_obj(
    self.0,
    callback.as_action_mode_callback().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.ActionMode::from_jobject(obj))
  }
}

///|
let m_activity__on_window_starting_action_mode_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"onWindowStartingActionMode", b"(Landroid/view/ActionMode$Callback;I)Landroid/view/ActionMode;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#onWindowStartingActionMode(android.view.ActionMode.Callback,%20int)>
pub fn[T : @AndroidView.IsActionMode_Callback] Activity::on_window_starting_action_mode_int(
  self : Activity,
  callback : T,
  type_ : Int32,
) -> @AndroidView.ActionMode? {
  let args = m_activity__on_window_starting_action_mode_int.borrow_args(2)
  let held0 = callback.as_action_mode_callback().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, type_)
  let value = m_activity__on_window_starting_action_mode_int.invoke_obj(
    self.0,
    args,
  )
  m_activity__on_window_starting_action_mode_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.ActionMode::from_jobject(obj))
  }
}

///|
let m_activity__open_context_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"openContextMenu", b"(Landroid/view/View;)V", false,
)

///|
/// Programmatically opens the context menu for a particular `view`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#openContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] Activity::open_context_menu(
  self : Activity,
  view : T,
) -> Unit {
  m_activity__open_context_menu.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_activity__open_options_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"openOptionsMenu", b"()V", false,
)

///|
/// Programmatically opens the options menu.
/// Docs: <https://developer.android.com/reference/android/app/Activity#openOptionsMenu()>
pub fn Activity::open_options_menu(self : Activity) -> Unit {
  m_activity__open_options_menu.invoke_void_0(self.0)
}

///|
let m_activity__override_activity_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"overrideActivityTransition", b"(III)V", false,
)

///|
/// Customizes the animation for the activity transition with this activity.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#overrideActivityTransition(int,%20int,%20int)>
pub fn Activity::override_activity_transition(
  self : Activity,
  override_type : Int32,
  enter_anim : Int32,
  exit_anim : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_activity__override_activity_transition.borrow_args(3)
  args.set_i32(0, override_type)
  args.set_i32(1, enter_anim)
  args.set_i32(2, exit_anim)
  m_activity__override_activity_transition.invoke_void(self.0, args)
  m_activity__override_activity_transition.release_args()
}

///|
pub fn Activity::override_activity_transition_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_activity__override_activity_transition_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"overrideActivityTransition", b"(IIII)V", false,
)

///|
/// Customizes the animation for the activity transition with this activity.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#overrideActivityTransition(int,%20int,%20int,%20int)>
pub fn Activity::override_activity_transition_int(
  self : Activity,
  override_type : Int32,
  enter_anim : Int32,
  exit_anim : Int32,
  background_color : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_activity__override_activity_transition_int.invoke_void_i32_i32_i32_i32(
    self.0,
    override_type,
    enter_anim,
    exit_anim,
    background_color,
  )
}

///|
pub fn Activity::override_activity_transition_int_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_activity__override_pending_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"overridePendingTransition", b"(II)V", false,
)

///|
/// Call immediately after one of the flavors of `#startActivity(Intent)` or `#finish` to specify an explicit transition animation to perform next.
/// Docs: <https://developer.android.com/reference/android/app/Activity#overridePendingTransition(int,%20int)>
pub fn Activity::override_pending_transition(
  self : Activity,
  enter_anim : Int32,
  exit_anim : Int32,
) -> Unit {
  m_activity__override_pending_transition.invoke_void_i32_i32(
    self.0,
    enter_anim,
    exit_anim,
  )
}

///|
let m_activity__override_pending_transition_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"overridePendingTransition", b"(III)V", false,
)

///|
/// Call immediately after one of the flavors of `#startActivity(Intent)` or `#finish` to specify an explicit transition animation to perform next.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#overridePendingTransition(int,%20int,%20int)>
pub fn Activity::override_pending_transition_int(
  self : Activity,
  enter_anim : Int32,
  exit_anim : Int32,
  background_color : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_activity__override_pending_transition_int.borrow_args(3)
  args.set_i32(0, enter_anim)
  args.set_i32(1, exit_anim)
  args.set_i32(2, background_color)
  m_activity__override_pending_transition_int.invoke_void(self.0, args)
  m_activity__override_pending_transition_int.release_args()
}

///|
pub fn Activity::override_pending_transition_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_activity__parent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"getParent", b"()Landroid/app/Activity;", false,
)

///|
/// Returns the parent `Activity` if this is a child `Activity` of an `ActivityGroup`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getParent()>
pub fn Activity::parent(self : Activity) -> Activity? {
  let value = m_activity__parent.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Activity::from_jobject(obj))
  }
}

///|
let m_activity__parent_activity_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"getParentActivityIntent", b"()Landroid/content/Intent;",
  false,
)

///|
/// Obtain an `Intent` that will launch an explicit target activity specified by this activity's logical parent.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getParentActivityIntent()>
pub fn Activity::parent_activity_intent(
  self : Activity,
) -> @AndroidContent.Intent? {
  let value = m_activity__parent_activity_intent.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
  }
}

///|
let m_activity__postpone_enter_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"postponeEnterTransition", b"()V", false,
)

///|
/// Postpone the entering activity transition when Activity was started with `android.app.ActivityOptions#makeSceneTransitionAnimation(Activity,` android.util.Pair[])}.
/// Docs: <https://developer.android.com/reference/android/app/Activity#postponeEnterTransition()>
pub fn Activity::postpone_enter_transition(self : Activity) -> Unit {
  m_activity__postpone_enter_transition.invoke_void_0(self.0)
}

///|
let m_activity__recreate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"recreate", b"()V", false,
)

///|
/// Cause this Activity to be recreated with a new instance.
/// Docs: <https://developer.android.com/reference/android/app/Activity#recreate()>
pub fn Activity::recreate(self : Activity) -> Unit {
  m_activity__recreate.invoke_void_0(self.0)
}

///|
let m_activity__referrer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"getReferrer", b"()Landroid/net/Uri;", false,
)

///|
/// Return information about who launched this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getReferrer()>
pub fn Activity::referrer(self : Activity) -> @AndroidNet.Uri? {
  let value = m_activity__referrer.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_activity__register_activity_lifecycle_callbacks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"registerActivityLifecycleCallbacks", b"(Landroid/app/Application$ActivityLifecycleCallbacks;)V",
  false,
)

///|
/// Register an `Application.ActivityLifecycleCallbacks` instance that receives lifecycle callbacks for only this Activity.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#registerActivityLifecycleCallbacks(android.app.Application.ActivityLifecycleCallbacks)>
pub fn[T : IsApplication_ActivityLifecycleCallbacks] Activity::register_activity_lifecycle_callbacks(
  self : Activity,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_activity__register_activity_lifecycle_callbacks.invoke_void_obj(
    self.0,
    callback.as_application_activity_lifecycle_callbacks().as_jobject(),
  )
}

///|
pub fn Activity::register_activity_lifecycle_callbacks_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_activity__register_component_callbacks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"registerComponentCallbacks", b"(Landroid/content/ComponentCallbacks;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#registerComponentCallbacks(android.content.ComponentCallbacks)>
pub fn[T : @AndroidContent.IsComponentCallbacks] Activity::register_component_callbacks(
  self : Activity,
  callback : T,
) -> Unit {
  m_activity__register_component_callbacks.invoke_void_obj(
    self.0,
    callback.as_component_callbacks().as_jobject(),
  )
}

///|
let m_activity__register_for_context_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"registerForContextMenu", b"(Landroid/view/View;)V",
  false,
)

///|
/// Registers a context menu to be shown for the given view (multiple views can show the context menu).
/// Docs: <https://developer.android.com/reference/android/app/Activity#registerForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] Activity::register_for_context_menu(
  self : Activity,
  view : T,
) -> Unit {
  m_activity__register_for_context_menu.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_activity__register_screen_capture_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"registerScreenCaptureCallback", b"(Ljava/util/concurrent/Executor;Landroid/app/Activity$ScreenCaptureCallback;)V",
  false,
)

///|
/// Registers a screen capture callback for this activity.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#registerScreenCaptureCallback(java.util.concurrent.Executor,%20android.app.Activity.ScreenCaptureCallback)>
pub fn[
  T0 : @JavaUtilConcurrent.IsExecutor,
  T1 : IsActivity_ScreenCaptureCallback,
] Activity::register_screen_capture_callback(
  self : Activity,
  executor : T0,
  callback : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_activity__register_screen_capture_callback.invoke_void_obj_obj(
    self.0,
    executor.as_executor().as_jobject(),
    callback.as_activity_screen_capture_callback().as_jobject(),
  )
}

///|
pub fn Activity::register_screen_capture_callback_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_activity__release_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"releaseInstance", b"()Z", false,
)

///|
/// Ask that the local app instance of this activity be released to free up its memory.
/// Docs: <https://developer.android.com/reference/android/app/Activity#releaseInstance()>
pub fn Activity::release_instance(self : Activity) -> Bool {
  let value = m_activity__release_instance.invoke_bool_0(self.0)
  value
}

///|
let m_activity__remove_dialog : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"removeDialog", b"(I)V", false,
)

///|
/// Removes any internal references to a dialog managed by this Activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#removeDialog(int)>
pub fn Activity::remove_dialog(self : Activity, id : Int32) -> Unit {
  m_activity__remove_dialog.invoke_void_i32(self.0, id)
}

///|
let m_activity__report_fully_drawn : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"reportFullyDrawn", b"()V", false,
)

///|
/// Report to the system that your app is now fully drawn, for diagnostic and optimization purposes.
/// Docs: <https://developer.android.com/reference/android/app/Activity#reportFullyDrawn()>
pub fn Activity::report_fully_drawn(self : Activity) -> Unit {
  m_activity__report_fully_drawn.invoke_void_0(self.0)
}

///|
let m_activity__request_drag_and_drop_permissions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"requestDragAndDropPermissions", b"(Landroid/view/DragEvent;)Landroid/view/DragAndDropPermissions;",
  false,
)

///|
/// Create `DragAndDropPermissions` object bound to this activity and controlling the access permissions for content URIs associated with the `DragEvent`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#requestDragAndDropPermissions(android.view.DragEvent)>
pub fn[T : @AndroidView.IsDragEvent] Activity::request_drag_and_drop_permissions(
  self : Activity,
  event : T,
) -> @AndroidView.DragAndDropPermissions? {
  let value = m_activity__request_drag_and_drop_permissions.invoke_obj_obj(
    self.0,
    event.as_drag_event().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.DragAndDropPermissions::from_jobject(obj))
  }
}

///|
let m_activity__request_fullscreen_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"requestFullscreenMode", b"(ILandroid/os/OutcomeReceiver;)V",
  false,
)

///|
/// Request to put the activity into fullscreen.
/// signature: (ILandroid/os/OutcomeReceiver<Ljava/lang/Void;Ljava/lang/Throwable;>;)V
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#requestFullscreenMode(int,%20android.os.OutcomeReceiver)>
pub fn[T : @AndroidOs.IsOutcomeReceiver] Activity::request_fullscreen_mode(
  self : Activity,
  request : Int32,
  approval_callback : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let held1 = match approval_callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_outcome_receiver().as_jobject()
  }
  m_activity__request_fullscreen_mode.invoke_void_i32_obj(
    self.0,
    request,
    held1,
  )
}

///|
pub fn Activity::request_fullscreen_mode_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_activity__request_permissions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"requestPermissions", b"([Ljava/lang/String;I)V", false,
)

///|
/// Requests permissions to be granted to this application.
/// Docs: <https://developer.android.com/reference/android/app/Activity#requestPermissions(java.lang.String[],%20int)>
pub fn Activity::request_permissions(
  self : Activity,
  permissions : @JniRuntime.JObjectArray[@JavaLang.JString],
  request_code : Int32,
) -> Unit {
  m_activity__request_permissions.invoke_void_obj_i32(
    self.0,
    permissions.as_jobject(),
    request_code,
  )
}

///|
let m_activity__request_permissions_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"requestPermissions", b"([Ljava/lang/String;II)V", false,
)

///|
/// Requests permissions to be granted to this application.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#requestPermissions(java.lang.String[],%20int,%20int)>
pub fn Activity::request_permissions_int(
  self : Activity,
  permissions : @JniRuntime.JObjectArray[@JavaLang.JString],
  request_code : Int32,
  device_id : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_activity__request_permissions_int.invoke_void_obj_i32_i32(
    self.0,
    permissions.as_jobject(),
    request_code,
    device_id,
  )
}

///|
pub fn Activity::request_permissions_int_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_activity__request_show_keyboard_shortcuts : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"requestShowKeyboardShortcuts", b"()V", false,
)

///|
/// Request the Keyboard Shortcuts screen to show up.
/// Docs: <https://developer.android.com/reference/android/app/Activity#requestShowKeyboardShortcuts()>
pub fn Activity::request_show_keyboard_shortcuts(self : Activity) -> Unit {
  m_activity__request_show_keyboard_shortcuts.invoke_void_0(self.0)
}

///|
let m_activity__request_visible_behind : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"requestVisibleBehind", b"(Z)Z", false,
)

///|
/// Activities that want to remain visible behind a translucent activity above them must call this method anytime between the start of `#onResume()` and the return from `#onPause()`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#requestVisibleBehind(boolean)>
pub fn Activity::request_visible_behind(
  self : Activity,
  visible : Bool,
) -> Bool {
  let args = m_activity__request_visible_behind.borrow_args(1)
  args.set_bool(0, visible)
  let value = m_activity__request_visible_behind.invoke_bool(self.0, args)
  m_activity__request_visible_behind.release_args()
  value
}

///|
let m_activity__request_window_feature : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"requestWindowFeature", b"(I)Z", false,
)

///|
/// Enable extended window features.
/// Docs: <https://developer.android.com/reference/android/app/Activity#requestWindowFeature(int)>
pub fn Activity::request_window_feature(
  self : Activity,
  feature_id : Int32,
) -> Bool {
  let value = m_activity__request_window_feature.invoke_bool_i32(
    self.0,
    feature_id,
  )
  value
}

///|
let m_activity__requested_orientation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"getRequestedOrientation", b"()I", false,
)

///|
/// Return the current requested orientation of the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getRequestedOrientation()>
pub fn Activity::requested_orientation(self : Activity) -> Int32 {
  let value = m_activity__requested_orientation.invoke_i32_0(self.0)
  value
}

///|
let m_activity__require_view_by_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"requireViewById", b"(I)Landroid/view/View;", false,
)

///|
/// Finds a view that was identified by the `android:id` XML attribute that was processed in `#onCreate`, or throws an IllegalArgumentException if the ID is invalid, or there is no matching
/// signature: <T:Landroid/view/View;>(I)TT;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#requireViewById(int)>
pub fn Activity::require_view_by_id(
  self : Activity,
  id : Int32,
) -> @AndroidView.View raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_activity__require_view_by_id.invoke_obj_i32(self.0, id)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidView.View::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidView.View::from_jobject(obj)
  }
}

///|
pub fn Activity::require_view_by_id_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_activity__run_on_ui_thread : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"runOnUiThread", b"(Ljava/lang/Runnable;)V", false,
)

///|
/// Runs the specified action on the UI thread.
/// Docs: <https://developer.android.com/reference/android/app/Activity#runOnUiThread(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] Activity::run_on_ui_thread(
  self : Activity,
  action : T,
) -> Unit {
  m_activity__run_on_ui_thread.invoke_void_obj(
    self.0,
    action.as_runnable().as_jobject(),
  )
}

///|
let m_activity__search_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"getSearchEvent", b"()Landroid/view/SearchEvent;", false,
)

///|
/// During the onSearchRequested() callbacks, this function will return the `SearchEvent` that triggered the callback, if it exists.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getSearchEvent()>
pub fn Activity::search_event(self : Activity) -> @AndroidView.SearchEvent? {
  let value = m_activity__search_event.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.SearchEvent::from_jobject(obj))
  }
}

///|
let m_activity__set_action_bar : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"setActionBar", b"(Landroid/widget/Toolbar;)V", false,
)

///|
/// Set a `android.widget.Toolbar Toolbar` to act as the `ActionBar` for this Activity window.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setActionBar(android.widget.Toolbar)>
pub fn[T : @AndroidWidget.IsToolbar] Activity::set_action_bar(
  self : Activity,
  toolbar : T?,
) -> Unit {
  let held0 = match toolbar {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_toolbar().as_jobject()
  }
  m_activity__set_action_bar.invoke_void_obj(self.0, held0)
}

///|
let m_activity__set_allow_cross_uid_activity_switch_from_below : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"setAllowCrossUidActivitySwitchFromBelow", b"(Z)V", false,
)

///|
/// Specifies whether the activities below this one in the task can also start other activities or finish the task.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setAllowCrossUidActivitySwitchFromBelow(boolean)>
pub fn Activity::set_allow_cross_uid_activity_switch_from_below(
  self : Activity,
  allowed : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_activity__set_allow_cross_uid_activity_switch_from_below.invoke_void_bool(
    self.0,
    allowed,
  )
}

///|
pub fn Activity::set_allow_cross_uid_activity_switch_from_below_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_activity__set_content_transition_manager : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"setContentTransitionManager", b"(Landroid/transition/TransitionManager;)V",
  false,
)

///|
/// Set the `TransitionManager` to use for default transitions in this window.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setContentTransitionManager(android.transition.TransitionManager)>
pub fn[T : @AndroidTransition.IsTransitionManager] Activity::set_content_transition_manager(
  self : Activity,
  tm : T,
) -> Unit {
  m_activity__set_content_transition_manager.invoke_void_obj(
    self.0,
    tm.as_transition_manager().as_jobject(),
  )
}

///|
let m_activity__set_content_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"setContentView", b"(Landroid/view/View;)V", false,
)

///|
/// Set the activity content to an explicit view.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setContentView(android.view.View)>
pub fn[T : @AndroidView.IsView] Activity::set_content_view(
  self : Activity,
  view : T,
) -> Unit {
  m_activity__set_content_view.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_activity__set_content_view_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"setContentView", b"(I)V", false,
)

///|
/// Set the activity content from a layout resource.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setContentView(int)>
pub fn Activity::set_content_view_int(
  self : Activity,
  layout_res_id : Int32,
) -> Unit {
  m_activity__set_content_view_int.invoke_void_i32(self.0, layout_res_id)
}

///|
let m_activity__set_content_view_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"setContentView", b"(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V",
  false,
)

///|
/// Set the activity content to an explicit view.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setContentView(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] Activity::set_content_view_layout_params(
  self : Activity,
  view : T0,
  params : T1,
) -> Unit {
  m_activity__set_content_view_layout_params.invoke_void_obj_obj(
    self.0,
    view.as_view().as_jobject(),
    params.as_view_group_layout_params().as_jobject(),
  )
}

///|
let m_activity__set_default_key_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"setDefaultKeyMode", b"(I)V", false,
)

///|
/// Select the default key handling for this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setDefaultKeyMode(int)>
pub fn Activity::set_default_key_mode(self : Activity, mode : Int32) -> Unit {
  m_activity__set_default_key_mode.invoke_void_i32(self.0, mode)
}

///|
let m_activity__set_enter_shared_element_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"setEnterSharedElementCallback", b"(Landroid/app/SharedElementCallback;)V",
  false,
)

///|
/// When `android.app.ActivityOptions#makeSceneTransitionAnimation(Activity,` android.view.View, String)} was used to start an Activity, callback will be called to handle shared elements
/// Docs: <https://developer.android.com/reference/android/app/Activity#setEnterSharedElementCallback(android.app.SharedElementCallback)>
pub fn[T : IsSharedElementCallback] Activity::set_enter_shared_element_callback(
  self : Activity,
  callback : T,
) -> Unit {
  m_activity__set_enter_shared_element_callback.invoke_void_obj(
    self.0,
    callback.as_shared_element_callback().as_jobject(),
  )
}

///|
let m_activity__set_exit_shared_element_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"setExitSharedElementCallback", b"(Landroid/app/SharedElementCallback;)V",
  false,
)

///|
/// When `android.app.ActivityOptions#makeSceneTransitionAnimation(Activity,` android.view.View, String)} was used to start an Activity, callback will be called to handle shared elements
/// Docs: <https://developer.android.com/reference/android/app/Activity#setExitSharedElementCallback(android.app.SharedElementCallback)>
pub fn[T : IsSharedElementCallback] Activity::set_exit_shared_element_callback(
  self : Activity,
  callback : T,
) -> Unit {
  m_activity__set_exit_shared_element_callback.invoke_void_obj(
    self.0,
    callback.as_shared_element_callback().as_jobject(),
  )
}

///|
let m_activity__set_feature_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"setFeatureDrawable", b"(ILandroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Convenience for calling `android.view.Window#setFeatureDrawable(int, Drawable)`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setFeatureDrawable(int,%20android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] Activity::set_feature_drawable(
  self : Activity,
  feature_id : Int32,
  drawable : T,
) -> Unit {
  m_activity__set_feature_drawable.invoke_void_i32_obj(
    self.0,
    feature_id,
    drawable.as_drawable().as_jobject(),
  )
}

///|
let m_activity__set_feature_drawable_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"setFeatureDrawableAlpha", b"(II)V", false,
)

///|
/// Convenience for calling `android.view.Window#setFeatureDrawableAlpha`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setFeatureDrawableAlpha(int,%20int)>
pub fn Activity::set_feature_drawable_alpha(
  self : Activity,
  feature_id : Int32,
  alpha : Int32,
) -> Unit {
  m_activity__set_feature_drawable_alpha.invoke_void_i32_i32(
    self.0,
    feature_id,
    alpha,
  )
}

///|
let m_activity__set_feature_drawable_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"setFeatureDrawableResource", b"(II)V", false,
)

///|
/// Convenience for calling `android.view.Window#setFeatureDrawableResource`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setFeatureDrawableResource(int,%20int)>
pub fn Activity::set_feature_drawable_resource(
  self : Activity,
  feature_id : Int32,
  res_id : Int32,
) -> Unit {
  m_activity__set_feature_drawable_resource.invoke_void_i32_i32(
    self.0,
    feature_id,
    res_id,
  )
}

///|
let m_activity__set_feature_drawable_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"setFeatureDrawableUri", b"(ILandroid/net/Uri;)V", false,
)

///|
/// Convenience for calling `android.view.Window#setFeatureDrawableUri`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setFeatureDrawableUri(int,%20android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] Activity::set_feature_drawable_uri(
  self : Activity,
  feature_id : Int32,
  uri : T,
) -> Unit {
  m_activity__set_feature_drawable_uri.invoke_void_i32_obj(
    self.0,
    feature_id,
    uri.as_uri().as_jobject(),
  )
}

///|
let m_activity__set_finish_on_touch_outside : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"setFinishOnTouchOutside", b"(Z)V", false,
)

///|
/// Sets whether this activity is finished when touched outside its window's bounds.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setFinishOnTouchOutside(boolean)>
pub fn Activity::set_finish_on_touch_outside(
  self : Activity,
  finish : Bool,
) -> Unit {
  m_activity__set_finish_on_touch_outside.invoke_void_bool(self.0, finish)
}

///|
let m_activity__set_immersive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"setImmersive", b"(Z)V", false,
)

///|
/// Adjust the current immersive mode setting.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setImmersive(boolean)>
pub fn Activity::set_immersive(self : Activity, i : Bool) -> Unit {
  m_activity__set_immersive.invoke_void_bool(self.0, i)
}

///|
let m_activity__set_inherit_show_when_locked : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"setInheritShowWhenLocked", b"(Z)V", false,
)

///|
/// Specifies whether this `Activity` should be shown on top of the lock screen whenever the lockscreen is up and this activity has another activity behind it with the showWhenLock attribute
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setInheritShowWhenLocked(boolean)>
pub fn Activity::set_inherit_show_when_locked(
  self : Activity,
  inherit_show_when_locked : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_activity__set_inherit_show_when_locked.invoke_void_bool(
    self.0,
    inherit_show_when_locked,
  )
}

///|
pub fn Activity::set_inherit_show_when_locked_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_activity__set_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"setIntent", b"(Landroid/content/Intent;)V", false,
)

///|
/// Changes the intent returned by `#getIntent`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setIntent(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] Activity::set_intent(
  self : Activity,
  new_intent : T,
) -> Unit {
  m_activity__set_intent.invoke_void_obj(
    self.0,
    new_intent.as_intent().as_jobject(),
  )
}

///|
let m_activity__set_intent_component_caller : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"setIntent", b"(Landroid/content/Intent;Landroid/app/ComponentCaller;)V",
  false,
)

///|
/// Changes the intent returned by `#getIntent`, and ComponentCaller returned by `#getCaller`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setIntent(android.content.Intent,%20android.app.ComponentCaller)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : IsComponentCaller] Activity::set_intent_component_caller(
  self : Activity,
  new_intent : T0?,
  new_caller : T1?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let held0 = match new_intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  let held1 = match new_caller {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_component_caller().as_jobject()
  }
  m_activity__set_intent_component_caller.invoke_void_obj_obj(
    self.0,
    held0,
    held1,
  )
}

///|
pub fn Activity::set_intent_component_caller_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_activity__set_locus_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"setLocusContext", b"(Landroid/content/LocusId;Landroid/os/Bundle;)V",
  false,
)

///|
/// Sets the `android.content.LocusId` for this activity.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setLocusContext(android.content.LocusId,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsLocusId, T1 : @AndroidOs.IsBundle] Activity::set_locus_context(
  self : Activity,
  locus_id : T0?,
  bundle : T1?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let held0 = match locus_id {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_locus_id().as_jobject()
  }
  let held1 = match bundle {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_activity__set_locus_context.invoke_void_obj_obj(self.0, held0, held1)
}

///|
pub fn Activity::set_locus_context_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_activity__set_media_controller : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"setMediaController", b"(Landroid/media/session/MediaController;)V",
  false,
)

///|
/// Sets a `MediaController` to send media keys and volume changes to.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setMediaController(android.media.session.MediaController)>
pub fn[T : @AndroidMediaSession.IsMediaController] Activity::set_media_controller(
  self : Activity,
  controller : T,
) -> Unit {
  m_activity__set_media_controller.invoke_void_obj(
    self.0,
    controller.as_media_controller().as_jobject(),
  )
}

///|
let m_activity__set_picture_in_picture_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"setPictureInPictureParams", b"(Landroid/app/PictureInPictureParams;)V",
  false,
)

///|
/// Updates the properties of the picture-in-picture activity, or sets it to be used later when `#enterPictureInPictureMode()` is called.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setPictureInPictureParams(android.app.PictureInPictureParams)>
pub fn[T : IsPictureInPictureParams] Activity::set_picture_in_picture_params(
  self : Activity,
  params : T,
) -> Unit {
  m_activity__set_picture_in_picture_params.invoke_void_obj(
    self.0,
    params.as_picture_in_picture_params().as_jobject(),
  )
}

///|
let m_activity__set_progress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"setProgress", b"(I)V", false,
)

///|
/// Sets the progress for the progress bars in the title.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setProgress(int)>
pub fn Activity::set_progress(self : Activity, progress : Int32) -> Unit {
  m_activity__set_progress.invoke_void_i32(self.0, progress)
}

///|
let m_activity__set_progress_bar_indeterminate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"setProgressBarIndeterminate", b"(Z)V", false,
)

///|
/// Sets whether the horizontal progress bar in the title should be indeterminate (the circular is always indeterminate).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setProgressBarIndeterminate(boolean)>
pub fn Activity::set_progress_bar_indeterminate(
  self : Activity,
  indeterminate : Bool,
) -> Unit {
  m_activity__set_progress_bar_indeterminate.invoke_void_bool(
    self.0,
    indeterminate,
  )
}

///|
let m_activity__set_progress_bar_indeterminate_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"setProgressBarIndeterminateVisibility", b"(Z)V", false,
)

///|
/// Sets the visibility of the indeterminate progress bar in the title.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setProgressBarIndeterminateVisibility(boolean)>
pub fn Activity::set_progress_bar_indeterminate_visibility(
  self : Activity,
  visible : Bool,
) -> Unit {
  m_activity__set_progress_bar_indeterminate_visibility.invoke_void_bool(
    self.0,
    visible,
  )
}

///|
let m_activity__set_progress_bar_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"setProgressBarVisibility", b"(Z)V", false,
)

///|
/// Sets the visibility of the progress bar in the title.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setProgressBarVisibility(boolean)>
pub fn Activity::set_progress_bar_visibility(
  self : Activity,
  visible : Bool,
) -> Unit {
  m_activity__set_progress_bar_visibility.invoke_void_bool(self.0, visible)
}

///|
let m_activity__set_recents_screenshot_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"setRecentsScreenshotEnabled", b"(Z)V", false,
)

///|
/// If set to false, this indicates to the system that it should never take a screenshot of the activity to be used as a representation in recents screen.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setRecentsScreenshotEnabled(boolean)>
pub fn Activity::set_recents_screenshot_enabled(
  self : Activity,
  enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_activity__set_recents_screenshot_enabled.invoke_void_bool(self.0, enabled)
}

///|
pub fn Activity::set_recents_screenshot_enabled_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_activity__set_requested_orientation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"setRequestedOrientation", b"(I)V", false,
)

///|
/// Change the desired orientation of this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setRequestedOrientation(int)>
pub fn Activity::set_requested_orientation(
  self : Activity,
  requested_orientation : Int32,
) -> Unit {
  m_activity__set_requested_orientation.invoke_void_i32(
    self.0,
    requested_orientation,
  )
}

///|
let m_activity__set_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"setResult", b"(I)V", false,
)

///|
/// Call this to set the result that your activity will return to its caller.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setResult(int)>
pub fn Activity::set_result(self : Activity, result_code : Int32) -> Unit {
  m_activity__set_result.invoke_void_i32(self.0, result_code)
}

///|
let m_activity__set_result_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"setResult", b"(ILandroid/content/Intent;)V", false,
)

///|
/// Call this to set the result that your activity will return to its caller.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setResult(int,%20android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] Activity::set_result_intent(
  self : Activity,
  result_code : Int32,
  data : T,
) -> Unit {
  m_activity__set_result_intent.invoke_void_i32_obj(
    self.0,
    result_code,
    data.as_intent().as_jobject(),
  )
}

///|
let m_activity__set_secondary_progress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"setSecondaryProgress", b"(I)V", false,
)

///|
/// Sets the secondary progress for the progress bar in the title.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setSecondaryProgress(int)>
pub fn Activity::set_secondary_progress(
  self : Activity,
  secondary_progress : Int32,
) -> Unit {
  m_activity__set_secondary_progress.invoke_void_i32(self.0, secondary_progress)
}

///|
let m_activity__set_should_dock_big_overlays : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"setShouldDockBigOverlays", b"(Z)V", false,
)

///|
/// Specifies a preference to dock big overlays like the expanded picture-in-picture on TV (see `PictureInPictureParams.Builder#setExpandedAspectRatio`).
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setShouldDockBigOverlays(boolean)>
pub fn Activity::set_should_dock_big_overlays(
  self : Activity,
  should_dock_big_overlays : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_activity__set_should_dock_big_overlays.invoke_void_bool(
    self.0,
    should_dock_big_overlays,
  )
}

///|
pub fn Activity::set_should_dock_big_overlays_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_activity__set_show_when_locked : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"setShowWhenLocked", b"(Z)V", false,
)

///|
/// Specifies whether an `Activity` should be shown on top of the lock screen whenever the lockscreen is up and the activity is resumed.
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setShowWhenLocked(boolean)>
pub fn Activity::set_show_when_locked(
  self : Activity,
  show_when_locked : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  m_activity__set_show_when_locked.invoke_void_bool(self.0, show_when_locked)
}

///|
pub fn Activity::set_show_when_locked_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_activity__set_task_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"setTaskDescription", b"(Landroid/app/ActivityManager$TaskDescription;)V",
  false,
)

///|
/// Sets information describing the task with this activity for presentation inside the Recents System UI.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setTaskDescription(android.app.ActivityManager.TaskDescription)>
pub fn[T : IsActivityManager_TaskDescription] Activity::set_task_description(
  self : Activity,
  task_description : T,
) -> Unit {
  m_activity__set_task_description.invoke_void_obj(
    self.0,
    task_description.as_activity_manager_task_description().as_jobject(),
  )
}

///|
let m_activity__set_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"setTheme", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#setTheme(int)>
pub fn Activity::set_theme(self : Activity, resid : Int32) -> Unit {
  m_activity__set_theme.invoke_void_i32(self.0, resid)
}

///|
let m_activity__set_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"setTitle", b"(Ljava/lang/CharSequence;)V", false,
)

///|
/// Change the title associated with this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Activity::set_title(
  self : Activity,
  title : T,
) -> Unit {
  m_activity__set_title.invoke_void_obj(self.0, title.to_char_sequence())
}

///|
let m_activity__set_title_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"setTitleColor", b"(I)V", false,
)

///|
/// Change the color of the title associated with this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setTitleColor(int)>
pub fn Activity::set_title_color(self : Activity, text_color : Int32) -> Unit {
  m_activity__set_title_color.invoke_void_i32(self.0, text_color)
}

///|
let m_activity__set_title_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"setTitle", b"(I)V", false,
)

///|
/// Change the title associated with this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setTitle(int)>
pub fn Activity::set_title_int(self : Activity, title_id : Int32) -> Unit {
  m_activity__set_title_int.invoke_void_i32(self.0, title_id)
}

///|
let m_activity__set_translucent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"setTranslucent", b"(Z)Z", false,
)

///|
/// Convert an activity, which particularly with `android.R.attr#windowIsTranslucent` or `android.R.attr#windowIsFloating` attribute, to a fullscreen opaque activity, or convert it from
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setTranslucent(boolean)>
pub fn Activity::set_translucent(
  self : Activity,
  translucent : Bool,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_activity__set_translucent.borrow_args(1)
  args.set_bool(0, translucent)
  let value = m_activity__set_translucent.invoke_bool(self.0, args)
  m_activity__set_translucent.release_args()
  value
}

///|
pub fn Activity::set_translucent_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_activity__set_turn_screen_on : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"setTurnScreenOn", b"(Z)V", false,
)

///|
/// Specifies whether the screen should be turned on when the `Activity` is resumed.
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#setTurnScreenOn(boolean)>
pub fn Activity::set_turn_screen_on(
  self : Activity,
  turn_screen_on : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  m_activity__set_turn_screen_on.invoke_void_bool(self.0, turn_screen_on)
}

///|
pub fn Activity::set_turn_screen_on_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_activity__set_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"setVisible", b"(Z)V", false,
)

///|
/// Control whether this activity's main window is visible.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setVisible(boolean)>
pub fn Activity::set_visible(self : Activity, visible : Bool) -> Unit {
  m_activity__set_visible.invoke_void_bool(self.0, visible)
}

///|
let m_activity__set_volume_control_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"setVolumeControlStream", b"(I)V", false,
)

///|
/// Suggests an audio stream whose volume should be changed by the hardware volume controls.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setVolumeControlStream(int)>
pub fn Activity::set_volume_control_stream(
  self : Activity,
  stream_type : Int32,
) -> Unit {
  m_activity__set_volume_control_stream.invoke_void_i32(self.0, stream_type)
}

///|
let m_activity__set_vr_mode_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"setVrModeEnabled", b"(ZLandroid/content/ComponentName;)V",
  false,
)

///|
/// Enable or disable virtual reality (VR) mode for this Activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#setVrModeEnabled(boolean,%20android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] Activity::set_vr_mode_enabled(
  self : Activity,
  enabled : Bool,
  requested_component : T,
) -> Unit raise @JniRuntime.JniError {
  let args = m_activity__set_vr_mode_enabled.borrow_args(2)
  args.set_bool(0, enabled)
  let held1 = requested_component.as_component_name().as_jobject()
  args.set_obj(1, held1)
  m_activity__set_vr_mode_enabled.invoke_void(self.0, args)
  m_activity__set_vr_mode_enabled.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

///|
let m_activity__should_dock_big_overlays : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"shouldDockBigOverlays", b"()Z", false,
)

///|
/// Returns whether big overlays should be docked next to the activity as set by `#setShouldDockBigOverlays`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#shouldDockBigOverlays()>
pub fn Activity::should_dock_big_overlays(
  self : Activity,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_activity__should_dock_big_overlays.invoke_bool_0(self.0)
  value
}

///|
pub fn Activity::should_dock_big_overlays_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_activity__should_show_request_permission_rationale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"shouldShowRequestPermissionRationale", b"(Ljava/lang/String;)Z",
  false,
)

///|
/// Gets whether you should show UI with rationale before requesting a permission.
/// Docs: <https://developer.android.com/reference/android/app/Activity#shouldShowRequestPermissionRationale(java.lang.String)>
pub fn Activity::should_show_request_permission_rationale(
  self : Activity,
  permission : String,
) -> Bool {
  let args = m_activity__should_show_request_permission_rationale.borrow_args(1)
  args.set_string(0, permission)
  let value = m_activity__should_show_request_permission_rationale.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_activity__should_show_request_permission_rationale.release_args()
  value
}

///|
let m_activity__should_show_request_permission_rationale_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"shouldShowRequestPermissionRationale", b"(Ljava/lang/String;I)Z",
  false,
)

///|
/// Gets whether you should show UI with rationale before requesting a permission.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#shouldShowRequestPermissionRationale(java.lang.String,%20int)>
pub fn Activity::should_show_request_permission_rationale_int(
  self : Activity,
  permission : String,
  device_id : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_activity__should_show_request_permission_rationale_int.borrow_args(
    2,
  )
  args.set_string(0, permission)
  args.set_i32(1, device_id)
  let value = m_activity__should_show_request_permission_rationale_int.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_activity__should_show_request_permission_rationale_int.release_args()
  value
}

///|
pub fn Activity::should_show_request_permission_rationale_int_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_activity__should_up_recreate_task : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"shouldUpRecreateTask", b"(Landroid/content/Intent;)Z",
  false,
)

///|
/// Returns true if the app should recreate the task when navigating 'up' from this activity by using targetIntent.
/// Docs: <https://developer.android.com/reference/android/app/Activity#shouldUpRecreateTask(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] Activity::should_up_recreate_task(
  self : Activity,
  target_intent : T,
) -> Bool {
  let value = m_activity__should_up_recreate_task.invoke_bool_obj(
    self.0,
    target_intent.as_intent().as_jobject(),
  )
  value
}

///|
let m_activity__show_assist : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"showAssist", b"(Landroid/os/Bundle;)Z", false,
)

///|
/// Ask to have the current assistant shown to the user.
/// Docs: <https://developer.android.com/reference/android/app/Activity#showAssist(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Activity::show_assist(
  self : Activity,
  args_ : T,
) -> Bool {
  let value = m_activity__show_assist.invoke_bool_obj(
    self.0,
    args_.as_bundle().as_jobject(),
  )
  value
}

///|
let m_activity__show_dialog : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"showDialog", b"(I)V", false,
)

///|
/// Simple version of `#showDialog(int, Bundle)` that does not take any arguments.
/// Docs: <https://developer.android.com/reference/android/app/Activity#showDialog(int)>
pub fn Activity::show_dialog(self : Activity, id : Int32) -> Unit {
  m_activity__show_dialog.invoke_void_i32(self.0, id)
}

///|
let m_activity__show_dialog_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"showDialog", b"(ILandroid/os/Bundle;)Z", false,
)

///|
/// Show a dialog managed by this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#showDialog(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Activity::show_dialog_bundle(
  self : Activity,
  id : Int32,
  args_ : T,
) -> Bool {
  let args = m_activity__show_dialog_bundle.borrow_args(2)
  args.set_i32(0, id)
  let held1 = args_.as_bundle().as_jobject()
  args.set_obj(1, held1)
  let value = m_activity__show_dialog_bundle.invoke_bool(self.0, args)
  m_activity__show_dialog_bundle.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_activity__show_lock_task_escape_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"showLockTaskEscapeMessage", b"()V", false,
)

///|
/// Shows the user the system defined message for telling the user how to exit lock task mode.
/// Docs: <https://developer.android.com/reference/android/app/Activity#showLockTaskEscapeMessage()>
pub fn Activity::show_lock_task_escape_message(self : Activity) -> Unit {
  m_activity__show_lock_task_escape_message.invoke_void_0(self.0)
}

///|
let m_activity__splash_screen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"getSplashScreen", b"()Landroid/window/SplashScreen;",
  false,
)

///|
/// Get the interface that activity use to talk to the splash screen.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#getSplashScreen()>
pub fn Activity::splash_screen(
  self : Activity,
) -> @AndroidWindow.SplashScreen raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_activity__splash_screen.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidWindow.SplashScreen::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidWindow.SplashScreen::from_jobject(obj)
  }
}

///|
pub fn Activity::splash_screen_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_activity__start_action_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"startActionMode", b"(Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode;",
  false,
)

///|
/// Start an action mode of the default type `ActionMode#TYPE_PRIMARY`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActionMode(android.view.ActionMode.Callback)>
pub fn[T : @AndroidView.IsActionMode_Callback] Activity::start_action_mode(
  self : Activity,
  callback : T,
) -> @AndroidView.ActionMode? {
  let value = m_activity__start_action_mode.invoke_obj_obj(
    self.0,
    callback.as_action_mode_callback().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.ActionMode::from_jobject(obj))
  }
}

///|
let m_activity__start_action_mode_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"startActionMode", b"(Landroid/view/ActionMode$Callback;I)Landroid/view/ActionMode;",
  false,
)

///|
/// Start an action mode of the given type.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActionMode(android.view.ActionMode.Callback,%20int)>
pub fn[T : @AndroidView.IsActionMode_Callback] Activity::start_action_mode_int(
  self : Activity,
  callback : T,
  type_ : Int32,
) -> @AndroidView.ActionMode? {
  let args = m_activity__start_action_mode_int.borrow_args(2)
  let held0 = callback.as_action_mode_callback().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, type_)
  let value = m_activity__start_action_mode_int.invoke_obj(self.0, args)
  m_activity__start_action_mode_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.ActionMode::from_jobject(obj))
  }
}

///|
let m_activity__start_activities : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"startActivities", b"([Landroid/content/Intent;)V", false,
)

///|
/// Same as `#startActivities(Intent[], Bundle)` with no options specified.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActivities(android.content.Intent[])>
pub fn Activity::start_activities(
  self : Activity,
  intents : @JniRuntime.JObjectArray[@AndroidContent.Intent],
) -> Unit {
  m_activity__start_activities.invoke_void_obj(self.0, intents.as_jobject())
}

///|
let m_activity__start_activities_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"startActivities", b"([Landroid/content/Intent;Landroid/os/Bundle;)V",
  false,
)

///|
/// Launch a new activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActivities(android.content.Intent[],%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Activity::start_activities_bundle(
  self : Activity,
  intents : @JniRuntime.JObjectArray[@AndroidContent.Intent],
  options : T?,
) -> Unit {
  let held1 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_activity__start_activities_bundle.invoke_void_obj_obj(
    self.0,
    intents.as_jobject(),
    held1,
  )
}

///|
let m_activity__start_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"startActivity", b"(Landroid/content/Intent;)V", false,
)

///|
/// Same as `#startActivity(Intent, Bundle)` with no options specified.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActivity(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] Activity::start_activity(
  self : Activity,
  intent : T,
) -> Unit {
  m_activity__start_activity.invoke_void_obj(
    self.0,
    intent.as_intent().as_jobject(),
  )
}

///|
let m_activity__start_activity_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"startActivity", b"(Landroid/content/Intent;Landroid/os/Bundle;)V",
  false,
)

///|
/// Launch a new activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActivity(android.content.Intent,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsBundle] Activity::start_activity_bundle(
  self : Activity,
  intent : T0,
  options : T1?,
) -> Unit {
  let held1 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_activity__start_activity_bundle.invoke_void_obj_obj(
    self.0,
    intent.as_intent().as_jobject(),
    held1,
  )
}

///|
let m_activity__start_activity_for_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"startActivityForResult", b"(Landroid/content/Intent;I)V",
  false,
)

///|
/// Same as calling `#startActivityForResult(Intent, int, Bundle)` with no options.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActivityForResult(android.content.Intent,%20int)>
pub fn[T : @AndroidContent.IsIntent] Activity::start_activity_for_result(
  self : Activity,
  intent : T,
  request_code : Int32,
) -> Unit {
  m_activity__start_activity_for_result.invoke_void_obj_i32(
    self.0,
    intent.as_intent().as_jobject(),
    request_code,
  )
}

///|
let m_activity__start_activity_for_result_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"startActivityForResult", b"(Landroid/content/Intent;ILandroid/os/Bundle;)V",
  false,
)

///|
/// Launch an activity for which you would like a result when it finished.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActivityForResult(android.content.Intent,%20int,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @AndroidOs.IsBundle] Activity::start_activity_for_result_bundle(
  self : Activity,
  intent : T0,
  request_code : Int32,
  options : T2?,
) -> Unit {
  let args = m_activity__start_activity_for_result_bundle.borrow_args(3)
  let held0 = intent.as_intent().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, request_code)
  let held2 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  m_activity__start_activity_for_result_bundle.invoke_void(self.0, args)
  m_activity__start_activity_for_result_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_activity__start_activity_from_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"startActivityFromChild", b"(Landroid/app/Activity;Landroid/content/Intent;I)V",
  false,
)

///|
/// Same as calling `#startActivityFromChild(Activity, Intent, int, Bundle)` with no options.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActivityFromChild(android.app.Activity,%20android.content.Intent,%20int)>
pub fn[T0 : IsActivity, T1 : @AndroidContent.IsIntent] Activity::start_activity_from_child(
  self : Activity,
  child : T0,
  intent : T1,
  request_code : Int32,
) -> Unit {
  let args = m_activity__start_activity_from_child.borrow_args(3)
  let held0 = child.as_activity().as_jobject()
  args.set_obj(0, held0)
  let held1 = intent.as_intent().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, request_code)
  m_activity__start_activity_from_child.invoke_void(self.0, args)
  m_activity__start_activity_from_child.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_activity__start_activity_from_child_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"startActivityFromChild", b"(Landroid/app/Activity;Landroid/content/Intent;ILandroid/os/Bundle;)V",
  false,
)

///|
/// This is called when a child activity of this one calls its `#startActivity` or `#startActivityForResult` method.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActivityFromChild(android.app.Activity,%20android.content.Intent,%20int,%20android.os.Bundle)>
pub fn[T0 : IsActivity, T1 : @AndroidContent.IsIntent, T3 : @AndroidOs.IsBundle] Activity::start_activity_from_child_bundle(
  self : Activity,
  child : T0,
  intent : T1,
  request_code : Int32,
  options : T3?,
) -> Unit {
  let args = m_activity__start_activity_from_child_bundle.borrow_args(4)
  let held0 = child.as_activity().as_jobject()
  args.set_obj(0, held0)
  let held1 = intent.as_intent().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, request_code)
  let held3 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(3, held3)
  m_activity__start_activity_from_child_bundle.invoke_void(self.0, args)
  m_activity__start_activity_from_child_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
}

///|
let m_activity__start_activity_from_fragment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"startActivityFromFragment", b"(Landroid/app/Fragment;Landroid/content/Intent;I)V",
  false,
)

///|
/// Same as calling `#startActivityFromFragment(Fragment, Intent, int, Bundle)` with no options.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActivityFromFragment(android.app.Fragment,%20android.content.Intent,%20int)>
pub fn[T0 : IsFragment, T1 : @AndroidContent.IsIntent] Activity::start_activity_from_fragment(
  self : Activity,
  fragment : T0,
  intent : T1,
  request_code : Int32,
) -> Unit {
  let args = m_activity__start_activity_from_fragment.borrow_args(3)
  let held0 = fragment.as_fragment().as_jobject()
  args.set_obj(0, held0)
  let held1 = intent.as_intent().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, request_code)
  m_activity__start_activity_from_fragment.invoke_void(self.0, args)
  m_activity__start_activity_from_fragment.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_activity__start_activity_from_fragment_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"startActivityFromFragment", b"(Landroid/app/Fragment;Landroid/content/Intent;ILandroid/os/Bundle;)V",
  false,
)

///|
/// This is called when a Fragment in this activity calls its `Fragment#startActivity` or `Fragment#startActivityForResult` method.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActivityFromFragment(android.app.Fragment,%20android.content.Intent,%20int,%20android.os.Bundle)>
pub fn[T0 : IsFragment, T1 : @AndroidContent.IsIntent, T3 : @AndroidOs.IsBundle] Activity::start_activity_from_fragment_bundle(
  self : Activity,
  fragment : T0,
  intent : T1,
  request_code : Int32,
  options : T3?,
) -> Unit {
  let args = m_activity__start_activity_from_fragment_bundle.borrow_args(4)
  let held0 = fragment.as_fragment().as_jobject()
  args.set_obj(0, held0)
  let held1 = intent.as_intent().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, request_code)
  let held3 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(3, held3)
  m_activity__start_activity_from_fragment_bundle.invoke_void(self.0, args)
  m_activity__start_activity_from_fragment_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
}

///|
let m_activity__start_activity_if_needed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"startActivityIfNeeded", b"(Landroid/content/Intent;I)Z",
  false,
)

///|
/// Same as calling `#startActivityIfNeeded(Intent, int, Bundle)` with no options.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActivityIfNeeded(android.content.Intent,%20int)>
pub fn[T : @AndroidContent.IsIntent] Activity::start_activity_if_needed(
  self : Activity,
  intent : T,
  request_code : Int32,
) -> Bool {
  let args = m_activity__start_activity_if_needed.borrow_args(2)
  let held0 = intent.as_intent().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, request_code)
  let value = m_activity__start_activity_if_needed.invoke_bool(self.0, args)
  m_activity__start_activity_if_needed.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_activity__start_activity_if_needed_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"startActivityIfNeeded", b"(Landroid/content/Intent;ILandroid/os/Bundle;)Z",
  false,
)

///|
/// A special variation to launch an activity only if a new activity instance is needed to handle the given Intent.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startActivityIfNeeded(android.content.Intent,%20int,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @AndroidOs.IsBundle] Activity::start_activity_if_needed_bundle(
  self : Activity,
  intent : T0,
  request_code : Int32,
  options : T2?,
) -> Bool {
  let args = m_activity__start_activity_if_needed_bundle.borrow_args(3)
  let held0 = intent.as_intent().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, request_code)
  let held2 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_activity__start_activity_if_needed_bundle.invoke_bool(
    self.0,
    args,
  )
  m_activity__start_activity_if_needed_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_activity__start_intent_sender : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"startIntentSender", b"(Landroid/content/IntentSender;Landroid/content/Intent;III)V",
  false,
)

///|
/// Same as calling `#startIntentSender(IntentSender, Intent, int, int, int, Bundle)` with no options.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startIntentSender(android.content.IntentSender,%20android.content.Intent,%20int,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsIntentSender, T1 : @AndroidContent.IsIntent] Activity::start_intent_sender(
  self : Activity,
  intent : T0,
  fill_in_intent : T1?,
  flags_mask : Int32,
  flags_values : Int32,
  extra_flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  let args = m_activity__start_intent_sender.borrow_args(5)
  let held0 = intent.as_intent_sender().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fill_in_intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, flags_mask)
  args.set_i32(3, flags_values)
  args.set_i32(4, extra_flags)
  m_activity__start_intent_sender.invoke_void(self.0, args)
  m_activity__start_intent_sender.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

///|
let m_activity__start_intent_sender_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"startIntentSender", b"(Landroid/content/IntentSender;Landroid/content/Intent;IIILandroid/os/Bundle;)V",
  false,
)

///|
/// Like `#startActivity(Intent, Bundle)`, but taking a IntentSender to start; see `#startIntentSenderForResult(IntentSender, int, Intent, int, int, int, Bundle)` for more information.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startIntentSender(android.content.IntentSender,%20android.content.Intent,%20int,%20int,%20int,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntentSender,
  T1 : @AndroidContent.IsIntent,
  T5 : @AndroidOs.IsBundle,
] Activity::start_intent_sender_bundle(
  self : Activity,
  intent : T0,
  fill_in_intent : T1?,
  flags_mask : Int32,
  flags_values : Int32,
  extra_flags : Int32,
  options : T5?,
) -> Unit raise @JniRuntime.JniError {
  let args = m_activity__start_intent_sender_bundle.borrow_args(6)
  let held0 = intent.as_intent_sender().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fill_in_intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, flags_mask)
  args.set_i32(3, flags_values)
  args.set_i32(4, extra_flags)
  let held5 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(5, held5)
  m_activity__start_intent_sender_bundle.invoke_void(self.0, args)
  m_activity__start_intent_sender_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held5)
  @JniRuntime.check_jni()
}

///|
let m_activity__start_intent_sender_for_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"startIntentSenderForResult", b"(Landroid/content/IntentSender;ILandroid/content/Intent;III)V",
  false,
)

///|
/// Same as calling `#startIntentSenderForResult(IntentSender, int,` Intent, int, int, int, Bundle)} with no options.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startIntentSenderForResult(android.content.IntentSender,%20int,%20android.content.Intent,%20int,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsIntentSender, T2 : @AndroidContent.IsIntent] Activity::start_intent_sender_for_result(
  self : Activity,
  intent : T0,
  request_code : Int32,
  fill_in_intent : T2?,
  flags_mask : Int32,
  flags_values : Int32,
  extra_flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  let args = m_activity__start_intent_sender_for_result.borrow_args(6)
  let held0 = intent.as_intent_sender().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, request_code)
  let held2 = match fill_in_intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  args.set_obj(2, held2)
  args.set_i32(3, flags_mask)
  args.set_i32(4, flags_values)
  args.set_i32(5, extra_flags)
  m_activity__start_intent_sender_for_result.invoke_void(self.0, args)
  m_activity__start_intent_sender_for_result.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
let m_activity__start_intent_sender_for_result_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"startIntentSenderForResult", b"(Landroid/content/IntentSender;ILandroid/content/Intent;IIILandroid/os/Bundle;)V",
  false,
)

///|
/// Like `#startActivityForResult(Intent, int)`, but allowing you to use a IntentSender to describe the activity to be started.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startIntentSenderForResult(android.content.IntentSender,%20int,%20android.content.Intent,%20int,%20int,%20int,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntentSender,
  T2 : @AndroidContent.IsIntent,
  T6 : @AndroidOs.IsBundle,
] Activity::start_intent_sender_for_result_bundle(
  self : Activity,
  intent : T0,
  request_code : Int32,
  fill_in_intent : T2?,
  flags_mask : Int32,
  flags_values : Int32,
  extra_flags : Int32,
  options : T6?,
) -> Unit raise @JniRuntime.JniError {
  let args = m_activity__start_intent_sender_for_result_bundle.borrow_args(7)
  let held0 = intent.as_intent_sender().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, request_code)
  let held2 = match fill_in_intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  args.set_obj(2, held2)
  args.set_i32(3, flags_mask)
  args.set_i32(4, flags_values)
  args.set_i32(5, extra_flags)
  let held6 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(6, held6)
  m_activity__start_intent_sender_for_result_bundle.invoke_void(self.0, args)
  m_activity__start_intent_sender_for_result_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held6)
  @JniRuntime.check_jni()
}

///|
let m_activity__start_intent_sender_from_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"startIntentSenderFromChild", b"(Landroid/app/Activity;Landroid/content/IntentSender;ILandroid/content/Intent;III)V",
  false,
)

///|
/// Same as calling `#startIntentSenderFromChild(Activity, IntentSender,` int, Intent, int, int, int, Bundle)} with no options.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startIntentSenderFromChild(android.app.Activity,%20android.content.IntentSender,%20int,%20android.content.Intent,%20int,%20int,%20int)>
pub fn[
  T0 : IsActivity,
  T1 : @AndroidContent.IsIntentSender,
  T3 : @AndroidContent.IsIntent,
] Activity::start_intent_sender_from_child(
  self : Activity,
  child : T0,
  intent : T1,
  request_code : Int32,
  fill_in_intent : T3,
  flags_mask : Int32,
  flags_values : Int32,
  extra_flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  let args = m_activity__start_intent_sender_from_child.borrow_args(7)
  let held0 = child.as_activity().as_jobject()
  args.set_obj(0, held0)
  let held1 = intent.as_intent_sender().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, request_code)
  let held3 = fill_in_intent.as_intent().as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, flags_mask)
  args.set_i32(5, flags_values)
  args.set_i32(6, extra_flags)
  m_activity__start_intent_sender_from_child.invoke_void(self.0, args)
  m_activity__start_intent_sender_from_child.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
}

///|
let m_activity__start_intent_sender_from_child_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"startIntentSenderFromChild", b"(Landroid/app/Activity;Landroid/content/IntentSender;ILandroid/content/Intent;IIILandroid/os/Bundle;)V",
  false,
)

///|
/// Like `#startActivityFromChild(Activity, Intent, int)`, but taking a IntentSender; see `#startIntentSenderForResult(IntentSender, int, Intent, int, int, int)` for more information.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startIntentSenderFromChild(android.app.Activity,%20android.content.IntentSender,%20int,%20android.content.Intent,%20int,%20int,%20int,%20android.os.Bundle)>
pub fn[
  T0 : IsActivity,
  T1 : @AndroidContent.IsIntentSender,
  T3 : @AndroidContent.IsIntent,
  T7 : @AndroidOs.IsBundle,
] Activity::start_intent_sender_from_child_bundle(
  self : Activity,
  child : T0,
  intent : T1,
  request_code : Int32,
  fill_in_intent : T3,
  flags_mask : Int32,
  flags_values : Int32,
  extra_flags : Int32,
  options : T7?,
) -> Unit raise @JniRuntime.JniError {
  let args = m_activity__start_intent_sender_from_child_bundle.borrow_args(8)
  let held0 = child.as_activity().as_jobject()
  args.set_obj(0, held0)
  let held1 = intent.as_intent_sender().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, request_code)
  let held3 = fill_in_intent.as_intent().as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, flags_mask)
  args.set_i32(5, flags_values)
  args.set_i32(6, extra_flags)
  let held7 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(7, held7)
  m_activity__start_intent_sender_from_child_bundle.invoke_void(self.0, args)
  m_activity__start_intent_sender_from_child_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held7)
  @JniRuntime.check_jni()
}

///|
let m_activity__start_local_voice_interaction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"startLocalVoiceInteraction", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Starts a local voice interaction session.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startLocalVoiceInteraction(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Activity::start_local_voice_interaction(
  self : Activity,
  private_options : T,
) -> Unit {
  m_activity__start_local_voice_interaction.invoke_void_obj(
    self.0,
    private_options.as_bundle().as_jobject(),
  )
}

///|
let m_activity__start_lock_task : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"startLockTask", b"()V", false,
)

///|
/// Request to put this activity in a mode where the user is locked to a restricted set of applications.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startLockTask()>
pub fn Activity::start_lock_task(self : Activity) -> Unit {
  m_activity__start_lock_task.invoke_void_0(self.0)
}

///|
let m_activity__start_managing_cursor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"startManagingCursor", b"(Landroid/database/Cursor;)V",
  false,
)

///|
/// This method allows the activity to take care of managing the given `Cursor`'s lifecycle for you based on the activity's lifecycle.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startManagingCursor(android.database.Cursor)>
pub fn[T : @AndroidDatabase.IsCursor] Activity::start_managing_cursor(
  self : Activity,
  c : T,
) -> Unit {
  m_activity__start_managing_cursor.invoke_void_obj(
    self.0,
    c.as_cursor().as_jobject(),
  )
}

///|
let m_activity__start_next_matching_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"startNextMatchingActivity", b"(Landroid/content/Intent;)Z",
  false,
)

///|
/// Same as calling `#startNextMatchingActivity(Intent, Bundle)` with no options.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startNextMatchingActivity(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] Activity::start_next_matching_activity(
  self : Activity,
  intent : T,
) -> Bool {
  let value = m_activity__start_next_matching_activity.invoke_bool_obj(
    self.0,
    intent.as_intent().as_jobject(),
  )
  value
}

///|
let m_activity__start_next_matching_activity_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"startNextMatchingActivity", b"(Landroid/content/Intent;Landroid/os/Bundle;)Z",
  false,
)

///|
/// Special version of starting an activity, for use when you are replacing other activity components.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startNextMatchingActivity(android.content.Intent,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsBundle] Activity::start_next_matching_activity_bundle(
  self : Activity,
  intent : T0,
  options : T1?,
) -> Bool {
  let args = m_activity__start_next_matching_activity_bundle.borrow_args(2)
  let held0 = intent.as_intent().as_jobject()
  args.set_obj(0, held0)
  let held1 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_activity__start_next_matching_activity_bundle.invoke_bool(
    self.0,
    args,
  )
  m_activity__start_next_matching_activity_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_activity__start_postponed_enter_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"startPostponedEnterTransition", b"()V", false,
)

///|
/// Begin postponed transitions after `#postponeEnterTransition()` was called.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startPostponedEnterTransition()>
pub fn Activity::start_postponed_enter_transition(self : Activity) -> Unit {
  m_activity__start_postponed_enter_transition.invoke_void_0(self.0)
}

///|
let m_activity__start_search : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"startSearch", b"(Ljava/lang/String;ZLandroid/os/Bundle;Z)V",
  false,
)

///|
/// This hook is called to launch the search UI.
/// Docs: <https://developer.android.com/reference/android/app/Activity#startSearch(java.lang.String,%20boolean,%20android.os.Bundle,%20boolean)>
pub fn[T : @AndroidOs.IsBundle] Activity::start_search(
  self : Activity,
  initial_query : String?,
  select_initial_query : Bool,
  app_search_data : T?,
  global_search : Bool,
) -> Unit {
  let args = m_activity__start_search.borrow_args(4)
  args.set_string_opt(0, initial_query)
  args.set_bool(1, select_initial_query)
  let held2 = match app_search_data {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  args.set_bool(3, global_search)
  m_activity__start_search.invoke_void(self.0, args)
  args.drop_locals()
  m_activity__start_search.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_activity__stop_local_voice_interaction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"stopLocalVoiceInteraction", b"()V", false,
)

///|
/// Request to terminate the current voice interaction that was previously started using `#startLocalVoiceInteraction(Bundle)`.
/// Docs: <https://developer.android.com/reference/android/app/Activity#stopLocalVoiceInteraction()>
pub fn Activity::stop_local_voice_interaction(self : Activity) -> Unit {
  m_activity__stop_local_voice_interaction.invoke_void_0(self.0)
}

///|
let m_activity__stop_lock_task : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"stopLockTask", b"()V", false,
)

///|
/// Stop the current task from being locked.
/// Docs: <https://developer.android.com/reference/android/app/Activity#stopLockTask()>
pub fn Activity::stop_lock_task(self : Activity) -> Unit {
  m_activity__stop_lock_task.invoke_void_0(self.0)
}

///|
let m_activity__stop_managing_cursor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"stopManagingCursor", b"(Landroid/database/Cursor;)V",
  false,
)

///|
/// Given a Cursor that was previously given to `#startManagingCursor`, stop the activity's management of that cursor.
/// Docs: <https://developer.android.com/reference/android/app/Activity#stopManagingCursor(android.database.Cursor)>
pub fn[T : @AndroidDatabase.IsCursor] Activity::stop_managing_cursor(
  self : Activity,
  c : T,
) -> Unit {
  m_activity__stop_managing_cursor.invoke_void_obj(
    self.0,
    c.as_cursor().as_jobject(),
  )
}

///|
let m_activity__take_key_events : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"takeKeyEvents", b"(Z)V", false,
)

///|
/// Request that key events come to this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#takeKeyEvents(boolean)>
pub fn Activity::take_key_events(self : Activity, get : Bool) -> Unit {
  m_activity__take_key_events.invoke_void_bool(self.0, get)
}

///|
let m_activity__task_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"getTaskId", b"()I", false,
)

///|
/// Return the identifier of the task this activity is in.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getTaskId()>
pub fn Activity::task_id(self : Activity) -> Int32 {
  let value = m_activity__task_id.invoke_i32_0(self.0)
  value
}

///|
let m_activity__title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"getTitle", b"()Ljava/lang/CharSequence;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#getTitle()>
pub fn Activity::title(self : Activity) -> @JavaLang.CharSequence? {
  let value = m_activity__title.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_activity__title_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"getTitleColor", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#getTitleColor()>
pub fn Activity::title_color(self : Activity) -> Int32 {
  let value = m_activity__title_color.invoke_i32_0(self.0)
  value
}

///|
let m_activity__trigger_search : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"triggerSearch", b"(Ljava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Similar to `#startSearch`, but actually fires off the search query after invoking the search dialog.
/// Docs: <https://developer.android.com/reference/android/app/Activity#triggerSearch(java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Activity::trigger_search(
  self : Activity,
  query : String,
  app_search_data : T?,
) -> Unit {
  let args = m_activity__trigger_search.borrow_args(2)
  args.set_string(0, query)
  let held1 = match app_search_data {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(1, held1)
  m_activity__trigger_search.invoke_void(self.0, args)
  args.drop_locals()
  m_activity__trigger_search.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_activity__unregister_activity_lifecycle_callbacks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"unregisterActivityLifecycleCallbacks", b"(Landroid/app/Application$ActivityLifecycleCallbacks;)V",
  false,
)

///|
/// Unregister an `Application.ActivityLifecycleCallbacks` previously registered with `#registerActivityLifecycleCallbacks`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#unregisterActivityLifecycleCallbacks(android.app.Application.ActivityLifecycleCallbacks)>
pub fn[T : IsApplication_ActivityLifecycleCallbacks] Activity::unregister_activity_lifecycle_callbacks(
  self : Activity,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_activity__unregister_activity_lifecycle_callbacks.invoke_void_obj(
    self.0,
    callback.as_application_activity_lifecycle_callbacks().as_jobject(),
  )
}

///|
pub fn Activity::unregister_activity_lifecycle_callbacks_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_activity__unregister_component_callbacks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"unregisterComponentCallbacks", b"(Landroid/content/ComponentCallbacks;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Activity#unregisterComponentCallbacks(android.content.ComponentCallbacks)>
pub fn[T : @AndroidContent.IsComponentCallbacks] Activity::unregister_component_callbacks(
  self : Activity,
  callback : T,
) -> Unit {
  m_activity__unregister_component_callbacks.invoke_void_obj(
    self.0,
    callback.as_component_callbacks().as_jobject(),
  )
}

///|
let m_activity__unregister_for_context_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"unregisterForContextMenu", b"(Landroid/view/View;)V",
  false,
)

///|
/// Prevents a context menu to be shown for the given view.
/// Docs: <https://developer.android.com/reference/android/app/Activity#unregisterForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] Activity::unregister_for_context_menu(
  self : Activity,
  view : T,
) -> Unit {
  m_activity__unregister_for_context_menu.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_activity__unregister_screen_capture_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"unregisterScreenCaptureCallback", b"(Landroid/app/Activity$ScreenCaptureCallback;)V",
  false,
)

///|
/// Unregisters a screen capture callback for this surface.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Activity#unregisterScreenCaptureCallback(android.app.Activity.ScreenCaptureCallback)>
pub fn[T : IsActivity_ScreenCaptureCallback] Activity::unregister_screen_capture_callback(
  self : Activity,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_activity__unregister_screen_capture_callback.invoke_void_obj(
    self.0,
    callback.as_activity_screen_capture_callback().as_jobject(),
  )
}

///|
pub fn Activity::unregister_screen_capture_callback_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_activity__voice_interactor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"getVoiceInteractor", b"()Landroid/app/VoiceInteractor;",
  false,
)

///|
/// Retrieve the active `VoiceInteractor` that the user is going through to interact with this activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getVoiceInteractor()>
pub fn Activity::voice_interactor(self : Activity) -> VoiceInteractor? {
  let value = m_activity__voice_interactor.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(VoiceInteractor::from_jobject(obj))
  }
}

///|
let m_activity__volume_control_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"getVolumeControlStream", b"()I", false,
)

///|
/// Gets the suggested audio stream whose volume should be changed by the hardware volume controls.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getVolumeControlStream()>
pub fn Activity::volume_control_stream(self : Activity) -> Int32 {
  let value = m_activity__volume_control_stream.invoke_i32_0(self.0)
  value
}

///|
let m_activity__window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"getWindow", b"()Landroid/view/Window;", false,
)

///|
/// Retrieve the current `android.view.Window` for the activity.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getWindow()>
pub fn Activity::window(self : Activity) -> @AndroidView.Window {
  let value = m_activity__window.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidView.Window::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidView.Window::from_jobject(obj)
  }
}

///|
let m_activity__window_manager : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Activity", b"getWindowManager", b"()Landroid/view/WindowManager;",
  false,
)

///|
/// Retrieve the window manager for showing custom windows.
/// Docs: <https://developer.android.com/reference/android/app/Activity#getWindowManager()>
pub fn Activity::window_manager(self : Activity) -> @AndroidView.WindowManager {
  let value = m_activity__window_manager.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidView.WindowManager::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidView.WindowManager::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Activity::cast(obj : T) -> Activity? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Call to set an "override configuration" on this context -- this is a configuration that replies one or more values of the standard configuration that is applied to the context.
/// Docs: <https://developer.android.com/reference/android/view/ContextThemeWrapper#applyOverrideConfiguration(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] Activity::apply_override_configuration(
  self : Activity,
  override_configuration : T,
) -> Unit {
  self
  .as_context_theme_wrapper()
  .apply_override_configuration(override_configuration)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ContextThemeWrapper#getAssets()>
pub fn Activity::assets(self : Activity) -> @AndroidContentRes.AssetManager {
  self.as_context_theme_wrapper().assets()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ContextThemeWrapper#getResources()>
pub fn Activity::resources(self : Activity) -> @AndroidContentRes.Resources {
  self.as_context_theme_wrapper().resources()
}

///|
/// Set the configure the current theme.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ContextThemeWrapper#setTheme(android.content.res.Resources.Theme)>
pub fn[T : @AndroidContentRes.IsResources_Theme] Activity::set_theme_theme(
  self : Activity,
  theme : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_theme_wrapper().set_theme_theme(theme)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ContextThemeWrapper#getTheme()>
pub fn Activity::theme(self : Activity) -> @AndroidContentRes.Resources_Theme {
  self.as_context_theme_wrapper().theme()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getBaseContext()>
pub fn Activity::base_context(self : Activity) -> @AndroidContent.Context? {
  self.as_context_wrapper().base_context()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getContentResolver()>
pub fn Activity::content_resolver(
  self : Activity,
) -> @AndroidContent.ContentResolver {
  self.as_context_wrapper().content_resolver()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getMainLooper()>
pub fn Activity::main_looper(self : Activity) -> @AndroidOs.Looper {
  self.as_context_wrapper().main_looper()
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getMainExecutor()>
pub fn Activity::main_executor(
  self : Activity,
) -> @JavaUtilConcurrent.Executor? raise @JniRuntime.JniError {
  self.as_context_wrapper().main_executor()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getApplicationContext()>
pub fn Activity::application_context(
  self : Activity,
) -> @AndroidContent.Context {
  self.as_context_wrapper().application_context()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getClassLoader()>
pub fn Activity::class_loader(self : Activity) -> @JavaLang.ClassLoader {
  self.as_context_wrapper().class_loader()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getPackageName()>
pub fn Activity::package_name(self : Activity) -> String {
  self.as_context_wrapper().package_name()
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getOpPackageName()>
pub fn Activity::op_package_name(
  self : Activity,
) -> String? raise @JniRuntime.JniError {
  self.as_context_wrapper().op_package_name()
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getAttributionTag()>
pub fn Activity::attribution_tag(
  self : Activity,
) -> String? raise @JniRuntime.JniError {
  self.as_context_wrapper().attribution_tag()
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getParams()>
pub fn Activity::params(
  self : Activity,
) -> @AndroidContent.ContextParams? raise @JniRuntime.JniError {
  self.as_context_wrapper().params()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getPackageResourcePath()>
pub fn Activity::package_resource_path(self : Activity) -> String? {
  self.as_context_wrapper().package_resource_path()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getPackageCodePath()>
pub fn Activity::package_code_path(self : Activity) -> String? {
  self.as_context_wrapper().package_code_path()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getSharedPreferences(java.lang.String,%20int)>
pub fn Activity::get_shared_preferences(
  self : Activity,
  name : String,
  mode : Int32,
) -> @AndroidContent.SharedPreferences {
  self.as_context_wrapper().get_shared_preferences(name, mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#moveSharedPreferencesFrom(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] Activity::move_shared_preferences_from(
  self : Activity,
  source_context : T,
  name : String,
) -> Bool {
  self.as_context_wrapper().move_shared_preferences_from(source_context, name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#deleteSharedPreferences(java.lang.String)>
pub fn Activity::delete_shared_preferences(
  self : Activity,
  name : String,
) -> Bool {
  self.as_context_wrapper().delete_shared_preferences(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#openFileInput(java.lang.String)>
pub fn Activity::open_file_input(
  self : Activity,
  name : String,
) -> @JavaIo.FileInputStream? raise @JniRuntime.JniError {
  self.as_context_wrapper().open_file_input(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#openFileOutput(java.lang.String,%20int)>
pub fn Activity::open_file_output(
  self : Activity,
  name : String,
  mode : Int32,
) -> @JavaIo.FileOutputStream? raise @JniRuntime.JniError {
  self.as_context_wrapper().open_file_output(name, mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#deleteFile(java.lang.String)>
pub fn Activity::delete_file(self : Activity, name : String) -> Bool {
  self.as_context_wrapper().delete_file(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getFileStreamPath(java.lang.String)>
pub fn Activity::get_file_stream_path(
  self : Activity,
  name : String,
) -> @JavaIo.File? {
  self.as_context_wrapper().get_file_stream_path(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#fileList()>
pub fn Activity::file_list(
  self : Activity,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_context_wrapper().file_list()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDataDir()>
pub fn Activity::data_dir(self : Activity) -> @JavaIo.File? {
  self.as_context_wrapper().data_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getFilesDir()>
pub fn Activity::files_dir(self : Activity) -> @JavaIo.File {
  self.as_context_wrapper().files_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getNoBackupFilesDir()>
pub fn Activity::no_backup_files_dir(self : Activity) -> @JavaIo.File? {
  self.as_context_wrapper().no_backup_files_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalFilesDir(java.lang.String)>
pub fn Activity::get_external_files_dir(
  self : Activity,
  type_ : String?,
) -> @JavaIo.File? {
  self.as_context_wrapper().get_external_files_dir(type_)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalFilesDirs(java.lang.String)>
pub fn Activity::get_external_files_dirs(
  self : Activity,
  type_ : String,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  self.as_context_wrapper().get_external_files_dirs(type_)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getObbDir()>
pub fn Activity::obb_dir(self : Activity) -> @JavaIo.File? {
  self.as_context_wrapper().obb_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getObbDirs()>
pub fn Activity::obb_dirs(
  self : Activity,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  self.as_context_wrapper().obb_dirs()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getCacheDir()>
pub fn Activity::cache_dir(self : Activity) -> @JavaIo.File {
  self.as_context_wrapper().cache_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getCodeCacheDir()>
pub fn Activity::code_cache_dir(self : Activity) -> @JavaIo.File? {
  self.as_context_wrapper().code_cache_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalCacheDir()>
pub fn Activity::external_cache_dir(self : Activity) -> @JavaIo.File? {
  self.as_context_wrapper().external_cache_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalCacheDirs()>
pub fn Activity::external_cache_dirs(
  self : Activity,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  self.as_context_wrapper().external_cache_dirs()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalMediaDirs()>
pub fn Activity::external_media_dirs(
  self : Activity,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  self.as_context_wrapper().external_media_dirs()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDir(java.lang.String,%20int)>
pub fn Activity::get_dir(
  self : Activity,
  name : String,
  mode : Int32,
) -> @JavaIo.File? {
  self.as_context_wrapper().get_dir(name, mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#moveDatabaseFrom(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] Activity::move_database_from(
  self : Activity,
  source_context : T,
  name : String,
) -> Bool {
  self.as_context_wrapper().move_database_from(source_context, name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#deleteDatabase(java.lang.String)>
pub fn Activity::delete_database(self : Activity, name : String) -> Bool {
  self.as_context_wrapper().delete_database(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDatabasePath(java.lang.String)>
pub fn Activity::get_database_path(
  self : Activity,
  name : String,
) -> @JavaIo.File? {
  self.as_context_wrapper().get_database_path(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#databaseList()>
pub fn Activity::database_list(
  self : Activity,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_context_wrapper().database_list()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getWallpaper()>
pub fn Activity::wallpaper(
  self : Activity,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_context_wrapper().wallpaper()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#peekWallpaper()>
pub fn Activity::peek_wallpaper(
  self : Activity,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_context_wrapper().peek_wallpaper()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getWallpaperDesiredMinimumWidth()>
pub fn Activity::wallpaper_desired_minimum_width(self : Activity) -> Int32 {
  self.as_context_wrapper().wallpaper_desired_minimum_width()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getWallpaperDesiredMinimumHeight()>
pub fn Activity::wallpaper_desired_minimum_height(self : Activity) -> Int32 {
  self.as_context_wrapper().wallpaper_desired_minimum_height()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#setWallpaper(android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] Activity::set_wallpaper(
  self : Activity,
  bitmap : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().set_wallpaper(bitmap)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#setWallpaper(java.io.InputStream)>
pub fn[T : @JavaIo.IsInputStream] Activity::set_wallpaper_input_stream(
  self : Activity,
  data : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().set_wallpaper_input_stream(data)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#clearWallpaper()>
pub fn Activity::clear_wallpaper(
  self : Activity,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().clear_wallpaper()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcast(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] Activity::send_broadcast(
  self : Activity,
  intent : T,
) -> Unit {
  self.as_context_wrapper().send_broadcast(intent)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcast(android.content.Intent,%20java.lang.String)>
pub fn[T : @AndroidContent.IsIntent] Activity::send_broadcast_string(
  self : Activity,
  intent : T,
  receiver_permission : String?,
) -> Unit {
  self.as_context_wrapper().send_broadcast_string(intent, receiver_permission)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcast(android.content.Intent,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @AndroidOs.IsBundle] Activity::send_broadcast_string_bundle(
  self : Activity,
  intent : T0,
  receiver_permission : String?,
  options : T2?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .send_broadcast_string_bundle(intent, receiver_permission, options)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20java.lang.String)>
pub fn[T : @AndroidContent.IsIntent] Activity::send_ordered_broadcast(
  self : Activity,
  intent : T,
  receiver_permission : String?,
) -> Unit {
  self.as_context_wrapper().send_ordered_broadcast(intent, receiver_permission)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @AndroidOs.IsBundle] Activity::send_ordered_broadcast_bundle(
  self : Activity,
  intent : T0,
  receiver_permission : String?,
  options : T2?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .send_ordered_broadcast_bundle(intent, receiver_permission, options)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20java.lang.String,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T2 : @AndroidContent.IsBroadcastReceiver,
  T3 : @AndroidOs.IsHandler,
  T6 : @AndroidOs.IsBundle,
] Activity::send_ordered_broadcast_broadcast_receiver_handler_int_string_bundle(
  self : Activity,
  intent : T0,
  receiver_permission : String?,
  result_receiver : T2?,
  scheduler : T3?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T6?,
) -> Unit {
  self
  .as_context_wrapper()
  .send_ordered_broadcast_broadcast_receiver_handler_int_string_bundle(
    intent, receiver_permission, result_receiver, scheduler, initial_code, initial_data,
    initial_extras,
  )
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20java.lang.String,%20android.os.Bundle,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T2 : @AndroidOs.IsBundle,
  T3 : @AndroidContent.IsBroadcastReceiver,
  T4 : @AndroidOs.IsHandler,
  T7 : @AndroidOs.IsBundle,
] Activity::send_ordered_broadcast_bundle_broadcast_receiver_handler_int_string_bundle(
  self : Activity,
  intent : T0,
  receiver_permission : String?,
  options : T2?,
  result_receiver : T3?,
  scheduler : T4?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T7?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .send_ordered_broadcast_bundle_broadcast_receiver_handler_int_string_bundle(
    intent, receiver_permission, options, result_receiver, scheduler, initial_code,
    initial_data, initial_extras,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcastAsUser(android.content.Intent,%20android.os.UserHandle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] Activity::send_broadcast_as_user(
  self : Activity,
  intent : T0,
  user : T1,
) -> Unit {
  self.as_context_wrapper().send_broadcast_as_user(intent, user)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcastAsUser(android.content.Intent,%20android.os.UserHandle,%20java.lang.String)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] Activity::send_broadcast_as_user_string(
  self : Activity,
  intent : T0,
  user : T1,
  receiver_permission : String,
) -> Unit {
  self
  .as_context_wrapper()
  .send_broadcast_as_user_string(intent, user, receiver_permission)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcastAsUser(android.content.Intent,%20android.os.UserHandle,%20java.lang.String,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidOs.IsUserHandle,
  T3 : @AndroidContent.IsBroadcastReceiver,
  T4 : @AndroidOs.IsHandler,
  T7 : @AndroidOs.IsBundle,
] Activity::send_ordered_broadcast_as_user(
  self : Activity,
  intent : T0,
  user : T1,
  receiver_permission : String?,
  result_receiver : T3?,
  scheduler : T4?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T7?,
) -> Unit {
  self
  .as_context_wrapper()
  .send_ordered_broadcast_as_user(
    intent, user, receiver_permission, result_receiver, scheduler, initial_code,
    initial_data, initial_extras,
  )
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20java.lang.String,%20java.lang.String,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T3 : @AndroidContent.IsBroadcastReceiver,
  T4 : @AndroidOs.IsHandler,
  T7 : @AndroidOs.IsBundle,
] Activity::send_ordered_broadcast_string_broadcast_receiver_handler_int_string_bundle(
  self : Activity,
  intent : T0,
  receiver_permission : String?,
  receiver_app_op : String?,
  result_receiver : T3?,
  scheduler : T4?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T7?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .send_ordered_broadcast_string_broadcast_receiver_handler_int_string_bundle(
    intent, receiver_permission, receiver_app_op, result_receiver, scheduler, initial_code,
    initial_data, initial_extras,
  )
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20int,%20java.lang.String,%20java.lang.String,%20android.content.BroadcastReceiver,%20android.os.Handler,%20java.lang.String,%20android.os.Bundle,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T4 : @AndroidContent.IsBroadcastReceiver,
  T5 : @AndroidOs.IsHandler,
  T7 : @AndroidOs.IsBundle,
  T8 : @AndroidOs.IsBundle,
] Activity::send_ordered_broadcast_int_string_string_broadcast_receiver_handler_string_bundle_bundle(
  self : Activity,
  intent : T0,
  initial_code : Int32,
  receiver_permission : String?,
  receiver_app_op : String?,
  result_receiver : T4?,
  scheduler : T5?,
  initial_data : String?,
  initial_extras : T7?,
  options : T8?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .send_ordered_broadcast_int_string_string_broadcast_receiver_handler_string_bundle_bundle(
    intent, initial_code, receiver_permission, receiver_app_op, result_receiver,
    scheduler, initial_data, initial_extras, options,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyBroadcast(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] Activity::send_sticky_broadcast(
  self : Activity,
  intent : T,
) -> Unit {
  self.as_context_wrapper().send_sticky_broadcast(intent)
}

///|
/// Perform a `#sendBroadcast(Intent)` that is "sticky," meaning the Intent you are sending stays around after the broadcast is complete, so that others can quickly retrieve that data through
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyBroadcast(android.content.Intent,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsBundle] Activity::send_sticky_broadcast_bundle(
  self : Activity,
  intent : T0,
  options : T1?,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().send_sticky_broadcast_bundle(intent, options)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyOrderedBroadcast(android.content.Intent,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidContent.IsBroadcastReceiver,
  T2 : @AndroidOs.IsHandler,
  T5 : @AndroidOs.IsBundle,
] Activity::send_sticky_ordered_broadcast(
  self : Activity,
  intent : T0,
  result_receiver : T1?,
  scheduler : T2?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T5?,
) -> Unit {
  self
  .as_context_wrapper()
  .send_sticky_ordered_broadcast(
    intent, result_receiver, scheduler, initial_code, initial_data, initial_extras,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#removeStickyBroadcast(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] Activity::remove_sticky_broadcast(
  self : Activity,
  intent : T,
) -> Unit {
  self.as_context_wrapper().remove_sticky_broadcast(intent)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyBroadcastAsUser(android.content.Intent,%20android.os.UserHandle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] Activity::send_sticky_broadcast_as_user(
  self : Activity,
  intent : T0,
  user : T1,
) -> Unit {
  self.as_context_wrapper().send_sticky_broadcast_as_user(intent, user)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyOrderedBroadcastAsUser(android.content.Intent,%20android.os.UserHandle,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidOs.IsUserHandle,
  T2 : @AndroidContent.IsBroadcastReceiver,
  T3 : @AndroidOs.IsHandler,
  T6 : @AndroidOs.IsBundle,
] Activity::send_sticky_ordered_broadcast_as_user(
  self : Activity,
  intent : T0,
  user : T1,
  result_receiver : T2?,
  scheduler : T3?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T6?,
) -> Unit {
  self
  .as_context_wrapper()
  .send_sticky_ordered_broadcast_as_user(
    intent, user, result_receiver, scheduler, initial_code, initial_data, initial_extras,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#removeStickyBroadcastAsUser(android.content.Intent,%20android.os.UserHandle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] Activity::remove_sticky_broadcast_as_user(
  self : Activity,
  intent : T0,
  user : T1,
) -> Unit {
  self.as_context_wrapper().remove_sticky_broadcast_as_user(intent, user)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerReceiver(android.content.BroadcastReceiver,%20android.content.IntentFilter)>
pub fn[
  T0 : @AndroidContent.IsBroadcastReceiver,
  T1 : @AndroidContent.IsIntentFilter,
] Activity::register_receiver(
  self : Activity,
  receiver : T0?,
  filter : T1,
) -> @AndroidContent.Intent? {
  self.as_context_wrapper().register_receiver(receiver, filter)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerReceiver(android.content.BroadcastReceiver,%20android.content.IntentFilter,%20int)>
pub fn[
  T0 : @AndroidContent.IsBroadcastReceiver,
  T1 : @AndroidContent.IsIntentFilter,
] Activity::register_receiver_int(
  self : Activity,
  receiver : T0?,
  filter : T1,
  flags : Int32,
) -> @AndroidContent.Intent? {
  self.as_context_wrapper().register_receiver_int(receiver, filter, flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerReceiver(android.content.BroadcastReceiver,%20android.content.IntentFilter,%20java.lang.String,%20android.os.Handler)>
pub fn[
  T0 : @AndroidContent.IsBroadcastReceiver,
  T1 : @AndroidContent.IsIntentFilter,
  T3 : @AndroidOs.IsHandler,
] Activity::register_receiver_string_handler(
  self : Activity,
  receiver : T0?,
  filter : T1,
  broadcast_permission : String?,
  scheduler : T3?,
) -> @AndroidContent.Intent? {
  self
  .as_context_wrapper()
  .register_receiver_string_handler(
    receiver, filter, broadcast_permission, scheduler,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerReceiver(android.content.BroadcastReceiver,%20android.content.IntentFilter,%20java.lang.String,%20android.os.Handler,%20int)>
pub fn[
  T0 : @AndroidContent.IsBroadcastReceiver,
  T1 : @AndroidContent.IsIntentFilter,
  T3 : @AndroidOs.IsHandler,
] Activity::register_receiver_string_handler_int(
  self : Activity,
  receiver : T0?,
  filter : T1,
  broadcast_permission : String?,
  scheduler : T3?,
  flags : Int32,
) -> @AndroidContent.Intent? {
  self
  .as_context_wrapper()
  .register_receiver_string_handler_int(
    receiver, filter, broadcast_permission, scheduler, flags,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#unregisterReceiver(android.content.BroadcastReceiver)>
pub fn[T : @AndroidContent.IsBroadcastReceiver] Activity::unregister_receiver(
  self : Activity,
  receiver : T,
) -> Unit {
  self.as_context_wrapper().unregister_receiver(receiver)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startService(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] Activity::start_service(
  self : Activity,
  service : T,
) -> @AndroidContent.ComponentName? {
  self.as_context_wrapper().start_service(service)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startForegroundService(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] Activity::start_foreground_service(
  self : Activity,
  service : T,
) -> @AndroidContent.ComponentName? {
  self.as_context_wrapper().start_foreground_service(service)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#stopService(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] Activity::stop_service(
  self : Activity,
  name : T,
) -> Bool {
  self.as_context_wrapper().stop_service(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindService(android.content.Intent,%20android.content.ServiceConnection,%20int)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidContent.IsServiceConnection] Activity::bind_service(
  self : Activity,
  service : T0,
  conn : T1,
  flags : Int32,
) -> Bool {
  self.as_context_wrapper().bind_service(service, conn, flags)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindService(android.content.Intent,%20android.content.ServiceConnection,%20android.content.Context.BindServiceFlags)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidContent.IsServiceConnection,
  T2 : @AndroidContent.IsContext_BindServiceFlags,
] Activity::bind_service_bind_service_flags(
  self : Activity,
  service : T0,
  conn : T1,
  flags : T2,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .bind_service_bind_service_flags(service, conn, flags)
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindService(android.content.Intent,%20int,%20java.util.concurrent.Executor,%20android.content.ServiceConnection)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : @AndroidContent.IsServiceConnection,
] Activity::bind_service_int_executor_service_connection(
  self : Activity,
  service : T0,
  flags : Int32,
  executor : T2,
  conn : T3,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .bind_service_int_executor_service_connection(service, flags, executor, conn)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindService(android.content.Intent,%20android.content.Context.BindServiceFlags,%20java.util.concurrent.Executor,%20android.content.ServiceConnection)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidContent.IsContext_BindServiceFlags,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : @AndroidContent.IsServiceConnection,
] Activity::bind_service_bind_service_flags_executor_service_connection(
  self : Activity,
  service : T0,
  flags : T1,
  executor : T2,
  conn : T3,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .bind_service_bind_service_flags_executor_service_connection(
    service, flags, executor, conn,
  )
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindIsolatedService(android.content.Intent,%20int,%20java.lang.String,%20java.util.concurrent.Executor,%20android.content.ServiceConnection)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T3 : @JavaUtilConcurrent.IsExecutor,
  T4 : @AndroidContent.IsServiceConnection,
] Activity::bind_isolated_service(
  self : Activity,
  service : T0,
  flags : Int32,
  instance_name : String,
  executor : T3,
  conn : T4,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .bind_isolated_service(service, flags, instance_name, executor, conn)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindServiceAsUser(android.content.Intent,%20android.content.ServiceConnection,%20int,%20android.os.UserHandle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidContent.IsServiceConnection,
  T3 : @AndroidOs.IsUserHandle,
] Activity::bind_service_as_user(
  self : Activity,
  service : T0,
  conn : T1,
  flags : Int32,
  user : T3,
) -> Bool raise @JniRuntime.JniError {
  self.as_context_wrapper().bind_service_as_user(service, conn, flags, user)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindServiceAsUser(android.content.Intent,%20android.content.ServiceConnection,%20android.content.Context.BindServiceFlags,%20android.os.UserHandle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidContent.IsServiceConnection,
  T2 : @AndroidContent.IsContext_BindServiceFlags,
  T3 : @AndroidOs.IsUserHandle,
] Activity::bind_service_as_user_bind_service_flags_user_handle(
  self : Activity,
  service : T0,
  conn : T1,
  flags : T2,
  user : T3,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .bind_service_as_user_bind_service_flags_user_handle(
    service, conn, flags, user,
  )
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#updateServiceGroup(android.content.ServiceConnection,%20int,%20int)>
pub fn[T : @AndroidContent.IsServiceConnection] Activity::update_service_group(
  self : Activity,
  conn : T,
  group : Int32,
  importance : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().update_service_group(conn, group, importance)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#unbindService(android.content.ServiceConnection)>
pub fn[T : @AndroidContent.IsServiceConnection] Activity::unbind_service(
  self : Activity,
  conn : T,
) -> Unit {
  self.as_context_wrapper().unbind_service(conn)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startInstrumentation(android.content.ComponentName,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsComponentName, T2 : @AndroidOs.IsBundle] Activity::start_instrumentation(
  self : Activity,
  class_name : T0,
  profile_file : String?,
  arguments : T2?,
) -> Bool {
  self
  .as_context_wrapper()
  .start_instrumentation(class_name, profile_file, arguments)
}

///|
/// signature: (Ljava/lang/Class<*>;)Ljava/lang/String;
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getSystemServiceName(java.lang.Class)>
pub fn[T : @JavaLang.IsClass] Activity::get_system_service_name(
  self : Activity,
  service_class : T,
) -> String? {
  self.as_context_wrapper().get_system_service_name(service_class)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkPermission(java.lang.String,%20int,%20int)>
pub fn Activity::check_permission(
  self : Activity,
  permission : String,
  pid : Int32,
  uid : Int32,
) -> Int32 {
  self.as_context_wrapper().check_permission(permission, pid, uid)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingPermission(java.lang.String)>
pub fn Activity::check_calling_permission(
  self : Activity,
  permission : String,
) -> Int32 {
  self.as_context_wrapper().check_calling_permission(permission)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingOrSelfPermission(java.lang.String)>
pub fn Activity::check_calling_or_self_permission(
  self : Activity,
  permission : String,
) -> Int32 {
  self.as_context_wrapper().check_calling_or_self_permission(permission)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkSelfPermission(java.lang.String)>
pub fn Activity::check_self_permission(
  self : Activity,
  permission : String,
) -> Int32 {
  self.as_context_wrapper().check_self_permission(permission)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforcePermission(java.lang.String,%20int,%20int,%20java.lang.String)>
pub fn Activity::enforce_permission(
  self : Activity,
  permission : String,
  pid : Int32,
  uid : Int32,
  message : String?,
) -> Unit {
  self.as_context_wrapper().enforce_permission(permission, pid, uid, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceCallingPermission(java.lang.String,%20java.lang.String)>
pub fn Activity::enforce_calling_permission(
  self : Activity,
  permission : String,
  message : String?,
) -> Unit {
  self.as_context_wrapper().enforce_calling_permission(permission, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceCallingOrSelfPermission(java.lang.String,%20java.lang.String)>
pub fn Activity::enforce_calling_or_self_permission(
  self : Activity,
  permission : String,
  message : String?,
) -> Unit {
  self
  .as_context_wrapper()
  .enforce_calling_or_self_permission(permission, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#grantUriPermission(java.lang.String,%20android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] Activity::grant_uri_permission(
  self : Activity,
  to_package : String,
  uri : T,
  mode_flags : Int32,
) -> Unit {
  self.as_context_wrapper().grant_uri_permission(to_package, uri, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#revokeUriPermission(android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] Activity::revoke_uri_permission(
  self : Activity,
  uri : T,
  mode_flags : Int32,
) -> Unit {
  self.as_context_wrapper().revoke_uri_permission(uri, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#revokeUriPermission(java.lang.String,%20android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] Activity::revoke_uri_permission_string_uri_int(
  self : Activity,
  target_package : String,
  uri : T,
  mode_flags : Int32,
) -> Unit {
  self
  .as_context_wrapper()
  .revoke_uri_permission_string_uri_int(target_package, uri, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkUriPermission(android.net.Uri,%20int,%20int,%20int)>
pub fn[T : @AndroidNet.IsUri] Activity::check_uri_permission(
  self : Activity,
  uri : T,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
) -> Int32 {
  self.as_context_wrapper().check_uri_permission(uri, pid, uid, mode_flags)
}

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkContentUriPermissionFull(android.net.Uri,%20int,%20int,%20int)>
pub fn[T : @AndroidNet.IsUri] Activity::check_content_uri_permission_full(
  self : Activity,
  uri : T,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
) -> Int32 raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .check_content_uri_permission_full(uri, pid, uid, mode_flags)
}

///|
/// signature: (Ljava/util/List<Landroid/net/Uri;>;III)[I
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkUriPermissions(java.util.List,%20int,%20int,%20int)>
pub fn[T : @JavaUtil.IsList] Activity::check_uri_permissions(
  self : Activity,
  uris : T,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self.as_context_wrapper().check_uri_permissions(uris, pid, uid, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingUriPermission(android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] Activity::check_calling_uri_permission(
  self : Activity,
  uri : T,
  mode_flags : Int32,
) -> Int32 {
  self.as_context_wrapper().check_calling_uri_permission(uri, mode_flags)
}

///|
/// signature: (Ljava/util/List<Landroid/net/Uri;>;I)[I
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingUriPermissions(java.util.List,%20int)>
pub fn[T : @JavaUtil.IsList] Activity::check_calling_uri_permissions(
  self : Activity,
  uris : T,
  mode_flags : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self.as_context_wrapper().check_calling_uri_permissions(uris, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingOrSelfUriPermission(android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] Activity::check_calling_or_self_uri_permission(
  self : Activity,
  uri : T,
  mode_flags : Int32,
) -> Int32 {
  self
  .as_context_wrapper()
  .check_calling_or_self_uri_permission(uri, mode_flags)
}

///|
/// signature: (Ljava/util/List<Landroid/net/Uri;>;I)[I
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingOrSelfUriPermissions(java.util.List,%20int)>
pub fn[T : @JavaUtil.IsList] Activity::check_calling_or_self_uri_permissions(
  self : Activity,
  uris : T,
  mode_flags : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .check_calling_or_self_uri_permissions(uris, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkUriPermission(android.net.Uri,%20java.lang.String,%20java.lang.String,%20int,%20int,%20int)>
pub fn[T : @AndroidNet.IsUri] Activity::check_uri_permission_string_string_int_int_int(
  self : Activity,
  uri : T?,
  read_permission : String?,
  write_permission : String?,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
) -> Int32 {
  self
  .as_context_wrapper()
  .check_uri_permission_string_string_int_int_int(
    uri, read_permission, write_permission, pid, uid, mode_flags,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceUriPermission(android.net.Uri,%20int,%20int,%20int,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] Activity::enforce_uri_permission(
  self : Activity,
  uri : T,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
  message : String,
) -> Unit {
  self
  .as_context_wrapper()
  .enforce_uri_permission(uri, pid, uid, mode_flags, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceCallingUriPermission(android.net.Uri,%20int,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] Activity::enforce_calling_uri_permission(
  self : Activity,
  uri : T,
  mode_flags : Int32,
  message : String,
) -> Unit {
  self
  .as_context_wrapper()
  .enforce_calling_uri_permission(uri, mode_flags, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceCallingOrSelfUriPermission(android.net.Uri,%20int,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] Activity::enforce_calling_or_self_uri_permission(
  self : Activity,
  uri : T,
  mode_flags : Int32,
  message : String,
) -> Unit {
  self
  .as_context_wrapper()
  .enforce_calling_or_self_uri_permission(uri, mode_flags, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceUriPermission(android.net.Uri,%20java.lang.String,%20java.lang.String,%20int,%20int,%20int,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] Activity::enforce_uri_permission_string_string_int_int_int_string(
  self : Activity,
  uri : T?,
  read_permission : String?,
  write_permission : String?,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
  message : String?,
) -> Unit {
  self
  .as_context_wrapper()
  .enforce_uri_permission_string_string_int_int_int_string(
    uri, read_permission, write_permission, pid, uid, mode_flags, message,
  )
}

///|
/// signature: (Ljava/util/Collection<Ljava/lang/String;>;)V
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#revokeSelfPermissionsOnKill(java.util.Collection)>
pub fn[T : @JavaUtil.IsCollection] Activity::revoke_self_permissions_on_kill(
  self : Activity,
  permissions : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().revoke_self_permissions_on_kill(permissions)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createPackageContext(java.lang.String,%20int)>
pub fn Activity::create_package_context(
  self : Activity,
  package_name : String,
  flags : Int32,
) -> @AndroidContent.Context? raise @JniRuntime.JniError {
  self.as_context_wrapper().create_package_context(package_name, flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createContextForSplit(java.lang.String)>
pub fn Activity::create_context_for_split(
  self : Activity,
  split_name : String,
) -> @AndroidContent.Context? raise @JniRuntime.JniError {
  self.as_context_wrapper().create_context_for_split(split_name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createConfigurationContext(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] Activity::create_configuration_context(
  self : Activity,
  override_configuration : T,
) -> @AndroidContent.Context? {
  self.as_context_wrapper().create_configuration_context(override_configuration)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createDeviceContext(int)>
pub fn Activity::create_device_context(
  self : Activity,
  device_id : Int32,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_context_wrapper().create_device_context(device_id)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createWindowContext(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Activity::create_window_context(
  self : Activity,
  type_ : Int32,
  options : T?,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_context_wrapper().create_window_context(type_, options)
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createContext(android.content.ContextParams)>
pub fn[T : @AndroidContent.IsContextParams] Activity::create_context(
  self : Activity,
  context_params : T,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_context_wrapper().create_context(context_params)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createAttributionContext(java.lang.String)>
pub fn Activity::create_attribution_context(
  self : Activity,
  attribution_tag : String?,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_context_wrapper().create_attribution_context(attribution_tag)
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getAttributionSource()>
pub fn Activity::attribution_source(
  self : Activity,
) -> @AndroidContent.AttributionSource raise @JniRuntime.JniError {
  self.as_context_wrapper().attribution_source()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#isRestricted()>
pub fn Activity::is_restricted(self : Activity) -> Bool {
  self.as_context_wrapper().is_restricted()
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDeviceId()>
pub fn Activity::device_id(self : Activity) -> Int32 raise @JniRuntime.JniError {
  self.as_context_wrapper().device_id()
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerDeviceIdChangeListener(java.util.concurrent.Executor,%20java.util.function.IntConsumer)>
pub fn[
  T0 : @JavaUtilConcurrent.IsExecutor,
  T1 : @JavaUtilFunction.IsIntConsumer,
] Activity::register_device_id_change_listener(
  self : Activity,
  executor : T0,
  listener : T1,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .register_device_id_change_listener(executor, listener)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#unregisterDeviceIdChangeListener(java.util.function.IntConsumer)>
pub fn[T : @JavaUtilFunction.IsIntConsumer] Activity::unregister_device_id_change_listener(
  self : Activity,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().unregister_device_id_change_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createDeviceProtectedStorageContext()>
pub fn Activity::create_device_protected_storage_context(
  self : Activity,
) -> @AndroidContent.Context? {
  self.as_context_wrapper().create_device_protected_storage_context()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#isDeviceProtectedStorage()>
pub fn Activity::is_device_protected_storage(self : Activity) -> Bool {
  self.as_context_wrapper().is_device_protected_storage()
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#isUiContext()>
pub fn Activity::is_ui_context(
  self : Activity,
) -> Bool raise @JniRuntime.JniError {
  self.as_context_wrapper().is_ui_context()
}

///|
/// Return a localized, styled CharSequence from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/android/content/Context#getText(int)>
pub fn Activity::get_text(
  self : Activity,
  res_id : Int32,
) -> @JavaLang.CharSequence {
  self.as_context().get_text(res_id)
}

///|
/// Returns a localized string from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/android/content/Context#getString(int)>
pub fn Activity::get_string(self : Activity, res_id : Int32) -> String {
  self.as_context().get_string(res_id)
}

///|
/// Returns a localized formatted string from the application's package's default string table, substituting the format arguments as defined in `java.util.Formatter` and `java.lang.String#format`.
/// Docs: <https://developer.android.com/reference/android/content/Context#getString(int,%20java.lang.Object[])>
pub fn Activity::get_string_array_object(
  self : Activity,
  res_id : Int32,
  format_args : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> String {
  self.as_context().get_string_array_object(res_id, format_args)
}

///|
/// Returns a color associated with a particular resource ID and styled for the current theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#getColor(int)>
pub fn Activity::get_color(self : Activity, id : Int32) -> Int32 {
  self.as_context().get_color(id)
}

///|
/// Returns a drawable object associated with a particular resource ID and styled for the current theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#getDrawable(int)>
pub fn Activity::get_drawable(
  self : Activity,
  id : Int32,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_context().get_drawable(id)
}

///|
/// Returns a color state list associated with a particular resource ID and styled for the current theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#getColorStateList(int)>
pub fn Activity::get_color_state_list(
  self : Activity,
  id : Int32,
) -> @AndroidContentRes.ColorStateList {
  self.as_context().get_color_state_list(id)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(int[])>
pub fn Activity::obtain_styled_attributes(
  self : Activity,
  attrs : @JniRuntime.JIntArray,
) -> @AndroidContentRes.TypedArray {
  self.as_context().obtain_styled_attributes(attrs)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(int,%20int[])>
pub fn Activity::obtain_styled_attributes_int_array_int(
  self : Activity,
  resid : Int32,
  attrs : @JniRuntime.JIntArray,
) -> @AndroidContentRes.TypedArray {
  self.as_context().obtain_styled_attributes_int_array_int(resid, attrs)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(android.util.AttributeSet,%20int[])>
pub fn[T : @AndroidUtil.IsAttributeSet] Activity::obtain_styled_attributes_attribute_set_array_int(
  self : Activity,
  set : T?,
  attrs : @JniRuntime.JIntArray,
) -> @AndroidContentRes.TypedArray {
  self.as_context().obtain_styled_attributes_attribute_set_array_int(set, attrs)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(android.util.AttributeSet,%20int[],%20int,%20int)>
pub fn[T : @AndroidUtil.IsAttributeSet] Activity::obtain_styled_attributes_attribute_set_array_int_int_int(
  self : Activity,
  set : T?,
  attrs : @JniRuntime.JIntArray,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> @AndroidContentRes.TypedArray {
  self
  .as_context()
  .obtain_styled_attributes_attribute_set_array_int_int_int(
    set, attrs, def_style_attr, def_style_res,
  )
}

///|
/// Broadcast the given intent to all interested BroadcastReceivers, allowing an array of required permissions to be enforced.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#sendBroadcastWithMultiplePermissions(android.content.Intent,%20java.lang.String[])>
pub fn[T : @AndroidContent.IsIntent] Activity::send_broadcast_with_multiple_permissions(
  self : Activity,
  intent : T,
  receiver_permissions : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context()
  .send_broadcast_with_multiple_permissions(intent, receiver_permissions)
}

///|
/// See `#bindIsolatedService(Intent, int, String, Executor,ServiceConnection)` Call `BindServiceFlags#of(long)` to obtain a BindServiceFlags object.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#bindIsolatedService(android.content.Intent,%20android.content.Context.BindServiceFlags,%20java.lang.String,%20java.util.concurrent.Executor,%20android.content.ServiceConnection)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidContent.IsContext_BindServiceFlags,
  T3 : @JavaUtilConcurrent.IsExecutor,
  T4 : @AndroidContent.IsServiceConnection,
] Activity::bind_isolated_service_bind_service_flags_string_executor_service_connection(
  self : Activity,
  service : T0,
  flags : T1,
  instance_name : String,
  executor : T3,
  conn : T4,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_context()
  .bind_isolated_service_bind_service_flags_string_executor_service_connection(
    service, flags, instance_name, executor, conn,
  )
}

///|
/// Return the handle to a system-level service by class.
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/Class<TT;>;)TT;
/// Docs: <https://developer.android.com/reference/android/content/Context#getSystemService(java.lang.Class)>
pub fn[T : @JniRuntime.JavaObject] Activity::get_system_service_class(
  self : Activity,
  service_class : @JavaLang.Class[T],
) -> T? {
  self.as_context().get_system_service_class(service_class)
}

///|
/// Triggers the asynchronous revocation of a runtime permission.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#revokeSelfPermissionOnKill(java.lang.String)>
pub fn Activity::revoke_self_permission_on_kill(
  self : Activity,
  perm_name : String,
) -> Unit raise @JniRuntime.JniError {
  self.as_context().revoke_self_permission_on_kill(perm_name)
}

///|
/// Called when pointer capture is enabled or disabled for the current window.
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#onPointerCaptureChanged(boolean)>
pub fn Activity::on_pointer_capture_changed(
  self : Activity,
  has_capture : Bool,
) -> Unit {
  self.as_window_callback().on_pointer_capture_changed(has_capture)
}
