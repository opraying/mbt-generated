///|
/// Abstract base class for a top-level window look and behavior policy.
/// Docs: <https://developer.android.com/reference/android/view/Window>
/// java: android.view.Window
pub struct Window(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Window with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Window with fn from_jobject(obj) {
  Window(obj)
}

///|
pub impl @JniRuntime.JavaObject for Window with fn static_class_name() {
  Some(b"android/view/Window")
}

///|
pub impl Eq for Window with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Window with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Window with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Window with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Window with Eq::{equal, not_equal}

///|
pub extend Window with Hash::{hash_combine, hash}

///|
pub extend Window with Show::{output, to_string}

///|
pub impl @debug.Debug for Window with fn to_repr(self) {
  @debug.Repr::opaque_("Window", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Window with @debug.Debug::{to_repr}

///|
pub(open) trait IsWindow {
  fn as_window(Self) -> Window
}

///|
pub impl IsWindow for Window with fn as_window(self) {
  self
}

///|
pub extend Window with IsWindow::{as_window}

///|
pub impl @JavaLang.IsObject for Window with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Window with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#DECOR_CAPTION_SHADE_AUTO>
pub const Window_DECOR_CAPTION_SHADE_AUTO : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#DECOR_CAPTION_SHADE_DARK>
pub const Window_DECOR_CAPTION_SHADE_DARK : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#DECOR_CAPTION_SHADE_LIGHT>
pub const Window_DECOR_CAPTION_SHADE_LIGHT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#DEFAULT_FEATURES>
pub const Window_DEFAULT_FEATURES : Int32 = 65

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#FEATURE_ACTION_BAR>
pub const Window_FEATURE_ACTION_BAR : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#FEATURE_ACTION_BAR_OVERLAY>
pub const Window_FEATURE_ACTION_BAR_OVERLAY : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#FEATURE_ACTION_MODE_OVERLAY>
pub const Window_FEATURE_ACTION_MODE_OVERLAY : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#FEATURE_ACTIVITY_TRANSITIONS>
pub const Window_FEATURE_ACTIVITY_TRANSITIONS : Int32 = 13

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#FEATURE_CONTENT_TRANSITIONS>
pub const Window_FEATURE_CONTENT_TRANSITIONS : Int32 = 12

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#FEATURE_CONTEXT_MENU>
pub const Window_FEATURE_CONTEXT_MENU : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#FEATURE_CUSTOM_TITLE>
pub const Window_FEATURE_CUSTOM_TITLE : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#FEATURE_INDETERMINATE_PROGRESS>
pub const Window_FEATURE_INDETERMINATE_PROGRESS : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#FEATURE_LEFT_ICON>
pub const Window_FEATURE_LEFT_ICON : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#FEATURE_NO_TITLE>
pub const Window_FEATURE_NO_TITLE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#FEATURE_OPTIONS_PANEL>
pub const Window_FEATURE_OPTIONS_PANEL : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#FEATURE_PROGRESS>
pub const Window_FEATURE_PROGRESS : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#FEATURE_RIGHT_ICON>
pub const Window_FEATURE_RIGHT_ICON : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#FEATURE_SWIPE_TO_DISMISS>
pub const Window_FEATURE_SWIPE_TO_DISMISS : Int32 = 11

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#ID_ANDROID_CONTENT>
pub const Window_ID_ANDROID_CONTENT : Int32 = 16908290

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#NAVIGATION_BAR_BACKGROUND_TRANSITION_NAME>
pub const Window_NAVIGATION_BAR_BACKGROUND_TRANSITION_NAME : String = "android:navigation:background"

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#PROGRESS_END>
pub const Window_PROGRESS_END : Int32 = 10000

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#PROGRESS_INDETERMINATE_OFF>
pub const Window_PROGRESS_INDETERMINATE_OFF : Int32 = -4

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#PROGRESS_INDETERMINATE_ON>
pub const Window_PROGRESS_INDETERMINATE_ON : Int32 = -3

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#PROGRESS_SECONDARY_END>
pub const Window_PROGRESS_SECONDARY_END : Int32 = 30000

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#PROGRESS_SECONDARY_START>
pub const Window_PROGRESS_SECONDARY_START : Int32 = 20000

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#PROGRESS_START>
pub const Window_PROGRESS_START : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#PROGRESS_VISIBILITY_OFF>
pub const Window_PROGRESS_VISIBILITY_OFF : Int32 = -2

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#PROGRESS_VISIBILITY_ON>
pub const Window_PROGRESS_VISIBILITY_ON : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#STATUS_BAR_BACKGROUND_TRANSITION_NAME>
pub const Window_STATUS_BAR_BACKGROUND_TRANSITION_NAME : String = "android:status:background"

///|
let m_window__add_content_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"addContentView", b"(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V",
  false,
)

///|
/// Variation on `#setContentView(View, android.view.ViewGroup.LayoutParams)` to add an additional content view to the screen.
/// Docs: <https://developer.android.com/reference/android/view/Window#addContentView(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : IsView, T1 : IsViewGroup_LayoutParams] Window::add_content_view(
  self : Window,
  view : T0,
  params : T1,
) -> Unit {
  m_window__add_content_view.invoke_void_obj_obj(
    self.0,
    view.as_view().as_jobject(),
    params.as_view_group_layout_params().as_jobject(),
  )
}

///|
let m_window__add_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"addFlags", b"(I)V", false,
)

///|
/// Convenience function to set the flag bits as specified in flags, as per `#setFlags`.
/// Docs: <https://developer.android.com/reference/android/view/Window#addFlags(int)>
pub fn Window::add_flags(self : Window, flags : Int32) -> Unit {
  m_window__add_flags.invoke_void_i32(self.0, flags)
}

///|
let m_window__add_on_frame_metrics_available_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"addOnFrameMetricsAvailableListener", b"(Landroid/view/Window$OnFrameMetricsAvailableListener;Landroid/os/Handler;)V",
  false,
)

///|
/// Set an observer to collect frame stats for each frame rendered in this window.
/// Docs: <https://developer.android.com/reference/android/view/Window#addOnFrameMetricsAvailableListener(android.view.Window.OnFrameMetricsAvailableListener,%20android.os.Handler)>
pub fn[T0 : IsWindow_OnFrameMetricsAvailableListener, T1 : @AndroidOs.IsHandler] Window::add_on_frame_metrics_available_listener(
  self : Window,
  listener : T0,
  handler : T1,
) -> Unit {
  m_window__add_on_frame_metrics_available_listener.invoke_void_obj_obj(
    self.0,
    listener.as_window_on_frame_metrics_available_listener().as_jobject(),
    handler.as_handler().as_jobject(),
  )
}

///|
let m_window__allow_enter_transition_overlap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"getAllowEnterTransitionOverlap", b"()Z", false,
)

///|
/// Returns how the transition set in `#setEnterTransition(android.transition.Transition)` overlaps with the exit transition of the calling Activity.
/// Docs: <https://developer.android.com/reference/android/view/Window#getAllowEnterTransitionOverlap()>
pub fn Window::allow_enter_transition_overlap(self : Window) -> Bool {
  let value = m_window__allow_enter_transition_overlap.invoke_bool_0(self.0)
  value
}

///|
let m_window__allow_return_transition_overlap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"getAllowReturnTransitionOverlap", b"()Z", false,
)

///|
/// Returns how the transition set in `#setExitTransition(android.transition.Transition)` overlaps with the exit transition of the called Activity when reentering after if finishes.
/// Docs: <https://developer.android.com/reference/android/view/Window#getAllowReturnTransitionOverlap()>
pub fn Window::allow_return_transition_overlap(self : Window) -> Bool {
  let value = m_window__allow_return_transition_overlap.invoke_bool_0(self.0)
  value
}

///|
let m_window__attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"getAttributes", b"()Landroid/view/WindowManager$LayoutParams;",
  false,
)

///|
/// Retrieve the current window attributes associated with this panel.
/// Docs: <https://developer.android.com/reference/android/view/Window#getAttributes()>
pub fn Window::attributes(self : Window) -> WindowManager_LayoutParams? {
  let value = m_window__attributes.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(WindowManager_LayoutParams::from_jobject(obj))
  }
}

///|
let m_window__callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"getCallback", b"()Landroid/view/Window$Callback;", false,
)

///|
/// Return the current Callback interface for this window.
/// Docs: <https://developer.android.com/reference/android/view/Window#getCallback()>
pub fn Window::callback(self : Window) -> Window_Callback? {
  let value = m_window__callback.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Window_Callback::from_jobject(obj))
  }
}

///|
let m_window__clear_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"clearFlags", b"(I)V", false,
)

///|
/// Convenience function to clear the flag bits as specified in flags, as per `#setFlags`.
/// Docs: <https://developer.android.com/reference/android/view/Window#clearFlags(int)>
pub fn Window::clear_flags(self : Window, flags : Int32) -> Unit {
  m_window__clear_flags.invoke_void_i32(self.0, flags)
}

///|
let m_window__close_all_panels : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"closeAllPanels", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#closeAllPanels()>
pub fn Window::close_all_panels(self : Window) -> Unit {
  m_window__close_all_panels.invoke_void_0(self.0)
}

///|
let m_window__close_panel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"closePanel", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#closePanel(int)>
pub fn Window::close_panel(self : Window, feature_id : Int32) -> Unit {
  m_window__close_panel.invoke_void_i32(self.0, feature_id)
}

///|
let m_window__color_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"getColorMode", b"()I", false,
)

///|
/// Returns the requested color mode of the window, one of `ActivityInfo#COLOR_MODE_DEFAULT`, `ActivityInfo#COLOR_MODE_WIDE_COLOR_GAMUT` or `ActivityInfo#COLOR_MODE_HDR`.
/// Docs: <https://developer.android.com/reference/android/view/Window#getColorMode()>
pub fn Window::color_mode(self : Window) -> Int32 {
  let value = m_window__color_mode.invoke_i32_0(self.0)
  value
}

