///|
/// A view tree observer is used to register listeners that can be notified of global changes in the view tree.
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver>
/// java: android.view.ViewTreeObserver
pub struct ViewTreeObserver(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewTreeObserver with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewTreeObserver with fn from_jobject(obj) {
  ViewTreeObserver(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewTreeObserver with fn static_class_name() {
  Some(b"android/view/ViewTreeObserver")
}

///|
pub impl Eq for ViewTreeObserver with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewTreeObserver with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewTreeObserver with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewTreeObserver with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewTreeObserver with Eq::{equal, not_equal}

///|
pub extend ViewTreeObserver with Hash::{hash_combine, hash}

///|
pub extend ViewTreeObserver with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewTreeObserver with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewTreeObserver",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewTreeObserver with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewTreeObserver {
  fn as_view_tree_observer(Self) -> ViewTreeObserver
}

///|
pub impl IsViewTreeObserver for ViewTreeObserver with fn as_view_tree_observer(
  self,
) {
  self
}

///|
pub extend ViewTreeObserver with IsViewTreeObserver::{as_view_tree_observer}

///|
pub impl @JavaLang.IsObject for ViewTreeObserver with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewTreeObserver with @JavaLang.IsObject::{as_object}

///|
let m_view_tree_observer__add_on_draw_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewTreeObserver", b"addOnDrawListener", b"(Landroid/view/ViewTreeObserver$OnDrawListener;)V",
  false,
)

///|
/// Register a callback to be invoked when the view tree is about to be drawn.
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver#addOnDrawListener(android.view.ViewTreeObserver.OnDrawListener)>
pub fn[T : IsViewTreeObserver_OnDrawListener] ViewTreeObserver::add_on_draw_listener(
  self : ViewTreeObserver,
  listener : T,
) -> Unit {
  m_view_tree_observer__add_on_draw_listener.invoke_void_obj(
    self.0,
    listener.as_view_tree_observer_on_draw_listener().as_jobject(),
  )
}

///|
let m_view_tree_observer__add_on_global_focus_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewTreeObserver", b"addOnGlobalFocusChangeListener", b"(Landroid/view/ViewTreeObserver$OnGlobalFocusChangeListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver#addOnGlobalFocusChangeListener(android.view.ViewTreeObserver.OnGlobalFocusChangeListener)>
pub fn[T : IsViewTreeObserver_OnGlobalFocusChangeListener] ViewTreeObserver::add_on_global_focus_change_listener(
  self : ViewTreeObserver,
  listener : T,
) -> Unit {
  m_view_tree_observer__add_on_global_focus_change_listener.invoke_void_obj(
    self.0,
    listener
    .as_view_tree_observer_on_global_focus_change_listener()
    .as_jobject(),
  )
}

///|
let m_view_tree_observer__add_on_global_layout_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewTreeObserver", b"addOnGlobalLayoutListener", b"(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V",
  false,
)

///|
/// Register a callback to be invoked when the global layout state or the visibility of views within the view tree changes
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver#addOnGlobalLayoutListener(android.view.ViewTreeObserver.OnGlobalLayoutListener)>
pub fn[T : IsViewTreeObserver_OnGlobalLayoutListener] ViewTreeObserver::add_on_global_layout_listener(
  self : ViewTreeObserver,
  listener : T,
) -> Unit {
  m_view_tree_observer__add_on_global_layout_listener.invoke_void_obj(
    self.0,
    listener.as_view_tree_observer_on_global_layout_listener().as_jobject(),
  )
}

///|
let m_view_tree_observer__add_on_pre_draw_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewTreeObserver", b"addOnPreDrawListener", b"(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V",
  false,
)

///|
/// Register a callback to be invoked when the view tree is about to be drawn
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver#addOnPreDrawListener(android.view.ViewTreeObserver.OnPreDrawListener)>
pub fn[T : IsViewTreeObserver_OnPreDrawListener] ViewTreeObserver::add_on_pre_draw_listener(
  self : ViewTreeObserver,
  listener : T,
) -> Unit {
  m_view_tree_observer__add_on_pre_draw_listener.invoke_void_obj(
    self.0,
    listener.as_view_tree_observer_on_pre_draw_listener().as_jobject(),
  )
}

///|
let m_view_tree_observer__add_on_scroll_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewTreeObserver", b"addOnScrollChangedListener", b"(Landroid/view/ViewTreeObserver$OnScrollChangedListener;)V",
  false,
)

///|
/// Register a callback to be invoked when a view has been scrolled.
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver#addOnScrollChangedListener(android.view.ViewTreeObserver.OnScrollChangedListener)>
pub fn[T : IsViewTreeObserver_OnScrollChangedListener] ViewTreeObserver::add_on_scroll_changed_listener(
  self : ViewTreeObserver,
  listener : T,
) -> Unit {
  m_view_tree_observer__add_on_scroll_changed_listener.invoke_void_obj(
    self.0,
    listener.as_view_tree_observer_on_scroll_changed_listener().as_jobject(),
  )
}

///|
let m_view_tree_observer__add_on_system_gesture_exclusion_rects_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewTreeObserver", b"addOnSystemGestureExclusionRectsChangedListener",
  b"(Ljava/util/function/Consumer;)V", false,
)