///|
let m_window__container : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"getContainer", b"()Landroid/view/Window;", false,
)

///|
/// Return the container for this Window.
/// Docs: <https://developer.android.com/reference/android/view/Window#getContainer()>
pub fn Window::container(self : Window) -> Window? {
  let value = m_window__container.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Window::from_jobject(obj))
  }
}

///|
let m_window__content_scene : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"getContentScene", b"()Landroid/transition/Scene;", false,
)

///|
/// Retrieve the `Scene` representing this window's current content.
/// Docs: <https://developer.android.com/reference/android/view/Window#getContentScene()>
pub fn Window::content_scene(self : Window) -> @AndroidTransition.Scene? {
  let value = m_window__content_scene.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidTransition.Scene::from_jobject(obj))
  }
}

///|
let m_window__context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"getContext", b"()Landroid/content/Context;", false,
)

///|
/// Return the Context this window policy is running in, for retrieving resources and other information.
/// Docs: <https://developer.android.com/reference/android/view/Window#getContext()>
pub fn Window::context(self : Window) -> @AndroidContent.Context? {
  let value = m_window__context.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Context::from_jobject(obj))
  }
}

///|
let m_window__current_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"getCurrentFocus", b"()Landroid/view/View;", false,
)

///|
/// Return the view in this Window that currently has focus, or null if there are none.
/// Docs: <https://developer.android.com/reference/android/view/Window#getCurrentFocus()>
pub fn Window::current_focus(self : Window) -> View? {
  let value = m_window__current_focus.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(View::from_jobject(obj))
  }
}

///|
let m_window__decor_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"getDecorView", b"()Landroid/view/View;", false,
)

///|
/// Retrieve the top-level window decor view (containing the standard window frame/decorations and the client's content inside of that), which can be added as a window to the window manager.
/// Docs: <https://developer.android.com/reference/android/view/Window#getDecorView()>
pub fn Window::decor_view(self : Window) -> View {
  let value = m_window__decor_view.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      View::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => View::from_jobject(obj)
  }
}

///|
let m_window__desired_hdr_headroom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"getDesiredHdrHeadroom", b"()F", false,
)

///|
/// Get the desired amount of HDR headroom as set by `#setDesiredHdrHeadroom(float)`
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Window#getDesiredHdrHeadroom()>
pub fn Window::desired_hdr_headroom(
  self : Window,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_window__desired_hdr_headroom.invoke_f32_0(self.0)
  value
}

///|
pub fn Window::desired_hdr_headroom_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_window__enter_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"getEnterTransition", b"()Landroid/transition/Transition;",
  false,
)

///|
/// Returns the transition used to move Views into the initial scene.
/// Docs: <https://developer.android.com/reference/android/view/Window#getEnterTransition()>
pub fn Window::enter_transition(
  self : Window,
) -> @AndroidTransition.Transition? {
  let value = m_window__enter_transition.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidTransition.Transition::from_jobject(obj))
  }
}

///|
let m_window__exit_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"getExitTransition", b"()Landroid/transition/Transition;",
  false,
)

///|
/// Returns the Transition that will be used to move Views out of the scene when starting a new Activity.
/// Docs: <https://developer.android.com/reference/android/view/Window#getExitTransition()>
pub fn Window::exit_transition(self : Window) -> @AndroidTransition.Transition? {
  let value = m_window__exit_transition.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidTransition.Transition::from_jobject(obj))
  }
}

///|
let m_window__features : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"getFeatures", b"()I", false,
)

///|
/// Return the feature bits that are enabled.
/// Docs: <https://developer.android.com/reference/android/view/Window#getFeatures()>
pub fn Window::features(self : Window) -> Int32 {
  let value = m_window__features.invoke_i32_0(self.0)
  value
}

///|
let m_window__find_view_by_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"findViewById", b"(I)Landroid/view/View;", false,
)

///|
/// Finds a view that was identified by the `android:id` XML attribute that was processed in `android.app.Activity#onCreate`.
/// signature: <T:Landroid/view/View;>(I)TT;
/// Docs: <https://developer.android.com/reference/android/view/Window#findViewById(int)>
pub fn Window::find_view_by_id(self : Window, id : Int32) -> View? {
  let value = m_window__find_view_by_id.invoke_obj_i32(self.0, id)
  match value {
    None => None
    Some(obj) => Some(View::from_jobject(obj))
  }
}

///|
let m_window__forced_window_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"getForcedWindowFlags", b"()I", false,
)

///|
/// Return the window flags that have been explicitly set by the client, so will not be modified by `#getDecorView`.
/// Docs: <https://developer.android.com/reference/android/view/Window#getForcedWindowFlags()>
pub fn Window::forced_window_flags(self : Window) -> Int32 {
  let value = m_window__forced_window_flags.invoke_i32_0(self.0)
  value
}

///|
let m_window__frame_rate_boost_on_touch_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"getFrameRateBoostOnTouchEnabled", b"()Z", false,
)

///|
/// Get whether frame rate touch boost is enabled `#setFrameRateBoostOnTouchEnabled(boolean)`
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Window#getFrameRateBoostOnTouchEnabled()>
pub fn Window::frame_rate_boost_on_touch_enabled(
  self : Window,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_window__frame_rate_boost_on_touch_enabled.invoke_bool_0(self.0)
  value
}

///|
pub fn Window::frame_rate_boost_on_touch_enabled_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_window__get_default_features : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"getDefaultFeatures", b"(Landroid/content/Context;)I",
  true,
)

///|
/// Return the feature bits set by default on a window.
/// Docs: <https://developer.android.com/reference/android/view/Window#getDefaultFeatures(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] Window::get_default_features(
  context : T,
) -> Int32 {
  let value = m_window__get_default_features.invoke_static_i32_obj(
    context.as_context().as_jobject(),
  )
  value
}

///|
let m_window__has_children : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"hasChildren", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#hasChildren()>
pub fn Window::has_children(self : Window) -> Bool {
  let value = m_window__has_children.invoke_bool_0(self.0)
  value
}

///|
let m_window__has_feature : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"hasFeature", b"(I)Z", false,
)

///|
/// Query for the availability of a certain feature.
/// Docs: <https://developer.android.com/reference/android/view/Window#hasFeature(int)>
pub fn Window::has_feature(self : Window, feature : Int32) -> Bool {
  let value = m_window__has_feature.invoke_bool_i32(self.0, feature)
  value
}

///|
let m_window__has_soft_input_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"hasSoftInputMode", b"()Z", false,
)

///|
/// Has the app specified their own soft input mode?
/// Docs: <https://developer.android.com/reference/android/view/Window#hasSoftInputMode()>
pub fn Window::has_soft_input_mode(self : Window) -> Bool {
  let value = m_window__has_soft_input_mode.invoke_bool_0(self.0)
  value
}

///|
let m_window__inject_input_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"injectInputEvent", b"(Landroid/view/InputEvent;)V", false,
)

///|
/// Inject an event to window locally.
/// Docs: <https://developer.android.com/reference/android/view/Window#injectInputEvent(android.view.InputEvent)>
pub fn[T : IsInputEvent] Window::inject_input_event(
  self : Window,
  event : T,
) -> Unit {
  m_window__inject_input_event.invoke_void_obj(
    self.0,
    event.as_input_event().as_jobject(),
  )
}

///|
let m_window__insets_controller : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"getInsetsController", b"()Landroid/view/WindowInsetsController;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Window#getInsetsController()>
pub fn Window::insets_controller(
  self : Window,
) -> WindowInsetsController? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window__insets_controller.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(WindowInsetsController::from_jobject(obj))
  }
}

///|
pub fn Window::insets_controller_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window__invalidate_panel_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"invalidatePanelMenu", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#invalidatePanelMenu(int)>
pub fn Window::invalidate_panel_menu(self : Window, feature_id : Int32) -> Unit {
  m_window__invalidate_panel_menu.invoke_void_i32(self.0, feature_id)
}

///|
let m_window__is_active : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"isActive", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#isActive()>
pub fn Window::is_active(self : Window) -> Bool {
  let value = m_window__is_active.invoke_bool_0(self.0)
  value
}

///|
let m_window__is_floating : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"isFloating", b"()Z", false,
)

///|
/// Return whether this window is being displayed with a floating style (based on the `android.R.attr#windowIsFloating` attribute in the style/theme).
/// Docs: <https://developer.android.com/reference/android/view/Window#isFloating()>
pub fn Window::is_floating(self : Window) -> Bool {
  let value = m_window__is_floating.invoke_bool_0(self.0)
  value
}

///|
let m_window__is_frame_rate_power_savings_balanced : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"isFrameRatePowerSavingsBalanced", b"()Z", false,
)

///|
/// Get whether frameratepowersavingsbalance is enabled for this Window.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Window#isFrameRatePowerSavingsBalanced()>
pub fn Window::is_frame_rate_power_savings_balanced(
  self : Window,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_window__is_frame_rate_power_savings_balanced.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn Window::is_frame_rate_power_savings_balanced_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_window__is_navigation_bar_contrast_enforced : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"isNavigationBarContrastEnforced", b"()Z", false,
)

///|
/// Returns whether the system is ensuring that the navigation bar has enough contrast when a fully transparent background is requested.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Window#isNavigationBarContrastEnforced()>
pub fn Window::is_navigation_bar_contrast_enforced(
  self : Window,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_window__is_navigation_bar_contrast_enforced.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn Window::is_navigation_bar_contrast_enforced_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_window__is_shortcut_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"isShortcutKey", b"(ILandroid/view/KeyEvent;)Z", false,
)

///|
/// Is a keypress one of the defined shortcut keys for this window.
/// Docs: <https://developer.android.com/reference/android/view/Window#isShortcutKey(int,%20android.view.KeyEvent)>
pub fn[T : IsKeyEvent] Window::is_shortcut_key(
  self : Window,
  key_code : Int32,
  event : T,
) -> Bool {
  let args = m_window__is_shortcut_key.borrow_args(2)
  args.set_i32(0, key_code)
  let held1 = event.as_key_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_window__is_shortcut_key.invoke_bool(self.0, args)
  m_window__is_shortcut_key.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_window__is_status_bar_contrast_enforced : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"isStatusBarContrastEnforced", b"()Z", false,
)

///|
/// Returns whether the system is ensuring that the status bar has enough contrast when a fully transparent background is requested.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Window#isStatusBarContrastEnforced()>
pub fn Window::is_status_bar_contrast_enforced(
  self : Window,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_window__is_status_bar_contrast_enforced.invoke_bool_0(self.0)
  value
}

///|
pub fn Window::is_status_bar_contrast_enforced_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_window__is_wide_color_gamut : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"isWideColorGamut", b"()Z", false,
)

///|
/// Returns true if this window's color mode is `ActivityInfo#COLOR_MODE_WIDE_COLOR_GAMUT`, the display has a wide color gamut and this device supports wide color gamut rendering.
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Window#isWideColorGamut()>
pub fn Window::is_wide_color_gamut(
  self : Window,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let value = m_window__is_wide_color_gamut.invoke_bool_0(self.0)
  value
}

///|
pub fn Window::is_wide_color_gamut_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_window__layout_inflater : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"getLayoutInflater", b"()Landroid/view/LayoutInflater;",
  false,
)

///|
/// Quick access to the `LayoutInflater` instance that this Window retrieved from its Context.
/// Docs: <https://developer.android.com/reference/android/view/Window#getLayoutInflater()>
pub fn Window::layout_inflater(self : Window) -> LayoutInflater {
  let value = m_window__layout_inflater.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutInflater::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutInflater::from_jobject(obj)
  }
}

///|
let m_window__local_features : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"getLocalFeatures", b"()I", false,
)

///|
/// Return the feature bits that are being implemented by this Window.
/// Docs: <https://developer.android.com/reference/android/view/Window#getLocalFeatures()>
pub fn Window::local_features(self : Window) -> Int32 {
  let value = m_window__local_features.invoke_i32_0(self.0)
  value
}

///|
let m_window__make_active : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"makeActive", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#makeActive()>
pub fn Window::make_active(self : Window) -> Unit {
  m_window__make_active.invoke_void_0(self.0)
}

///|
let m_window__media_controller : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"getMediaController", b"()Landroid/media/session/MediaController;",
  false,
)

///|
/// Gets the `MediaController` that was previously set.
/// Docs: <https://developer.android.com/reference/android/view/Window#getMediaController()>
pub fn Window::media_controller(
  self : Window,
) -> @AndroidMediaSession.MediaController? {
  let value = m_window__media_controller.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidMediaSession.MediaController::from_jobject(obj))
  }
}

///|
let m_window__navigation_bar_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"getNavigationBarColor", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#getNavigationBarColor()>
pub fn Window::navigation_bar_color(self : Window) -> Int32 {
  let value = m_window__navigation_bar_color.invoke_i32_0(self.0)
  value
}

///|
let m_window__navigation_bar_divider_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"getNavigationBarDividerColor", b"()I", false,
)

///|
/// Retrieves the color of the navigation bar divider.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Window#getNavigationBarDividerColor()>
pub fn Window::navigation_bar_divider_color(
  self : Window,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_window__navigation_bar_divider_color.invoke_i32_0(self.0)
  value
}

///|
pub fn Window::navigation_bar_divider_color_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_window__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"<init>", b"(Landroid/content/Context;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#Window(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] Window::new(context : T) -> Window {
  let made = m_window__new.invoke_new_obj(context.as_context().as_jobject())
  match made {
    Some(obj) => Window::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Window::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_window__on_active : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"onActive", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#onActive()>
pub fn Window::on_active(self : Window) -> Unit {
  m_window__on_active.invoke_void_0(self.0)
}

///|
let m_window__on_back_invoked_dispatcher : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"getOnBackInvokedDispatcher", b"()Landroid/window/OnBackInvokedDispatcher;",
  false,
)

///|
/// Returns the `OnBackInvokedDispatcher` instance associated with this window.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Window#getOnBackInvokedDispatcher()>
pub fn Window::on_back_invoked_dispatcher(
  self : Window,
) -> @AndroidWindow.OnBackInvokedDispatcher raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_window__on_back_invoked_dispatcher.invoke_obj_0(self.0)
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
pub fn Window::on_back_invoked_dispatcher_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_window__on_configuration_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"onConfigurationChanged", b"(Landroid/content/res/Configuration;)V",
  false,
)

///|
/// Should be called when the configuration is changed.
/// Docs: <https://developer.android.com/reference/android/view/Window#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] Window::on_configuration_changed(
  self : Window,
  new_config : T,
) -> Unit {
  m_window__on_configuration_changed.invoke_void_obj(
    self.0,
    new_config.as_configuration().as_jobject(),
  )
}

///|
let m_window__open_panel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"openPanel", b"(ILandroid/view/KeyEvent;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#openPanel(int,%20android.view.KeyEvent)>
pub fn[T : IsKeyEvent] Window::open_panel(
  self : Window,
  feature_id : Int32,
  event : T,
) -> Unit {
  m_window__open_panel.invoke_void_i32_obj(
    self.0,
    feature_id,
    event.as_key_event().as_jobject(),
  )
}

///|
let m_window__peek_decor_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"peekDecorView", b"()Landroid/view/View;", false,
)

///|
/// Retrieve the current decor view, but only if it has already been created; otherwise returns null.
/// Docs: <https://developer.android.com/reference/android/view/Window#peekDecorView()>
pub fn Window::peek_decor_view(self : Window) -> View? {
  let value = m_window__peek_decor_view.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(View::from_jobject(obj))
  }
}

///|
let m_window__perform_context_menu_identifier_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"performContextMenuIdentifierAction", b"(II)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#performContextMenuIdentifierAction(int,%20int)>
pub fn Window::perform_context_menu_identifier_action(
  self : Window,
  id : Int32,
  flags : Int32,
) -> Bool {
  let args = m_window__perform_context_menu_identifier_action.borrow_args(2)
  args.set_i32(0, id)
  args.set_i32(1, flags)
  let value = m_window__perform_context_menu_identifier_action.invoke_bool(
    self.0,
    args,
  )
  m_window__perform_context_menu_identifier_action.release_args()
  value
}

///|
let m_window__perform_panel_identifier_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"performPanelIdentifierAction", b"(III)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#performPanelIdentifierAction(int,%20int,%20int)>
pub fn Window::perform_panel_identifier_action(
  self : Window,
  feature_id : Int32,
  id : Int32,
  flags : Int32,
) -> Bool {
  let args = m_window__perform_panel_identifier_action.borrow_args(3)
  args.set_i32(0, feature_id)
  args.set_i32(1, id)
  args.set_i32(2, flags)
  let value = m_window__perform_panel_identifier_action.invoke_bool(
    self.0,
    args,
  )
  m_window__perform_panel_identifier_action.release_args()
  value
}

///|
let m_window__perform_panel_shortcut : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"performPanelShortcut", b"(IILandroid/view/KeyEvent;I)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#performPanelShortcut(int,%20int,%20android.view.KeyEvent,%20int)>
pub fn[T : IsKeyEvent] Window::perform_panel_shortcut(
  self : Window,
  feature_id : Int32,
  key_code : Int32,
  event : T,
  flags : Int32,
) -> Bool {
  let args = m_window__perform_panel_shortcut.borrow_args(4)
  args.set_i32(0, feature_id)
  args.set_i32(1, key_code)
  let held2 = event.as_key_event().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, flags)
  let value = m_window__perform_panel_shortcut.invoke_bool(self.0, args)
  m_window__perform_panel_shortcut.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_window__reenter_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"getReenterTransition", b"()Landroid/transition/Transition;",
  false,
)

///|
/// Returns the Transition that will be used to move Views in to the scene when returning from a previously-started Activity.
/// Docs: <https://developer.android.com/reference/android/view/Window#getReenterTransition()>
pub fn Window::reenter_transition(
  self : Window,
) -> @AndroidTransition.Transition? {
  let value = m_window__reenter_transition.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidTransition.Transition::from_jobject(obj))
  }
}

///|
let m_window__register_scroll_capture_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"registerScrollCaptureCallback", b"(Landroid/view/ScrollCaptureCallback;)V",
  false,
)

///|
/// Used to provide scroll capture support for an arbitrary window.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Window#registerScrollCaptureCallback(android.view.ScrollCaptureCallback)>
pub fn[T : IsScrollCaptureCallback] Window::register_scroll_capture_callback(
  self : Window,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_window__register_scroll_capture_callback.invoke_void_obj(
    self.0,
    callback.as_scroll_capture_callback().as_jobject(),
  )
}

///|
pub fn Window::register_scroll_capture_callback_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_window__remove_on_frame_metrics_available_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"removeOnFrameMetricsAvailableListener", b"(Landroid/view/Window$OnFrameMetricsAvailableListener;)V",
  false,
)