///|
/// Add a listener to be notified when the tree's transformed gesture exclusion rects change.
/// signature: (Ljava/util/function/Consumer<Ljava/util/List<Landroid/graphics/Rect;>;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver#addOnSystemGestureExclusionRectsChangedListener(java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] ViewTreeObserver::add_on_system_gesture_exclusion_rects_changed_listener(
  self : ViewTreeObserver,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_view_tree_observer__add_on_system_gesture_exclusion_rects_changed_listener.invoke_void_obj(
    self.0,
    listener.as_consumer().as_jobject(),
  )
}

///|
pub fn ViewTreeObserver::add_on_system_gesture_exclusion_rects_changed_listener_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_view_tree_observer__add_on_touch_mode_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewTreeObserver", b"addOnTouchModeChangeListener", b"(Landroid/view/ViewTreeObserver$OnTouchModeChangeListener;)V",
  false,
)

///|
/// Register a callback to be invoked when the invoked when the touch mode changes.
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver#addOnTouchModeChangeListener(android.view.ViewTreeObserver.OnTouchModeChangeListener)>
pub fn[T : IsViewTreeObserver_OnTouchModeChangeListener] ViewTreeObserver::add_on_touch_mode_change_listener(
  self : ViewTreeObserver,
  listener : T,
) -> Unit {
  m_view_tree_observer__add_on_touch_mode_change_listener.invoke_void_obj(
    self.0,
    listener.as_view_tree_observer_on_touch_mode_change_listener().as_jobject(),
  )
}

///|
let m_view_tree_observer__add_on_window_attach_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewTreeObserver", b"addOnWindowAttachListener", b"(Landroid/view/ViewTreeObserver$OnWindowAttachListener;)V",
  false,
)

///|
/// Register a callback to be invoked when the view hierarchy is attached to a window.
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver#addOnWindowAttachListener(android.view.ViewTreeObserver.OnWindowAttachListener)>
pub fn[T : IsViewTreeObserver_OnWindowAttachListener] ViewTreeObserver::add_on_window_attach_listener(
  self : ViewTreeObserver,
  listener : T,
) -> Unit {
  m_view_tree_observer__add_on_window_attach_listener.invoke_void_obj(
    self.0,
    listener.as_view_tree_observer_on_window_attach_listener().as_jobject(),
  )
}

///|
let m_view_tree_observer__add_on_window_focus_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewTreeObserver", b"addOnWindowFocusChangeListener", b"(Landroid/view/ViewTreeObserver$OnWindowFocusChangeListener;)V",
  false,
)

///|
/// Register a callback to be invoked when the window focus state within the view tree changes.
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver#addOnWindowFocusChangeListener(android.view.ViewTreeObserver.OnWindowFocusChangeListener)>
pub fn[T : IsViewTreeObserver_OnWindowFocusChangeListener] ViewTreeObserver::add_on_window_focus_change_listener(
  self : ViewTreeObserver,
  listener : T,
) -> Unit {
  m_view_tree_observer__add_on_window_focus_change_listener.invoke_void_obj(
    self.0,
    listener
    .as_view_tree_observer_on_window_focus_change_listener()
    .as_jobject(),
  )
}