///|
/// Remove observer and stop listening to frame stats for this window.
/// Docs: <https://developer.android.com/reference/android/view/Window#removeOnFrameMetricsAvailableListener(android.view.Window.OnFrameMetricsAvailableListener)>
pub fn[T : IsWindow_OnFrameMetricsAvailableListener] Window::remove_on_frame_metrics_available_listener(
  self : Window,
  listener : T,
) -> Unit {
  m_window__remove_on_frame_metrics_available_listener.invoke_void_obj(
    self.0,
    listener.as_window_on_frame_metrics_available_listener().as_jobject(),
  )
}

///|
let m_window__request_feature : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"requestFeature", b"(I)Z", false,
)

///|
/// Enable extended screen features.
/// Docs: <https://developer.android.com/reference/android/view/Window#requestFeature(int)>
pub fn Window::request_feature(self : Window, feature_id : Int32) -> Bool {
  let value = m_window__request_feature.invoke_bool_i32(self.0, feature_id)
  value
}

///|
let m_window__require_view_by_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"requireViewById", b"(I)Landroid/view/View;", false,
)

///|
/// Finds a view that was identified by the `android:id` XML attribute that was processed in `android.app.Activity#onCreate`, or throws an IllegalArgumentException if the ID is invalid,
/// signature: <T:Landroid/view/View;>(I)TT;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Window#requireViewById(int)>
pub fn Window::require_view_by_id(
  self : Window,
  id : Int32,
) -> View raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_window__require_view_by_id.invoke_obj_i32(self.0, id)
  match value {
    None => {
      @JniRuntime.abort_null()
      View::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => View::from_jobject(obj)
  }
}

///|
pub fn Window::require_view_by_id_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_window__restore_hierarchy_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"restoreHierarchyState", b"(Landroid/os/Bundle;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#restoreHierarchyState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Window::restore_hierarchy_state(
  self : Window,
  saved_instance_state : T,
) -> Unit {
  m_window__restore_hierarchy_state.invoke_void_obj(
    self.0,
    saved_instance_state.as_bundle().as_jobject(),
  )
}

///|
let m_window__return_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"getReturnTransition", b"()Landroid/transition/Transition;",
  false,
)

///|
/// Returns the Transition that will be used to move Views out of the scene when the Window is preparing to close, for example after a call to `android.app.Activity#finishAfterTransition()`.
/// Docs: <https://developer.android.com/reference/android/view/Window#getReturnTransition()>
pub fn Window::return_transition(
  self : Window,
) -> @AndroidTransition.Transition? {
  let value = m_window__return_transition.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidTransition.Transition::from_jobject(obj))
  }
}

///|
let m_window__root_surface_control : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"getRootSurfaceControl", b"()Landroid/view/AttachedSurfaceControl;",
  false,
)

///|
/// This will be null before a content view is added, e.g.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Window#getRootSurfaceControl()>
pub fn Window::root_surface_control(
  self : Window,
) -> AttachedSurfaceControl? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_window__root_surface_control.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AttachedSurfaceControl::from_jobject(obj))
  }
}

///|
pub fn Window::root_surface_control_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_window__save_hierarchy_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"saveHierarchyState", b"()Landroid/os/Bundle;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#saveHierarchyState()>
pub fn Window::save_hierarchy_state(self : Window) -> @AndroidOs.Bundle? {
  let value = m_window__save_hierarchy_state.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_window__set_allow_enter_transition_overlap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setAllowEnterTransitionOverlap", b"(Z)V", false,
)

///|
/// Controls how the transition set in `#setEnterTransition(android.transition.Transition)` overlaps with the exit transition of the calling Activity.
/// Docs: <https://developer.android.com/reference/android/view/Window#setAllowEnterTransitionOverlap(boolean)>
pub fn Window::set_allow_enter_transition_overlap(
  self : Window,
  allow : Bool,
) -> Unit {
  m_window__set_allow_enter_transition_overlap.invoke_void_bool(self.0, allow)
}

///|
let m_window__set_allow_return_transition_overlap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setAllowReturnTransitionOverlap", b"(Z)V", false,
)

///|
/// Controls how the transition set in `#setExitTransition(android.transition.Transition)` overlaps with the exit transition of the called Activity when reentering after if finishes.
/// Docs: <https://developer.android.com/reference/android/view/Window#setAllowReturnTransitionOverlap(boolean)>
pub fn Window::set_allow_return_transition_overlap(
  self : Window,
  allow : Bool,
) -> Unit {
  m_window__set_allow_return_transition_overlap.invoke_void_bool(self.0, allow)
}

///|
let m_window__set_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setAttributes", b"(Landroid/view/WindowManager$LayoutParams;)V",
  false,
)

///|
/// Specify custom window attributes.
/// Docs: <https://developer.android.com/reference/android/view/Window#setAttributes(android.view.WindowManager.LayoutParams)>
pub fn[T : IsWindowManager_LayoutParams] Window::set_attributes(
  self : Window,
  a : T,
) -> Unit {
  m_window__set_attributes.invoke_void_obj(
    self.0,
    a.as_window_manager_layout_params().as_jobject(),
  )
}

///|
let m_window__set_background_blur_radius : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setBackgroundBlurRadius", b"(I)V", false,
)

///|
/// Blurs the screen behind the window within the bounds of the window.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Window#setBackgroundBlurRadius(int)>
pub fn Window::set_background_blur_radius(
  self : Window,
  blur_radius : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_window__set_background_blur_radius.invoke_void_i32(self.0, blur_radius)
}

///|
pub fn Window::set_background_blur_radius_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_window__set_background_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setBackgroundDrawable", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Change the background of this window to a custom Drawable.
/// Docs: <https://developer.android.com/reference/android/view/Window#setBackgroundDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] Window::set_background_drawable(
  self : Window,
  drawable : T,
) -> Unit {
  m_window__set_background_drawable.invoke_void_obj(
    self.0,
    drawable.as_drawable().as_jobject(),
  )
}

///|
let m_window__set_background_drawable_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setBackgroundDrawableResource", b"(I)V", false,
)

///|
/// Change the background of this window to a Drawable resource.
/// Docs: <https://developer.android.com/reference/android/view/Window#setBackgroundDrawableResource(int)>
pub fn Window::set_background_drawable_resource(
  self : Window,
  res_id : Int32,
) -> Unit {
  m_window__set_background_drawable_resource.invoke_void_i32(self.0, res_id)
}

///|
let m_window__set_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setCallback", b"(Landroid/view/Window$Callback;)V", false,
)

///|
/// Set the Callback interface for this window, used to intercept key events and other dynamic operations in the window.
/// Docs: <https://developer.android.com/reference/android/view/Window#setCallback(android.view.Window.Callback)>
pub fn[T : IsWindow_Callback] Window::set_callback(
  self : Window,
  callback : T,
) -> Unit {
  m_window__set_callback.invoke_void_obj(
    self.0,
    callback.as_window_callback().as_jobject(),
  )
}

///|
let m_window__set_child_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setChildDrawable", b"(ILandroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#setChildDrawable(int,%20android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] Window::set_child_drawable(
  self : Window,
  feature_id : Int32,
  drawable : T,
) -> Unit {
  m_window__set_child_drawable.invoke_void_i32_obj(
    self.0,
    feature_id,
    drawable.as_drawable().as_jobject(),
  )
}

///|
let m_window__set_child_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setChildInt", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#setChildInt(int,%20int)>
pub fn Window::set_child_int(
  self : Window,
  feature_id : Int32,
  value : Int32,
) -> Unit {
  m_window__set_child_int.invoke_void_i32_i32(self.0, feature_id, value)
}

///|
let m_window__set_clip_to_outline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setClipToOutline", b"(Z)V", false,
)

///|
/// Sets whether window content should be clipped to the outline of the window background.
/// Docs: <https://developer.android.com/reference/android/view/Window#setClipToOutline(boolean)>
pub fn Window::set_clip_to_outline(
  self : Window,
  clip_to_outline : Bool,
) -> Unit {
  m_window__set_clip_to_outline.invoke_void_bool(self.0, clip_to_outline)
}

///|
let m_window__set_color_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setColorMode", b"(I)V", false,
)

///|
/// Sets the requested color mode of the window.
/// Docs: <https://developer.android.com/reference/android/view/Window#setColorMode(int)>
pub fn Window::set_color_mode(self : Window, color_mode : Int32) -> Unit {
  m_window__set_color_mode.invoke_void_i32(self.0, color_mode)
}

///|
let m_window__set_container : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setContainer", b"(Landroid/view/Window;)V", false,
)

///|
/// Set the container for this window.
/// Docs: <https://developer.android.com/reference/android/view/Window#setContainer(android.view.Window)>
pub fn[T : IsWindow] Window::set_container(
  self : Window,
  container : T,
) -> Unit {
  m_window__set_container.invoke_void_obj(
    self.0,
    container.as_window().as_jobject(),
  )
}

///|
let m_window__set_content_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setContentView", b"(Landroid/view/View;)V", false,
)

///|
/// Convenience for `#setContentView(View, android.view.ViewGroup.LayoutParams)` set the screen content to an explicit view.
/// Docs: <https://developer.android.com/reference/android/view/Window#setContentView(android.view.View)>
pub fn[T : IsView] Window::set_content_view(self : Window, view : T) -> Unit {
  m_window__set_content_view.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_window__set_content_view_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setContentView", b"(I)V", false,
)

///|
/// Convenience for `#setContentView(View, android.view.ViewGroup.LayoutParams)` to set the screen content from a layout resource.
/// Docs: <https://developer.android.com/reference/android/view/Window#setContentView(int)>
pub fn Window::set_content_view_int(
  self : Window,
  layout_res_id : Int32,
) -> Unit {
  m_window__set_content_view_int.invoke_void_i32(self.0, layout_res_id)
}

///|
let m_window__set_content_view_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setContentView", b"(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V",
  false,
)

///|
/// Set the screen content to an explicit view.
/// Docs: <https://developer.android.com/reference/android/view/Window#setContentView(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : IsView, T1 : IsViewGroup_LayoutParams] Window::set_content_view_layout_params(
  self : Window,
  view : T0,
  params : T1,
) -> Unit {
  m_window__set_content_view_layout_params.invoke_void_obj_obj(
    self.0,
    view.as_view().as_jobject(),
    params.as_view_group_layout_params().as_jobject(),
  )
}

///|
let m_window__set_decor_caption_shade : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setDecorCaptionShade", b"(I)V", false,
)

///|
/// Set what color should the caption controls be.
/// Docs: <https://developer.android.com/reference/android/view/Window#setDecorCaptionShade(int)>
pub fn Window::set_decor_caption_shade(
  self : Window,
  decor_caption_shade : Int32,
) -> Unit {
  m_window__set_decor_caption_shade.invoke_void_i32(self.0, decor_caption_shade)
}

///|
let m_window__set_decor_fits_system_windows : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setDecorFitsSystemWindows", b"(Z)V", false,
)

///|
/// Sets whether the decor view should fit root-level content views for `WindowInsets`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Window#setDecorFitsSystemWindows(boolean)>
pub fn Window::set_decor_fits_system_windows(
  self : Window,
  decor_fits_system_windows : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_window__set_decor_fits_system_windows.invoke_void_bool(
    self.0,
    decor_fits_system_windows,
  )
}

///|
pub fn Window::set_decor_fits_system_windows_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window__set_default_window_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setDefaultWindowFormat", b"(I)V", false,
)

///|
/// Set the default format of window, as per the PixelFormat types.
/// Docs: <https://developer.android.com/reference/android/view/Window#setDefaultWindowFormat(int)>
pub fn Window::set_default_window_format(self : Window, format : Int32) -> Unit {
  m_window__set_default_window_format.invoke_void_i32(self.0, format)
}

///|
let m_window__set_desired_hdr_headroom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setDesiredHdrHeadroom", b"(F)V", false,
)

///|
/// Sets the desired about of HDR headroom to be used when rendering as a ratio of targetHdrPeakBrightnessInNits / targetSdrWhitePointInNits.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Window#setDesiredHdrHeadroom(float)>
pub fn Window::set_desired_hdr_headroom(
  self : Window,
  desired_headroom : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_window__set_desired_hdr_headroom.invoke_void_f32(self.0, desired_headroom)
}

///|
pub fn Window::set_desired_hdr_headroom_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_window__set_dim_amount : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setDimAmount", b"(F)V", false,
)

///|
/// Set the amount of dim behind the window when using `WindowManager.LayoutParams#FLAG_DIM_BEHIND`.
/// Docs: <https://developer.android.com/reference/android/view/Window#setDimAmount(float)>
pub fn Window::set_dim_amount(self : Window, amount : Float) -> Unit {
  m_window__set_dim_amount.invoke_void_f32(self.0, amount)
}

///|
let m_window__set_elevation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setElevation", b"(F)V", false,
)

///|
/// Sets the window elevation.
/// Docs: <https://developer.android.com/reference/android/view/Window#setElevation(float)>
pub fn Window::set_elevation(self : Window, elevation : Float) -> Unit {
  m_window__set_elevation.invoke_void_f32(self.0, elevation)
}

///|
let m_window__set_enter_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setEnterTransition", b"(Landroid/transition/Transition;)V",
  false,
)

///|
/// Sets the Transition that will be used to move Views into the initial scene.
/// Docs: <https://developer.android.com/reference/android/view/Window#setEnterTransition(android.transition.Transition)>
pub fn[T : @AndroidTransition.IsTransition] Window::set_enter_transition(
  self : Window,
  transition : T,
) -> Unit {
  m_window__set_enter_transition.invoke_void_obj(
    self.0,
    transition.as_transition().as_jobject(),
  )
}

///|
let m_window__set_exit_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setExitTransition", b"(Landroid/transition/Transition;)V",
  false,
)

///|
/// Sets the Transition that will be used to move Views out of the scene when starting a new Activity.
/// Docs: <https://developer.android.com/reference/android/view/Window#setExitTransition(android.transition.Transition)>
pub fn[T : @AndroidTransition.IsTransition] Window::set_exit_transition(
  self : Window,
  transition : T,
) -> Unit {
  m_window__set_exit_transition.invoke_void_obj(
    self.0,
    transition.as_transition().as_jobject(),
  )
}

///|
let m_window__set_feature_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setFeatureDrawable", b"(ILandroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Set an explicit Drawable value for feature of this window.
/// Docs: <https://developer.android.com/reference/android/view/Window#setFeatureDrawable(int,%20android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] Window::set_feature_drawable(
  self : Window,
  feature_id : Int32,
  drawable : T,
) -> Unit {
  m_window__set_feature_drawable.invoke_void_i32_obj(
    self.0,
    feature_id,
    drawable.as_drawable().as_jobject(),
  )
}

///|
let m_window__set_feature_drawable_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setFeatureDrawableAlpha", b"(II)V", false,
)

///|
/// Set a custom alpha value for the given drawable feature, controlling how much the background is visible through it.
/// Docs: <https://developer.android.com/reference/android/view/Window#setFeatureDrawableAlpha(int,%20int)>
pub fn Window::set_feature_drawable_alpha(
  self : Window,
  feature_id : Int32,
  alpha : Int32,
) -> Unit {
  m_window__set_feature_drawable_alpha.invoke_void_i32_i32(
    self.0,
    feature_id,
    alpha,
  )
}

///|
let m_window__set_feature_drawable_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setFeatureDrawableResource", b"(II)V", false,
)

///|
/// Set the value for a drawable feature of this window, from a resource identifier.
/// Docs: <https://developer.android.com/reference/android/view/Window#setFeatureDrawableResource(int,%20int)>
pub fn Window::set_feature_drawable_resource(
  self : Window,
  feature_id : Int32,
  res_id : Int32,
) -> Unit {
  m_window__set_feature_drawable_resource.invoke_void_i32_i32(
    self.0,
    feature_id,
    res_id,
  )
}

///|
let m_window__set_feature_drawable_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setFeatureDrawableUri", b"(ILandroid/net/Uri;)V", false,
)

///|
/// Set the value for a drawable feature of this window, from a URI.
/// Docs: <https://developer.android.com/reference/android/view/Window#setFeatureDrawableUri(int,%20android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] Window::set_feature_drawable_uri(
  self : Window,
  feature_id : Int32,
  uri : T,
) -> Unit {
  m_window__set_feature_drawable_uri.invoke_void_i32_obj(
    self.0,
    feature_id,
    uri.as_uri().as_jobject(),
  )
}

///|
let m_window__set_feature_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setFeatureInt", b"(II)V", false,
)

///|
/// Set the integer value for a feature.
/// Docs: <https://developer.android.com/reference/android/view/Window#setFeatureInt(int,%20int)>
pub fn Window::set_feature_int(
  self : Window,
  feature_id : Int32,
  value : Int32,
) -> Unit {
  m_window__set_feature_int.invoke_void_i32_i32(self.0, feature_id, value)
}

///|
let m_window__set_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setFlags", b"(II)V", false,
)

///|
/// Set the flags of the window, as per the `WindowManager.LayoutParams WindowManager.LayoutParams` flags.
/// Docs: <https://developer.android.com/reference/android/view/Window#setFlags(int,%20int)>
pub fn Window::set_flags(self : Window, flags : Int32, mask : Int32) -> Unit {
  m_window__set_flags.invoke_void_i32_i32(self.0, flags, mask)
}

///|
let m_window__set_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setFormat", b"(I)V", false,
)

///|
/// Set the format of window, as per the PixelFormat types.
/// Docs: <https://developer.android.com/reference/android/view/Window#setFormat(int)>
pub fn Window::set_format(self : Window, format : Int32) -> Unit {
  m_window__set_format.invoke_void_i32(self.0, format)
}

///|
let m_window__set_frame_rate_boost_on_touch_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setFrameRateBoostOnTouchEnabled", b"(Z)V", false,
)

///|
/// Sets whether the frame rate touch boost is enabled for this Window.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Window#setFrameRateBoostOnTouchEnabled(boolean)>
pub fn Window::set_frame_rate_boost_on_touch_enabled(
  self : Window,
  enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_window__set_frame_rate_boost_on_touch_enabled.invoke_void_bool(
    self.0,
    enabled,
  )
}

///|
pub fn Window::set_frame_rate_boost_on_touch_enabled_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_window__set_frame_rate_power_savings_balanced : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setFrameRatePowerSavingsBalanced", b"(Z)V", false,
)

///|
/// Set whether frameratepowersavingsbalance is enabled for this Window.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Window#setFrameRatePowerSavingsBalanced(boolean)>
pub fn Window::set_frame_rate_power_savings_balanced(
  self : Window,
  enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_window__set_frame_rate_power_savings_balanced.invoke_void_bool(
    self.0,
    enabled,
  )
}

///|
pub fn Window::set_frame_rate_power_savings_balanced_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_window__set_gravity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setGravity", b"(I)V", false,
)

///|
/// Set the gravity of the window, as per the Gravity constants.
/// Docs: <https://developer.android.com/reference/android/view/Window#setGravity(int)>
pub fn Window::set_gravity(self : Window, gravity : Int32) -> Unit {
  m_window__set_gravity.invoke_void_i32(self.0, gravity)
}

///|
let m_window__set_hide_overlay_windows : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setHideOverlayWindows", b"(Z)V", false,
)

///|
/// Prevent non-system overlay windows from being drawn on top of this window.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Window#setHideOverlayWindows(boolean)>
pub fn Window::set_hide_overlay_windows(
  self : Window,
  hide : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_window__set_hide_overlay_windows.invoke_void_bool(self.0, hide)
}