///|
let m_view_tree_observer__add_on_window_visibility_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewTreeObserver", b"addOnWindowVisibilityChangeListener", b"(Landroid/view/ViewTreeObserver$OnWindowVisibilityChangeListener;)V",
  false,
)

///|
/// Register a callback to be invoked when the window visibility changes.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver#addOnWindowVisibilityChangeListener(android.view.ViewTreeObserver.OnWindowVisibilityChangeListener)>
pub fn[T : IsViewTreeObserver_OnWindowVisibilityChangeListener] ViewTreeObserver::add_on_window_visibility_change_listener(
  self : ViewTreeObserver,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_view_tree_observer__add_on_window_visibility_change_listener.invoke_void_obj(
    self.0,
    listener
    .as_view_tree_observer_on_window_visibility_change_listener()
    .as_jobject(),
  )
}

///|
pub fn ViewTreeObserver::add_on_window_visibility_change_listener_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_view_tree_observer__dispatch_on_draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewTreeObserver", b"dispatchOnDraw", b"()V", false,
)

///|
/// Notifies registered listeners that the drawing pass is about to start.
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver#dispatchOnDraw()>
pub fn ViewTreeObserver::dispatch_on_draw(self : ViewTreeObserver) -> Unit {
  m_view_tree_observer__dispatch_on_draw.invoke_void_0(self.0)
}

///|
let m_view_tree_observer__dispatch_on_global_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewTreeObserver", b"dispatchOnGlobalLayout", b"()V", false,
)

///|
/// Notifies registered listeners that a global layout happened.
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver#dispatchOnGlobalLayout()>
pub fn ViewTreeObserver::dispatch_on_global_layout(
  self : ViewTreeObserver,
) -> Unit {
  m_view_tree_observer__dispatch_on_global_layout.invoke_void_0(self.0)
}

///|
let m_view_tree_observer__dispatch_on_pre_draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewTreeObserver", b"dispatchOnPreDraw", b"()Z", false,
)

///|
/// Notifies registered listeners that the drawing pass is about to start.
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver#dispatchOnPreDraw()>
pub fn ViewTreeObserver::dispatch_on_pre_draw(self : ViewTreeObserver) -> Bool {
  let value = m_view_tree_observer__dispatch_on_pre_draw.invoke_bool_0(self.0)
  value
}

///|
let m_view_tree_observer__is_alive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewTreeObserver", b"isAlive", b"()Z", false,
)

///|
/// Indicates whether this ViewTreeObserver is alive.
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver#isAlive()>
pub fn ViewTreeObserver::is_alive(self : ViewTreeObserver) -> Bool {
  let value = m_view_tree_observer__is_alive.invoke_bool_0(self.0)
  value
}

///|
let m_view_tree_observer__register_frame_commit_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewTreeObserver", b"registerFrameCommitCallback", b"(Ljava/lang/Runnable;)V",
  false,
)

///|
/// Adds a frame commit callback.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver#registerFrameCommitCallback(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] ViewTreeObserver::register_frame_commit_callback(
  self : ViewTreeObserver,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_view_tree_observer__register_frame_commit_callback.invoke_void_obj(
    self.0,
    callback.as_runnable().as_jobject(),
  )
}

///|
pub fn ViewTreeObserver::register_frame_commit_callback_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_view_tree_observer__remove_global_on_layout_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewTreeObserver", b"removeGlobalOnLayoutListener", b"(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V",
  false,
)

///|
/// Remove a previously installed global layout callback
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver#removeGlobalOnLayoutListener(android.view.ViewTreeObserver.OnGlobalLayoutListener)>
pub fn[T : IsViewTreeObserver_OnGlobalLayoutListener] ViewTreeObserver::remove_global_on_layout_listener(
  self : ViewTreeObserver,
  victim : T,
) -> Unit {
  m_view_tree_observer__remove_global_on_layout_listener.invoke_void_obj(
    self.0,
    victim.as_view_tree_observer_on_global_layout_listener().as_jobject(),
  )
}

///|
let m_view_tree_observer__remove_on_draw_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewTreeObserver", b"removeOnDrawListener", b"(Landroid/view/ViewTreeObserver$OnDrawListener;)V",
  false,
)