///|
pub fn Window::set_hide_overlay_windows_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_window__set_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setIcon", b"(I)V", false,
)

///|
/// Set the primary icon for this window.
/// Docs: <https://developer.android.com/reference/android/view/Window#setIcon(int)>
pub fn Window::set_icon(self : Window, res_id : Int32) -> Unit {
  m_window__set_icon.invoke_void_i32(self.0, res_id)
}

///|
let m_window__set_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setLayout", b"(II)V", false,
)

///|
/// Set the width and height layout parameters of the window.
/// Docs: <https://developer.android.com/reference/android/view/Window#setLayout(int,%20int)>
pub fn Window::set_layout(self : Window, width : Int32, height : Int32) -> Unit {
  m_window__set_layout.invoke_void_i32_i32(self.0, width, height)
}

///|
let m_window__set_local_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setLocalFocus", b"(ZZ)V", false,
)

///|
/// Set focus locally. The window should have the `WindowManager.LayoutParams#FLAG_LOCAL_FOCUS_MODE` flag set already.
/// Docs: <https://developer.android.com/reference/android/view/Window#setLocalFocus(boolean,%20boolean)>
pub fn Window::set_local_focus(
  self : Window,
  has_focus : Bool,
  in_touch_mode : Bool,
) -> Unit {
  let args = m_window__set_local_focus.borrow_args(2)
  args.set_bool(0, has_focus)
  args.set_bool(1, in_touch_mode)
  m_window__set_local_focus.invoke_void(self.0, args)
  m_window__set_local_focus.release_args()
}

///|
let m_window__set_logo : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setLogo", b"(I)V", false,
)

///|
/// Set the logo for this window.
/// Docs: <https://developer.android.com/reference/android/view/Window#setLogo(int)>
pub fn Window::set_logo(self : Window, res_id : Int32) -> Unit {
  m_window__set_logo.invoke_void_i32(self.0, res_id)
}

///|
let m_window__set_media_controller : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setMediaController", b"(Landroid/media/session/MediaController;)V",
  false,
)

///|
/// Sets a `MediaController` to send media keys and volume changes to.
/// Docs: <https://developer.android.com/reference/android/view/Window#setMediaController(android.media.session.MediaController)>
pub fn[T : @AndroidMediaSession.IsMediaController] Window::set_media_controller(
  self : Window,
  controller : T,
) -> Unit {
  m_window__set_media_controller.invoke_void_obj(
    self.0,
    controller.as_media_controller().as_jobject(),
  )
}

///|
let m_window__set_navigation_bar_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setNavigationBarColor", b"(I)V", false,
)

///|
/// Sets the color of the navigation bar to `color`.
/// Docs: <https://developer.android.com/reference/android/view/Window#setNavigationBarColor(int)>
pub fn Window::set_navigation_bar_color(self : Window, color : Int32) -> Unit {
  m_window__set_navigation_bar_color.invoke_void_i32(self.0, color)
}

///|
let m_window__set_navigation_bar_contrast_enforced : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setNavigationBarContrastEnforced", b"(Z)V", false,
)

///|
/// Sets whether the system should ensure that the navigation bar has enough contrast when a fully transparent background is requested.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Window#setNavigationBarContrastEnforced(boolean)>
pub fn Window::set_navigation_bar_contrast_enforced(
  self : Window,
  enforce_contrast : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_window__set_navigation_bar_contrast_enforced.invoke_void_bool(
    self.0,
    enforce_contrast,
  )
}

///|
pub fn Window::set_navigation_bar_contrast_enforced_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_window__set_navigation_bar_divider_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setNavigationBarDividerColor", b"(I)V", false,
)

///|
/// Shows a thin line of the specified color between the navigation bar and the app content.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Window#setNavigationBarDividerColor(int)>
pub fn Window::set_navigation_bar_divider_color(
  self : Window,
  divider_color : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_window__set_navigation_bar_divider_color.invoke_void_i32(
    self.0,
    divider_color,
  )
}

///|
pub fn Window::set_navigation_bar_divider_color_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_window__set_prefer_minimal_post_processing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setPreferMinimalPostProcessing", b"(Z)V", false,
)

///|
/// If `isPreferred` is true, this method requests that the connected display does minimal post processing when this window is visible on the screen.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Window#setPreferMinimalPostProcessing(boolean)>
pub fn Window::set_prefer_minimal_post_processing(
  self : Window,
  is_preferred : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_window__set_prefer_minimal_post_processing.invoke_void_bool(
    self.0,
    is_preferred,
  )
}

///|
pub fn Window::set_prefer_minimal_post_processing_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window__set_reenter_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setReenterTransition", b"(Landroid/transition/Transition;)V",
  false,
)

///|
/// Sets the Transition that will be used to move Views in to the scene when returning from a previously-started Activity.
/// Docs: <https://developer.android.com/reference/android/view/Window#setReenterTransition(android.transition.Transition)>
pub fn[T : @AndroidTransition.IsTransition] Window::set_reenter_transition(
  self : Window,
  transition : T,
) -> Unit {
  m_window__set_reenter_transition.invoke_void_obj(
    self.0,
    transition.as_transition().as_jobject(),
  )
}

///|
let m_window__set_resizing_caption_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setResizingCaptionDrawable", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Set the drawable that is drawn underneath the caption during the resizing.
/// Docs: <https://developer.android.com/reference/android/view/Window#setResizingCaptionDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] Window::set_resizing_caption_drawable(
  self : Window,
  drawable : T,
) -> Unit {
  m_window__set_resizing_caption_drawable.invoke_void_obj(
    self.0,
    drawable.as_drawable().as_jobject(),
  )
}

///|
let m_window__set_restricted_caption_area_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setRestrictedCaptionAreaListener", b"(Landroid/view/Window$OnRestrictedCaptionAreaChangedListener;)V",
  false,
)

///|
/// Set a callback for changes of area where caption will draw its content.
/// Docs: <https://developer.android.com/reference/android/view/Window#setRestrictedCaptionAreaListener(android.view.Window.OnRestrictedCaptionAreaChangedListener)>
pub fn[T : IsWindow_OnRestrictedCaptionAreaChangedListener] Window::set_restricted_caption_area_listener(
  self : Window,
  listener : T,
) -> Unit {
  m_window__set_restricted_caption_area_listener.invoke_void_obj(
    self.0,
    listener
    .as_window_on_restricted_caption_area_changed_listener()
    .as_jobject(),
  )
}

///|
let m_window__set_return_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setReturnTransition", b"(Landroid/transition/Transition;)V",
  false,
)

///|
/// Sets the Transition that will be used to move Views out of the scene when the Window is preparing to close, for example after a call to `android.app.Activity#finishAfterTransition()`.
/// Docs: <https://developer.android.com/reference/android/view/Window#setReturnTransition(android.transition.Transition)>
pub fn[T : @AndroidTransition.IsTransition] Window::set_return_transition(
  self : Window,
  transition : T,
) -> Unit {
  m_window__set_return_transition.invoke_void_obj(
    self.0,
    transition.as_transition().as_jobject(),
  )
}

///|
let m_window__set_shared_element_enter_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setSharedElementEnterTransition", b"(Landroid/transition/Transition;)V",
  false,
)

///|
/// Sets the Transition that will be used for shared elements transferred into the content Scene.
/// Docs: <https://developer.android.com/reference/android/view/Window#setSharedElementEnterTransition(android.transition.Transition)>
pub fn[T : @AndroidTransition.IsTransition] Window::set_shared_element_enter_transition(
  self : Window,
  transition : T,
) -> Unit {
  m_window__set_shared_element_enter_transition.invoke_void_obj(
    self.0,
    transition.as_transition().as_jobject(),
  )
}

///|
let m_window__set_shared_element_exit_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setSharedElementExitTransition", b"(Landroid/transition/Transition;)V",
  false,
)

///|
/// Sets the Transition that will be used for shared elements after starting a new Activity before the shared elements are transferred to the called Activity.
/// Docs: <https://developer.android.com/reference/android/view/Window#setSharedElementExitTransition(android.transition.Transition)>
pub fn[T : @AndroidTransition.IsTransition] Window::set_shared_element_exit_transition(
  self : Window,
  transition : T,
) -> Unit {
  m_window__set_shared_element_exit_transition.invoke_void_obj(
    self.0,
    transition.as_transition().as_jobject(),
  )
}

///|
let m_window__set_shared_element_reenter_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setSharedElementReenterTransition", b"(Landroid/transition/Transition;)V",
  false,
)

///|
/// Sets the Transition that will be used for shared elements reentering from a started Activity after it has returned the shared element to it start location.
/// Docs: <https://developer.android.com/reference/android/view/Window#setSharedElementReenterTransition(android.transition.Transition)>
pub fn[T : @AndroidTransition.IsTransition] Window::set_shared_element_reenter_transition(
  self : Window,
  transition : T,
) -> Unit {
  m_window__set_shared_element_reenter_transition.invoke_void_obj(
    self.0,
    transition.as_transition().as_jobject(),
  )
}

///|
let m_window__set_shared_element_return_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setSharedElementReturnTransition", b"(Landroid/transition/Transition;)V",
  false,
)

///|
/// Sets the Transition that will be used for shared elements transferred back to a calling Activity.
/// Docs: <https://developer.android.com/reference/android/view/Window#setSharedElementReturnTransition(android.transition.Transition)>
pub fn[T : @AndroidTransition.IsTransition] Window::set_shared_element_return_transition(
  self : Window,
  transition : T,
) -> Unit {
  m_window__set_shared_element_return_transition.invoke_void_obj(
    self.0,
    transition.as_transition().as_jobject(),
  )
}