///|
/// Remove a previously installed pre-draw callback.
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver#removeOnDrawListener(android.view.ViewTreeObserver.OnDrawListener)>
pub fn[T : IsViewTreeObserver_OnDrawListener] ViewTreeObserver::remove_on_draw_listener(
  self : ViewTreeObserver,
  victim : T,
) -> Unit {
  m_view_tree_observer__remove_on_draw_listener.invoke_void_obj(
    self.0,
    victim.as_view_tree_observer_on_draw_listener().as_jobject(),
  )
}

///|
let m_view_tree_observer__remove_on_global_focus_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewTreeObserver", b"removeOnGlobalFocusChangeListener", b"(Landroid/view/ViewTreeObserver$OnGlobalFocusChangeListener;)V",
  false,
)

///|
/// Remove a previously installed focus change callback.
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver#removeOnGlobalFocusChangeListener(android.view.ViewTreeObserver.OnGlobalFocusChangeListener)>
pub fn[T : IsViewTreeObserver_OnGlobalFocusChangeListener] ViewTreeObserver::remove_on_global_focus_change_listener(
  self : ViewTreeObserver,
  victim : T,
) -> Unit {
  m_view_tree_observer__remove_on_global_focus_change_listener.invoke_void_obj(
    self.0,
    victim.as_view_tree_observer_on_global_focus_change_listener().as_jobject(),
  )
}

///|
let m_view_tree_observer__remove_on_global_layout_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewTreeObserver", b"removeOnGlobalLayoutListener", b"(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V",
  false,
)

///|
/// Remove a previously installed global layout callback
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver#removeOnGlobalLayoutListener(android.view.ViewTreeObserver.OnGlobalLayoutListener)>
pub fn[T : IsViewTreeObserver_OnGlobalLayoutListener] ViewTreeObserver::remove_on_global_layout_listener(
  self : ViewTreeObserver,
  victim : T,
) -> Unit {
  m_view_tree_observer__remove_on_global_layout_listener.invoke_void_obj(
    self.0,
    victim.as_view_tree_observer_on_global_layout_listener().as_jobject(),
  )
}

///|
let m_view_tree_observer__remove_on_pre_draw_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewTreeObserver", b"removeOnPreDrawListener", b"(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V",
  false,
)

///|
/// Remove a previously installed pre-draw callback
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver#removeOnPreDrawListener(android.view.ViewTreeObserver.OnPreDrawListener)>
pub fn[T : IsViewTreeObserver_OnPreDrawListener] ViewTreeObserver::remove_on_pre_draw_listener(
  self : ViewTreeObserver,
  victim : T,
) -> Unit {
  m_view_tree_observer__remove_on_pre_draw_listener.invoke_void_obj(
    self.0,
    victim.as_view_tree_observer_on_pre_draw_listener().as_jobject(),
  )
}

///|
let m_view_tree_observer__remove_on_scroll_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewTreeObserver", b"removeOnScrollChangedListener", b"(Landroid/view/ViewTreeObserver$OnScrollChangedListener;)V",
  false,
)

///|
/// Remove a previously installed scroll-changed callback
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver#removeOnScrollChangedListener(android.view.ViewTreeObserver.OnScrollChangedListener)>
pub fn[T : IsViewTreeObserver_OnScrollChangedListener] ViewTreeObserver::remove_on_scroll_changed_listener(
  self : ViewTreeObserver,
  victim : T,
) -> Unit {
  m_view_tree_observer__remove_on_scroll_changed_listener.invoke_void_obj(
    self.0,
    victim.as_view_tree_observer_on_scroll_changed_listener().as_jobject(),
  )
}

///|
let m_view_tree_observer__remove_on_system_gesture_exclusion_rects_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewTreeObserver", b"removeOnSystemGestureExclusionRectsChangedListener",
  b"(Ljava/util/function/Consumer;)V", false,
)

///|
/// Unsubscribe the given listener from gesture exclusion rect changes.
/// signature: (Ljava/util/function/Consumer<Ljava/util/List<Landroid/graphics/Rect;>;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver#removeOnSystemGestureExclusionRectsChangedListener(java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] ViewTreeObserver::remove_on_system_gesture_exclusion_rects_changed_listener(
  self : ViewTreeObserver,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_view_tree_observer__remove_on_system_gesture_exclusion_rects_changed_listener.invoke_void_obj(
    self.0,
    listener.as_consumer().as_jobject(),
  )
}

///|
pub fn ViewTreeObserver::remove_on_system_gesture_exclusion_rects_changed_listener_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_view_tree_observer__remove_on_touch_mode_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewTreeObserver", b"removeOnTouchModeChangeListener", b"(Landroid/view/ViewTreeObserver$OnTouchModeChangeListener;)V",
  false,
)

///|
/// Remove a previously installed touch mode change callback
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver#removeOnTouchModeChangeListener(android.view.ViewTreeObserver.OnTouchModeChangeListener)>
pub fn[T : IsViewTreeObserver_OnTouchModeChangeListener] ViewTreeObserver::remove_on_touch_mode_change_listener(
  self : ViewTreeObserver,
  victim : T,
) -> Unit {
  m_view_tree_observer__remove_on_touch_mode_change_listener.invoke_void_obj(
    self.0,
    victim.as_view_tree_observer_on_touch_mode_change_listener().as_jobject(),
  )
}

///|
let m_view_tree_observer__remove_on_window_attach_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewTreeObserver", b"removeOnWindowAttachListener", b"(Landroid/view/ViewTreeObserver$OnWindowAttachListener;)V",
  false,
)

///|
/// Remove a previously installed window attach callback.
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver#removeOnWindowAttachListener(android.view.ViewTreeObserver.OnWindowAttachListener)>
pub fn[T : IsViewTreeObserver_OnWindowAttachListener] ViewTreeObserver::remove_on_window_attach_listener(
  self : ViewTreeObserver,
  victim : T,
) -> Unit {
  m_view_tree_observer__remove_on_window_attach_listener.invoke_void_obj(
    self.0,
    victim.as_view_tree_observer_on_window_attach_listener().as_jobject(),
  )
}

///|
let m_view_tree_observer__remove_on_window_focus_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewTreeObserver", b"removeOnWindowFocusChangeListener", b"(Landroid/view/ViewTreeObserver$OnWindowFocusChangeListener;)V",
  false,
)

///|
/// Remove a previously installed window focus change callback.
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver#removeOnWindowFocusChangeListener(android.view.ViewTreeObserver.OnWindowFocusChangeListener)>
pub fn[T : IsViewTreeObserver_OnWindowFocusChangeListener] ViewTreeObserver::remove_on_window_focus_change_listener(
  self : ViewTreeObserver,
  victim : T,
) -> Unit {
  m_view_tree_observer__remove_on_window_focus_change_listener.invoke_void_obj(
    self.0,
    victim.as_view_tree_observer_on_window_focus_change_listener().as_jobject(),
  )
}

///|
let m_view_tree_observer__remove_on_window_visibility_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewTreeObserver", b"removeOnWindowVisibilityChangeListener", b"(Landroid/view/ViewTreeObserver$OnWindowVisibilityChangeListener;)V",
  false,
)

///|
/// Remove a previously installed window visibility callback.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver#removeOnWindowVisibilityChangeListener(android.view.ViewTreeObserver.OnWindowVisibilityChangeListener)>
pub fn[T : IsViewTreeObserver_OnWindowVisibilityChangeListener] ViewTreeObserver::remove_on_window_visibility_change_listener(
  self : ViewTreeObserver,
  victim : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_view_tree_observer__remove_on_window_visibility_change_listener.invoke_void_obj(
    self.0,
    victim
    .as_view_tree_observer_on_window_visibility_change_listener()
    .as_jobject(),
  )
}

///|
pub fn ViewTreeObserver::remove_on_window_visibility_change_listener_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_view_tree_observer__unregister_frame_commit_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewTreeObserver", b"unregisterFrameCommitCallback", b"(Ljava/lang/Runnable;)Z",
  false,
)

///|
/// Attempts to remove the given callback from the list of pending frame complete callbacks.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver#unregisterFrameCommitCallback(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] ViewTreeObserver::unregister_frame_commit_callback(
  self : ViewTreeObserver,
  callback : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_view_tree_observer__unregister_frame_commit_callback.invoke_bool_obj(
    self.0,
    callback.as_runnable().as_jobject(),
  )
  value
}

///|
pub fn ViewTreeObserver::unregister_frame_commit_callback_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewTreeObserver::cast(
  obj : T,
) -> ViewTreeObserver? {
  @JniRuntime.cast(obj.as_jobject())
}