///|
let m_window__set_shared_elements_use_overlay : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setSharedElementsUseOverlay", b"(Z)V", false,
)

///|
/// Sets whether or not shared elements should use an Overlay during shared element transitions.
/// Docs: <https://developer.android.com/reference/android/view/Window#setSharedElementsUseOverlay(boolean)>
pub fn Window::set_shared_elements_use_overlay(
  self : Window,
  shared_elements_use_overlay : Bool,
) -> Unit {
  m_window__set_shared_elements_use_overlay.invoke_void_bool(
    self.0,
    shared_elements_use_overlay,
  )
}

///|
let m_window__set_soft_input_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setSoftInputMode", b"(I)V", false,
)

///|
/// Specify an explicit soft input mode to use for the window, as per `WindowManager.LayoutParams#softInputMode` WindowManager.LayoutParams.softInputMode}.
/// Docs: <https://developer.android.com/reference/android/view/Window#setSoftInputMode(int)>
pub fn Window::set_soft_input_mode(self : Window, mode : Int32) -> Unit {
  m_window__set_soft_input_mode.invoke_void_i32(self.0, mode)
}

///|
let m_window__set_status_bar_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setStatusBarColor", b"(I)V", false,
)

///|
/// Sets the color of the status bar to `color`.
/// Docs: <https://developer.android.com/reference/android/view/Window#setStatusBarColor(int)>
pub fn Window::set_status_bar_color(self : Window, color : Int32) -> Unit {
  m_window__set_status_bar_color.invoke_void_i32(self.0, color)
}

///|
let m_window__set_status_bar_contrast_enforced : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setStatusBarContrastEnforced", b"(Z)V", false,
)

///|
/// Sets whether the system should ensure that the status bar has enough contrast when a fully transparent background is requested.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Window#setStatusBarContrastEnforced(boolean)>
pub fn Window::set_status_bar_contrast_enforced(
  self : Window,
  ensure_contrast : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_window__set_status_bar_contrast_enforced.invoke_void_bool(
    self.0,
    ensure_contrast,
  )
}

///|
pub fn Window::set_status_bar_contrast_enforced_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_window__set_sustained_performance_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setSustainedPerformanceMode", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#setSustainedPerformanceMode(boolean)>
pub fn Window::set_sustained_performance_mode(
  self : Window,
  enable : Bool,
) -> Unit {
  m_window__set_sustained_performance_mode.invoke_void_bool(self.0, enable)
}

///|
let m_window__set_system_gesture_exclusion_rects : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setSystemGestureExclusionRects", b"(Ljava/util/List;)V",
  false,
)

///|
/// Sets a list of areas within this window's coordinate space where the system should not intercept touch or other pointing device gestures.
/// signature: (Ljava/util/List<Landroid/graphics/Rect;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Window#setSystemGestureExclusionRects(java.util.List)>
pub fn[T : @JavaUtil.IsList] Window::set_system_gesture_exclusion_rects(
  self : Window,
  rects : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_window__set_system_gesture_exclusion_rects.invoke_void_obj(
    self.0,
    rects.as_list().as_jobject(),
  )
}

///|
pub fn Window::set_system_gesture_exclusion_rects_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_window__set_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setTitle", b"(Ljava/lang/CharSequence;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#setTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Window::set_title(
  self : Window,
  title : T,
) -> Unit {
  m_window__set_title.invoke_void_obj(self.0, title.to_char_sequence())
}

///|
let m_window__set_title_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setTitleColor", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#setTitleColor(int)>
pub fn Window::set_title_color(self : Window, text_color : Int32) -> Unit {
  m_window__set_title_color.invoke_void_i32(self.0, text_color)
}

///|
let m_window__set_transition_background_fade_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setTransitionBackgroundFadeDuration", b"(J)V", false,
)

///|
/// Sets the duration, in milliseconds, of the window background fade when transitioning into or away from an Activity when called with an Activity Transition.
/// Docs: <https://developer.android.com/reference/android/view/Window#setTransitionBackgroundFadeDuration(long)>
pub fn Window::set_transition_background_fade_duration(
  self : Window,
  fade_duration_millis : Int64,
) -> Unit {
  m_window__set_transition_background_fade_duration.invoke_void_i64(
    self.0,
    fade_duration_millis,
  )
}

///|
let m_window__set_transition_manager : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setTransitionManager", b"(Landroid/transition/TransitionManager;)V",
  false,
)

///|
/// Set the `TransitionManager` to use for default transitions in this window.
/// Docs: <https://developer.android.com/reference/android/view/Window#setTransitionManager(android.transition.TransitionManager)>
pub fn[T : @AndroidTransition.IsTransitionManager] Window::set_transition_manager(
  self : Window,
  tm : T,
) -> Unit {
  m_window__set_transition_manager.invoke_void_obj(
    self.0,
    tm.as_transition_manager().as_jobject(),
  )
}

///|
let m_window__set_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setType", b"(I)V", false,
)

///|
/// Set the type of the window, as per the WindowManager.LayoutParams types.
/// Docs: <https://developer.android.com/reference/android/view/Window#setType(int)>
pub fn Window::set_type(self : Window, type_ : Int32) -> Unit {
  m_window__set_type.invoke_void_i32(self.0, type_)
}

///|
let m_window__set_ui_options : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setUiOptions", b"(I)V", false,
)

///|
/// Set extra options that will influence the UI for this window.
/// Docs: <https://developer.android.com/reference/android/view/Window#setUiOptions(int)>
pub fn Window::set_ui_options(self : Window, ui_options : Int32) -> Unit {
  m_window__set_ui_options.invoke_void_i32(self.0, ui_options)
}

///|
let m_window__set_ui_options_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setUiOptions", b"(II)V", false,
)

///|
/// Set extra options that will influence the UI for this window.
/// Docs: <https://developer.android.com/reference/android/view/Window#setUiOptions(int,%20int)>
pub fn Window::set_ui_options_int(
  self : Window,
  ui_options : Int32,
  mask : Int32,
) -> Unit {
  m_window__set_ui_options_int.invoke_void_i32_i32(self.0, ui_options, mask)
}

///|
let m_window__set_volume_control_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setVolumeControlStream", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#setVolumeControlStream(int)>
pub fn Window::set_volume_control_stream(
  self : Window,
  stream_type : Int32,
) -> Unit {
  m_window__set_volume_control_stream.invoke_void_i32(self.0, stream_type)
}

///|
let m_window__set_window_animations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setWindowAnimations", b"(I)V", false,
)

///|
/// Specify custom animations to use for the window, as per `WindowManager.LayoutParams#windowAnimations` WindowManager.LayoutParams.windowAnimations}.
/// Docs: <https://developer.android.com/reference/android/view/Window#setWindowAnimations(int)>
pub fn Window::set_window_animations(self : Window, res_id : Int32) -> Unit {
  m_window__set_window_animations.invoke_void_i32(self.0, res_id)
}

///|
let m_window__set_window_manager : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setWindowManager", b"(Landroid/view/WindowManager;Landroid/os/IBinder;Ljava/lang/String;)V",
  false,
)

///|
/// Set the window manager for use by this Window to, for example, display panels.
/// Docs: <https://developer.android.com/reference/android/view/Window#setWindowManager(android.view.WindowManager,%20android.os.IBinder,%20java.lang.String)>
pub fn[T0 : IsWindowManager, T1 : @AndroidOs.IsIBinder] Window::set_window_manager(
  self : Window,
  wm : T0,
  app_token : T1,
  app_name : String,
) -> Unit {
  let args = m_window__set_window_manager.borrow_args(3)
  let held0 = wm.as_window_manager().as_jobject()
  args.set_obj(0, held0)
  let held1 = app_token.as_i_binder().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, app_name)
  m_window__set_window_manager.invoke_void(self.0, args)
  args.drop_locals()
  m_window__set_window_manager.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_window__set_window_manager_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"setWindowManager", b"(Landroid/view/WindowManager;Landroid/os/IBinder;Ljava/lang/String;Z)V",
  false,
)

///|
/// Set the window manager for use by this Window to, for example, display panels.
/// Docs: <https://developer.android.com/reference/android/view/Window#setWindowManager(android.view.WindowManager,%20android.os.IBinder,%20java.lang.String,%20boolean)>
pub fn[T0 : IsWindowManager, T1 : @AndroidOs.IsIBinder] Window::set_window_manager_bool(
  self : Window,
  wm : T0,
  app_token : T1,
  app_name : String,
  hardware_accelerated : Bool,
) -> Unit {
  let args = m_window__set_window_manager_bool.borrow_args(4)
  let held0 = wm.as_window_manager().as_jobject()
  args.set_obj(0, held0)
  let held1 = app_token.as_i_binder().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, app_name)
  args.set_bool(3, hardware_accelerated)
  m_window__set_window_manager_bool.invoke_void(self.0, args)
  args.drop_locals()
  m_window__set_window_manager_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_window__shared_element_enter_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"getSharedElementEnterTransition", b"()Landroid/transition/Transition;",
  false,
)

///|
/// Returns the Transition that will be used for shared elements transferred into the content Scene.
/// Docs: <https://developer.android.com/reference/android/view/Window#getSharedElementEnterTransition()>
pub fn Window::shared_element_enter_transition(
  self : Window,
) -> @AndroidTransition.Transition? {
  let value = m_window__shared_element_enter_transition.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidTransition.Transition::from_jobject(obj))
  }
}

///|
let m_window__shared_element_exit_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"getSharedElementExitTransition", b"()Landroid/transition/Transition;",
  false,
)

///|
/// Returns the Transition to use for shared elements in the launching Window prior to transferring to the launched Activity's Window.
/// Docs: <https://developer.android.com/reference/android/view/Window#getSharedElementExitTransition()>
pub fn Window::shared_element_exit_transition(
  self : Window,
) -> @AndroidTransition.Transition? {
  let value = m_window__shared_element_exit_transition.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidTransition.Transition::from_jobject(obj))
  }
}

///|
let m_window__shared_element_reenter_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"getSharedElementReenterTransition", b"()Landroid/transition/Transition;",
  false,
)

///|
/// Returns the Transition that will be used for shared elements reentering from a started Activity after it has returned the shared element to it start location.
/// Docs: <https://developer.android.com/reference/android/view/Window#getSharedElementReenterTransition()>
pub fn Window::shared_element_reenter_transition(
  self : Window,
) -> @AndroidTransition.Transition? {
  let value = m_window__shared_element_reenter_transition.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidTransition.Transition::from_jobject(obj))
  }
}

///|
let m_window__shared_element_return_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"getSharedElementReturnTransition", b"()Landroid/transition/Transition;",
  false,
)

///|
/// Returns the Transition that will be used for shared elements transferred back to a calling Activity.
/// Docs: <https://developer.android.com/reference/android/view/Window#getSharedElementReturnTransition()>
pub fn Window::shared_element_return_transition(
  self : Window,
) -> @AndroidTransition.Transition? {
  let value = m_window__shared_element_return_transition.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidTransition.Transition::from_jobject(obj))
  }
}

///|
let m_window__shared_elements_use_overlay : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"getSharedElementsUseOverlay", b"()Z", false,
)

///|
/// Returns true when shared elements should use an Overlay during shared element transitions or false when they should animate as part of the normal View hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/Window#getSharedElementsUseOverlay()>
pub fn Window::shared_elements_use_overlay(self : Window) -> Bool {
  let value = m_window__shared_elements_use_overlay.invoke_bool_0(self.0)
  value
}

///|
let m_window__status_bar_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"getStatusBarColor", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#getStatusBarColor()>
pub fn Window::status_bar_color(self : Window) -> Int32 {
  let value = m_window__status_bar_color.invoke_i32_0(self.0)
  value
}

///|
let m_window__super_dispatch_generic_motion_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"superDispatchGenericMotionEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Used by custom windows, such as Dialog, to pass the generic motion event further down the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/Window#superDispatchGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] Window::super_dispatch_generic_motion_event(
  self : Window,
  event : T,
) -> Bool {
  let value = m_window__super_dispatch_generic_motion_event.invoke_bool_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_window__super_dispatch_key_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"superDispatchKeyEvent", b"(Landroid/view/KeyEvent;)Z",
  false,
)

///|
/// Used by custom windows, such as Dialog, to pass the key press event further down the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/Window#superDispatchKeyEvent(android.view.KeyEvent)>
pub fn[T : IsKeyEvent] Window::super_dispatch_key_event(
  self : Window,
  event : T,
) -> Bool {
  let value = m_window__super_dispatch_key_event.invoke_bool_obj(
    self.0,
    event.as_key_event().as_jobject(),
  )
  value
}

///|
let m_window__super_dispatch_key_shortcut_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"superDispatchKeyShortcutEvent", b"(Landroid/view/KeyEvent;)Z",
  false,
)

///|
/// Used by custom windows, such as Dialog, to pass the key shortcut press event further down the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/Window#superDispatchKeyShortcutEvent(android.view.KeyEvent)>
pub fn[T : IsKeyEvent] Window::super_dispatch_key_shortcut_event(
  self : Window,
  event : T,
) -> Bool {
  let value = m_window__super_dispatch_key_shortcut_event.invoke_bool_obj(
    self.0,
    event.as_key_event().as_jobject(),
  )
  value
}

///|
let m_window__super_dispatch_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"superDispatchTouchEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Used by custom windows, such as Dialog, to pass the touch screen event further down the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/Window#superDispatchTouchEvent(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] Window::super_dispatch_touch_event(
  self : Window,
  event : T,
) -> Bool {
  let value = m_window__super_dispatch_touch_event.invoke_bool_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_window__super_dispatch_trackball_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"superDispatchTrackballEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Used by custom windows, such as Dialog, to pass the trackball event further down the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/Window#superDispatchTrackballEvent(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] Window::super_dispatch_trackball_event(
  self : Window,
  event : T,
) -> Bool {
  let value = m_window__super_dispatch_trackball_event.invoke_bool_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_window__system_gesture_exclusion_rects : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"getSystemGestureExclusionRects", b"()Ljava/util/List;",
  false,
)

///|
/// Retrieve the list of areas within this window's coordinate space where the system should not intercept touch or other pointing device gestures.
/// signature: ()Ljava/util/List<Landroid/graphics/Rect;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Window#getSystemGestureExclusionRects()>
pub fn Window::system_gesture_exclusion_rects(
  self : Window,
) -> @JavaUtil.List[@AndroidGraphics.Rect] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_window__system_gesture_exclusion_rects.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn Window::system_gesture_exclusion_rects_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_window__take_input_queue : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"takeInputQueue", b"(Landroid/view/InputQueue$Callback;)V",
  false,
)

///|
/// Take ownership of this window's InputQueue.
/// Docs: <https://developer.android.com/reference/android/view/Window#takeInputQueue(android.view.InputQueue.Callback)>
pub fn[T : IsInputQueue_Callback] Window::take_input_queue(
  self : Window,
  callback : T,
) -> Unit {
  m_window__take_input_queue.invoke_void_obj(
    self.0,
    callback.as_input_queue_callback().as_jobject(),
  )
}

///|
let m_window__take_key_events : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"takeKeyEvents", b"(Z)V", false,
)

///|
/// Request that key events come to this activity.
/// Docs: <https://developer.android.com/reference/android/view/Window#takeKeyEvents(boolean)>
pub fn Window::take_key_events(self : Window, get : Bool) -> Unit {
  m_window__take_key_events.invoke_void_bool(self.0, get)
}

///|
let m_window__take_surface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"takeSurface", b"(Landroid/view/SurfaceHolder$Callback2;)V",
  false,
)

///|
/// Take ownership of this window's surface.
/// Docs: <https://developer.android.com/reference/android/view/Window#takeSurface(android.view.SurfaceHolder.Callback2)>
pub fn[T : IsSurfaceHolder_Callback2] Window::take_surface(
  self : Window,
  callback : T,
) -> Unit {
  m_window__take_surface.invoke_void_obj(
    self.0,
    callback.as_surface_holder_callback2().as_jobject(),
  )
}

///|
let m_window__toggle_panel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"togglePanel", b"(ILandroid/view/KeyEvent;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#togglePanel(int,%20android.view.KeyEvent)>
pub fn[T : IsKeyEvent] Window::toggle_panel(
  self : Window,
  feature_id : Int32,
  event : T,
) -> Unit {
  m_window__toggle_panel.invoke_void_i32_obj(
    self.0,
    feature_id,
    event.as_key_event().as_jobject(),
  )
}

///|
let m_window__transition_background_fade_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"getTransitionBackgroundFadeDuration", b"()J", false,
)

///|
/// Returns the duration, in milliseconds, of the window background fade when transitioning into or away from an Activity when called with an Activity Transition.
/// Docs: <https://developer.android.com/reference/android/view/Window#getTransitionBackgroundFadeDuration()>
pub fn Window::transition_background_fade_duration(self : Window) -> Int64 {
  let value = m_window__transition_background_fade_duration.invoke_i64_0(self.0)
  value
}

///|
let m_window__transition_manager : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"getTransitionManager", b"()Landroid/transition/TransitionManager;",
  false,
)

///|
/// Retrieve the `TransitionManager` responsible for for default transitions in this window.
/// Docs: <https://developer.android.com/reference/android/view/Window#getTransitionManager()>
pub fn Window::transition_manager(
  self : Window,
) -> @AndroidTransition.TransitionManager? {
  let value = m_window__transition_manager.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidTransition.TransitionManager::from_jobject(obj))
  }
}

///|
let m_window__unregister_scroll_capture_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"unregisterScrollCaptureCallback", b"(Landroid/view/ScrollCaptureCallback;)V",
  false,
)

///|
/// Unregisters a `ScrollCaptureCallback` previously registered with this window.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Window#unregisterScrollCaptureCallback(android.view.ScrollCaptureCallback)>
pub fn[T : IsScrollCaptureCallback] Window::unregister_scroll_capture_callback(
  self : Window,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_window__unregister_scroll_capture_callback.invoke_void_obj(
    self.0,
    callback.as_scroll_capture_callback().as_jobject(),
  )
}

///|
pub fn Window::unregister_scroll_capture_callback_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_window__volume_control_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"getVolumeControlStream", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Window#getVolumeControlStream()>
pub fn Window::volume_control_stream(self : Window) -> Int32 {
  let value = m_window__volume_control_stream.invoke_i32_0(self.0)
  value
}

///|
let m_window__window_manager : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"getWindowManager", b"()Landroid/view/WindowManager;",
  false,
)

///|
/// Return the window manager allowing this Window to display its own windows.
/// Docs: <https://developer.android.com/reference/android/view/Window#getWindowManager()>
pub fn Window::window_manager(self : Window) -> WindowManager? {
  let value = m_window__window_manager.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(WindowManager::from_jobject(obj))
  }
}

///|
let m_window__window_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window", b"getWindowStyle", b"()Landroid/content/res/TypedArray;",
  false,
)

///|
/// Return the `android.R.styleable#Window` attributes from this window's theme.
/// Docs: <https://developer.android.com/reference/android/view/Window#getWindowStyle()>
pub fn Window::window_style(self : Window) -> @AndroidContentRes.TypedArray? {
  let value = m_window__window_style.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.TypedArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Window::cast(obj : T) -> Window? {
  @JniRuntime.cast(obj.as_jobject())
}
