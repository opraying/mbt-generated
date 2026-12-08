///|
/// The interface that apps use to talk to the window manager.
/// Docs: <https://developer.android.com/reference/android/view/WindowManager>
/// java: android.view.WindowManager
pub struct WindowManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WindowManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WindowManager with fn from_jobject(obj) {
  WindowManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for WindowManager with fn static_class_name() {
  Some(b"android/view/WindowManager")
}

///|
pub impl Eq for WindowManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WindowManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WindowManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WindowManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WindowManager with Eq::{equal, not_equal}

///|
pub extend WindowManager with Hash::{hash_combine, hash}

///|
pub extend WindowManager with Show::{output, to_string}

///|
pub impl @debug.Debug for WindowManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WindowManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WindowManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsWindowManager {
  fn as_window_manager(Self) -> WindowManager
}

///|
pub impl IsWindowManager for WindowManager with fn as_window_manager(self) {
  self
}

///|
pub extend WindowManager with IsWindowManager::{as_window_manager}

///|
pub impl IsViewManager for WindowManager with fn as_view_manager(self) {
  ViewManager::from_jobject(self.0)
}

///|
pub extend WindowManager with IsViewManager::{as_view_manager}

///|
pub impl @JavaLang.IsObject for WindowManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WindowManager with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager#COMPAT_SMALL_COVER_SCREEN_OPT_IN>
pub const WindowManager_COMPAT_SMALL_COVER_SCREEN_OPT_IN : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager#PROPERTY_ACTIVITY_EMBEDDING_ALLOW_SYSTEM_OVERRIDE>
pub const WindowManager_PROPERTY_ACTIVITY_EMBEDDING_ALLOW_SYSTEM_OVERRIDE : String = "android.window.PROPERTY_ACTIVITY_EMBEDDING_ALLOW_SYSTEM_OVERRIDE"

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager#PROPERTY_ACTIVITY_EMBEDDING_SPLITS_ENABLED>
pub const WindowManager_PROPERTY_ACTIVITY_EMBEDDING_SPLITS_ENABLED : String = "android.window.PROPERTY_ACTIVITY_EMBEDDING_SPLITS_ENABLED"

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager#PROPERTY_CAMERA_COMPAT_ALLOW_FORCE_ROTATION>
pub const WindowManager_PROPERTY_CAMERA_COMPAT_ALLOW_FORCE_ROTATION : String = "android.window.PROPERTY_CAMERA_COMPAT_ALLOW_FORCE_ROTATION"

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager#PROPERTY_CAMERA_COMPAT_ALLOW_REFRESH>
pub const WindowManager_PROPERTY_CAMERA_COMPAT_ALLOW_REFRESH : String = "android.window.PROPERTY_CAMERA_COMPAT_ALLOW_REFRESH"

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager#PROPERTY_CAMERA_COMPAT_ENABLE_REFRESH_VIA_PAUSE>
pub const WindowManager_PROPERTY_CAMERA_COMPAT_ENABLE_REFRESH_VIA_PAUSE : String = "android.window.PROPERTY_CAMERA_COMPAT_ENABLE_REFRESH_VIA_PAUSE"

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager#PROPERTY_COMPAT_ALLOW_DISPLAY_ORIENTATION_OVERRIDE>
pub const WindowManager_PROPERTY_COMPAT_ALLOW_DISPLAY_ORIENTATION_OVERRIDE : String = "android.window.PROPERTY_COMPAT_ALLOW_DISPLAY_ORIENTATION_OVERRIDE"

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager#PROPERTY_COMPAT_ALLOW_IGNORING_ORIENTATION_REQUEST_WHEN_LOOP_DETECTED>
pub const WindowManager_PROPERTY_COMPAT_ALLOW_IGNORING_ORIENTATION_REQUEST_WHEN_LOOP_DETECTED : String = "android.window.PROPERTY_COMPAT_ALLOW_IGNORING_ORIENTATION_REQUEST_WHEN_LOOP_DETECTED"

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager#PROPERTY_COMPAT_ALLOW_MIN_ASPECT_RATIO_OVERRIDE>
pub const WindowManager_PROPERTY_COMPAT_ALLOW_MIN_ASPECT_RATIO_OVERRIDE : String = "android.window.PROPERTY_COMPAT_ALLOW_MIN_ASPECT_RATIO_OVERRIDE"

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager#PROPERTY_COMPAT_ALLOW_ORIENTATION_OVERRIDE>
pub const WindowManager_PROPERTY_COMPAT_ALLOW_ORIENTATION_OVERRIDE : String = "android.window.PROPERTY_COMPAT_ALLOW_ORIENTATION_OVERRIDE"

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager#PROPERTY_COMPAT_ALLOW_RESIZEABLE_ACTIVITY_OVERRIDES>
pub const WindowManager_PROPERTY_COMPAT_ALLOW_RESIZEABLE_ACTIVITY_OVERRIDES : String = "android.window.PROPERTY_COMPAT_ALLOW_RESIZEABLE_ACTIVITY_OVERRIDES"

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager#PROPERTY_COMPAT_ALLOW_SANDBOXING_VIEW_BOUNDS_APIS>
pub const WindowManager_PROPERTY_COMPAT_ALLOW_SANDBOXING_VIEW_BOUNDS_APIS : String = "android.window.PROPERTY_COMPAT_ALLOW_SANDBOXING_VIEW_BOUNDS_APIS"

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager#PROPERTY_COMPAT_ALLOW_SMALL_COVER_SCREEN>
pub const WindowManager_PROPERTY_COMPAT_ALLOW_SMALL_COVER_SCREEN : String = "android.window.PROPERTY_COMPAT_ALLOW_SMALL_COVER_SCREEN"

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager#PROPERTY_COMPAT_ALLOW_USER_ASPECT_RATIO_FULLSCREEN_OVERRIDE>
pub const WindowManager_PROPERTY_COMPAT_ALLOW_USER_ASPECT_RATIO_FULLSCREEN_OVERRIDE : String = "android.window.PROPERTY_COMPAT_ALLOW_USER_ASPECT_RATIO_FULLSCREEN_OVERRIDE"

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager#PROPERTY_COMPAT_ALLOW_USER_ASPECT_RATIO_OVERRIDE>
pub const WindowManager_PROPERTY_COMPAT_ALLOW_USER_ASPECT_RATIO_OVERRIDE : String = "android.window.PROPERTY_COMPAT_ALLOW_USER_ASPECT_RATIO_OVERRIDE"

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager#PROPERTY_COMPAT_ENABLE_FAKE_FOCUS>
pub const WindowManager_PROPERTY_COMPAT_ENABLE_FAKE_FOCUS : String = "android.window.PROPERTY_COMPAT_ENABLE_FAKE_FOCUS"

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager#PROPERTY_COMPAT_IGNORE_REQUESTED_ORIENTATION>
pub const WindowManager_PROPERTY_COMPAT_IGNORE_REQUESTED_ORIENTATION : String = "android.window.PROPERTY_COMPAT_IGNORE_REQUESTED_ORIENTATION"

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager#PROPERTY_SUPPORTS_MULTI_INSTANCE_SYSTEM_UI>
pub const WindowManager_PROPERTY_SUPPORTS_MULTI_INSTANCE_SYSTEM_UI : String = "android.window.PROPERTY_SUPPORTS_MULTI_INSTANCE_SYSTEM_UI"

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager#SCREEN_RECORDING_STATE_NOT_VISIBLE>
pub const WindowManager_SCREEN_RECORDING_STATE_NOT_VISIBLE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager#SCREEN_RECORDING_STATE_VISIBLE>
pub const WindowManager_SCREEN_RECORDING_STATE_VISIBLE : Int32 = 1

///|
let m_window_manager__add_cross_window_blur_enabled_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager", b"addCrossWindowBlurEnabledListener", b"(Ljava/util/function/Consumer;)V",
  false,
)

///|
/// Adds a listener, which will be called when cross-window blurs are enabled/disabled at runtime.
/// signature: (Ljava/util/function/Consumer<Ljava/lang/Boolean;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowManager#addCrossWindowBlurEnabledListener(java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] WindowManager::add_cross_window_blur_enabled_listener(
  self : WindowManager,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_window_manager__add_cross_window_blur_enabled_listener.invoke_void_obj(
    self.0,
    listener.as_consumer().as_jobject(),
  )
}

///|
pub fn WindowManager::add_cross_window_blur_enabled_listener_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_window_manager__add_cross_window_blur_enabled_listener_executor_consumer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager", b"addCrossWindowBlurEnabledListener", b"(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V",
  false,
)

///|
/// Adds a listener, which will be called when cross-window blurs are enabled/disabled at runtime.
/// signature: (Ljava/util/concurrent/Executor;Ljava/util/function/Consumer<Ljava/lang/Boolean;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowManager#addCrossWindowBlurEnabledListener(java.util.concurrent.Executor,%20java.util.function.Consumer)>
pub fn[T0 : @JavaUtilConcurrent.IsExecutor, T1 : @JavaUtilFunction.IsConsumer] WindowManager::add_cross_window_blur_enabled_listener_executor_consumer(
  self : WindowManager,
  executor : T0,
  listener : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_window_manager__add_cross_window_blur_enabled_listener_executor_consumer.invoke_void_obj_obj(
    self.0,
    executor.as_executor().as_jobject(),
    listener.as_consumer().as_jobject(),
  )
}

///|
pub fn WindowManager::add_cross_window_blur_enabled_listener_executor_consumer_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_window_manager__add_proposed_rotation_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager", b"addProposedRotationListener", b"(Ljava/util/concurrent/Executor;Ljava/util/function/IntConsumer;)V",
  false,
)

///|
/// Adds a listener to start monitoring the proposed rotation of the current associated context.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowManager#addProposedRotationListener(java.util.concurrent.Executor,%20java.util.function.IntConsumer)>
pub fn[
  T0 : @JavaUtilConcurrent.IsExecutor,
  T1 : @JavaUtilFunction.IsIntConsumer,
] WindowManager::add_proposed_rotation_listener(
  self : WindowManager,
  executor : T0,
  listener : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_window_manager__add_proposed_rotation_listener.invoke_void_obj_obj(
    self.0,
    executor.as_executor().as_jobject(),
    listener.as_int_consumer().as_jobject(),
  )
}

///|
pub fn WindowManager::add_proposed_rotation_listener_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_window_manager__add_screen_recording_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager", b"addScreenRecordingCallback", b"(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)I",
  false,
)

///|
/// Adds a screen recording callback.
/// signature: (Ljava/util/concurrent/Executor;Ljava/util/function/Consumer<Ljava/lang/Integer;>;)I
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowManager#addScreenRecordingCallback(java.util.concurrent.Executor,%20java.util.function.Consumer)>
pub fn[T0 : @JavaUtilConcurrent.IsExecutor, T1 : @JavaUtilFunction.IsConsumer] WindowManager::add_screen_recording_callback(
  self : WindowManager,
  executor : T0,
  callback : T1,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_window_manager__add_screen_recording_callback.borrow_args(2)
  let held0 = executor.as_executor().as_jobject()
  args.set_obj(0, held0)
  let held1 = callback.as_consumer().as_jobject()
  args.set_obj(1, held1)
  let value = m_window_manager__add_screen_recording_callback.invoke_i32(
    self.0,
    args,
  )
  m_window_manager__add_screen_recording_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn WindowManager::add_screen_recording_callback_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_window_manager__current_window_metrics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager", b"getCurrentWindowMetrics", b"()Landroid/view/WindowMetrics;",
  false,
)

///|
/// Returns the `WindowMetrics` according to the current system state.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowManager#getCurrentWindowMetrics()>
pub fn WindowManager::current_window_metrics(
  self : WindowManager,
) -> WindowMetrics raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_manager__current_window_metrics.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowMetrics::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowMetrics::from_jobject(obj)
  }
}

///|
pub fn WindowManager::current_window_metrics_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_manager__default_display : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager", b"getDefaultDisplay", b"()Landroid/view/Display;",
  false,
)

///|
/// Returns the `Display` upon which this `WindowManager` instance will create new windows.
/// Docs: <https://developer.android.com/reference/android/view/WindowManager#getDefaultDisplay()>
pub fn WindowManager::default_display(self : WindowManager) -> Display? {
  let value = m_window_manager__default_display.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Display::from_jobject(obj))
  }
}

///|
let m_window_manager__is_cross_window_blur_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager", b"isCrossWindowBlurEnabled", b"()Z", false,
)

///|
/// Returns whether cross-window blur is currently enabled.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowManager#isCrossWindowBlurEnabled()>
pub fn WindowManager::is_cross_window_blur_enabled(
  self : WindowManager,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_window_manager__is_cross_window_blur_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn WindowManager::is_cross_window_blur_enabled_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_window_manager__maximum_window_metrics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager", b"getMaximumWindowMetrics", b"()Landroid/view/WindowMetrics;",
  false,
)

///|
/// Returns the largest `WindowMetrics` an app may expect in the current system state.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowManager#getMaximumWindowMetrics()>
pub fn WindowManager::maximum_window_metrics(
  self : WindowManager,
) -> WindowMetrics raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_manager__maximum_window_metrics.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowMetrics::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowMetrics::from_jobject(obj)
  }
}

///|
pub fn WindowManager::maximum_window_metrics_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_manager__register_batched_surface_control_input_receiver : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager", b"registerBatchedSurfaceControlInputReceiver", b"(Landroid/window/InputTransferToken;Landroid/view/SurfaceControl;Landroid/view/Choreographer;Landroid/view/SurfaceControlInputReceiver;)Landroid/window/InputTransferToken;",
  false,
)

///|
/// Registers a `SurfaceControlInputReceiver` for a `SurfaceControl` that will receive batched input event.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowManager#registerBatchedSurfaceControlInputReceiver(android.window.InputTransferToken,%20android.view.SurfaceControl,%20android.view.Choreographer,%20android.view.SurfaceControlInputReceiver)>
pub fn[
  T0 : @AndroidWindow.IsInputTransferToken,
  T1 : IsSurfaceControl,
  T2 : IsChoreographer,
  T3 : IsSurfaceControlInputReceiver,
] WindowManager::register_batched_surface_control_input_receiver(
  self : WindowManager,
  host_input_transfer_token : T0,
  surface_control : T1,
  choreographer : T2,
  receiver : T3,
) -> @AndroidWindow.InputTransferToken raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_window_manager__register_batched_surface_control_input_receiver.borrow_args(
    4,
  )
  let held0 = host_input_transfer_token.as_input_transfer_token().as_jobject()
  args.set_obj(0, held0)
  let held1 = surface_control.as_surface_control().as_jobject()
  args.set_obj(1, held1)
  let held2 = choreographer.as_choreographer().as_jobject()
  args.set_obj(2, held2)
  let held3 = receiver.as_surface_control_input_receiver().as_jobject()
  args.set_obj(3, held3)
  let value = m_window_manager__register_batched_surface_control_input_receiver.invoke_obj(
    self.0,
    args,
  )
  m_window_manager__register_batched_surface_control_input_receiver.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidWindow.InputTransferToken::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidWindow.InputTransferToken::from_jobject(obj)
  }
}

///|
pub fn WindowManager::register_batched_surface_control_input_receiver_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_window_manager__register_trusted_presentation_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager", b"registerTrustedPresentationListener", b"(Landroid/os/IBinder;Landroid/window/TrustedPresentationThresholds;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V",
  false,
)

///|
/// Sets a callback to receive feedback about the presentation of a `Window`.
/// signature: (Landroid/os/IBinder;Landroid/window/TrustedPresentationThresholds;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer<Ljava/lang/Boolean;>;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowManager#registerTrustedPresentationListener(android.os.IBinder,%20android.window.TrustedPresentationThresholds,%20java.util.concurrent.Executor,%20java.util.function.Consumer)>
pub fn[
  T0 : @AndroidOs.IsIBinder,
  T1 : @AndroidWindow.IsTrustedPresentationThresholds,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : @JavaUtilFunction.IsConsumer,
] WindowManager::register_trusted_presentation_listener(
  self : WindowManager,
  window : T0,
  thresholds : T1,
  executor : T2,
  listener : T3,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_window_manager__register_trusted_presentation_listener.borrow_args(
    4,
  )
  let held0 = window.as_i_binder().as_jobject()
  args.set_obj(0, held0)
  let held1 = thresholds.as_trusted_presentation_thresholds().as_jobject()
  args.set_obj(1, held1)
  let held2 = executor.as_executor().as_jobject()
  args.set_obj(2, held2)
  let held3 = listener.as_consumer().as_jobject()
  args.set_obj(3, held3)
  m_window_manager__register_trusted_presentation_listener.invoke_void(
    self.0,
    args,
  )
  m_window_manager__register_trusted_presentation_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
pub fn WindowManager::register_trusted_presentation_listener_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_window_manager__register_unbatched_surface_control_input_receiver : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager", b"registerUnbatchedSurfaceControlInputReceiver",
  b"(Landroid/window/InputTransferToken;Landroid/view/SurfaceControl;Landroid/os/Looper;Landroid/view/SurfaceControlInputReceiver;)Landroid/window/InputTransferToken;",
  false,
)

///|
/// Registers a `SurfaceControlInputReceiver` for a `SurfaceControl` that will receive every input event.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowManager#registerUnbatchedSurfaceControlInputReceiver(android.window.InputTransferToken,%20android.view.SurfaceControl,%20android.os.Looper,%20android.view.SurfaceControlInputReceiver)>
pub fn[
  T0 : @AndroidWindow.IsInputTransferToken,
  T1 : IsSurfaceControl,
  T2 : @AndroidOs.IsLooper,
  T3 : IsSurfaceControlInputReceiver,
] WindowManager::register_unbatched_surface_control_input_receiver(
  self : WindowManager,
  host_input_transfer_token : T0,
  surface_control : T1,
  looper : T2,
  receiver : T3,
) -> @AndroidWindow.InputTransferToken raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_window_manager__register_unbatched_surface_control_input_receiver.borrow_args(
    4,
  )
  let held0 = host_input_transfer_token.as_input_transfer_token().as_jobject()
  args.set_obj(0, held0)
  let held1 = surface_control.as_surface_control().as_jobject()
  args.set_obj(1, held1)
  let held2 = looper.as_looper().as_jobject()
  args.set_obj(2, held2)
  let held3 = receiver.as_surface_control_input_receiver().as_jobject()
  args.set_obj(3, held3)
  let value = m_window_manager__register_unbatched_surface_control_input_receiver.invoke_obj(
    self.0,
    args,
  )
  m_window_manager__register_unbatched_surface_control_input_receiver.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidWindow.InputTransferToken::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidWindow.InputTransferToken::from_jobject(obj)
  }
}

///|
pub fn WindowManager::register_unbatched_surface_control_input_receiver_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_window_manager__remove_cross_window_blur_enabled_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager", b"removeCrossWindowBlurEnabledListener", b"(Ljava/util/function/Consumer;)V",
  false,
)

///|
/// Removes a listener, previously added with `#addCrossWindowBlurEnabledListener`
/// signature: (Ljava/util/function/Consumer<Ljava/lang/Boolean;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowManager#removeCrossWindowBlurEnabledListener(java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] WindowManager::remove_cross_window_blur_enabled_listener(
  self : WindowManager,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_window_manager__remove_cross_window_blur_enabled_listener.invoke_void_obj(
    self.0,
    listener.as_consumer().as_jobject(),
  )
}

///|
pub fn WindowManager::remove_cross_window_blur_enabled_listener_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_window_manager__remove_proposed_rotation_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager", b"removeProposedRotationListener", b"(Ljava/util/function/IntConsumer;)V",
  false,
)

///|
/// Removes a listener, previously added with `#addProposedRotationListener`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowManager#removeProposedRotationListener(java.util.function.IntConsumer)>
pub fn[T : @JavaUtilFunction.IsIntConsumer] WindowManager::remove_proposed_rotation_listener(
  self : WindowManager,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_window_manager__remove_proposed_rotation_listener.invoke_void_obj(
    self.0,
    listener.as_int_consumer().as_jobject(),
  )
}

///|
pub fn WindowManager::remove_proposed_rotation_listener_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_window_manager__remove_screen_recording_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager", b"removeScreenRecordingCallback", b"(Ljava/util/function/Consumer;)V",
  false,
)

///|
/// Removes a screen recording callback.
/// signature: (Ljava/util/function/Consumer<Ljava/lang/Integer;>;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowManager#removeScreenRecordingCallback(java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] WindowManager::remove_screen_recording_callback(
  self : WindowManager,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_window_manager__remove_screen_recording_callback.invoke_void_obj(
    self.0,
    callback.as_consumer().as_jobject(),
  )
}

///|
pub fn WindowManager::remove_screen_recording_callback_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_window_manager__remove_view_immediate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager", b"removeViewImmediate", b"(Landroid/view/View;)V",
  false,
)

///|
/// Special variation of `#removeView` that immediately invokes the given view hierarchy's `View#onDetachedFromWindow()` View.onDetachedFromWindow()} methods before returning.
/// Docs: <https://developer.android.com/reference/android/view/WindowManager#removeViewImmediate(android.view.View)>
pub fn[T : IsView] WindowManager::remove_view_immediate(
  self : WindowManager,
  view : T,
) -> Unit {
  m_window_manager__remove_view_immediate.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_window_manager__transfer_touch_gesture : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager", b"transferTouchGesture", b"(Landroid/window/InputTransferToken;Landroid/window/InputTransferToken;)Z",
  false,
)

///|
/// Transfer the currently in progress touch gesture from the transferFromToken to the transferToToken.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowManager#transferTouchGesture(android.window.InputTransferToken,%20android.window.InputTransferToken)>
pub fn[
  T0 : @AndroidWindow.IsInputTransferToken,
  T1 : @AndroidWindow.IsInputTransferToken,
] WindowManager::transfer_touch_gesture(
  self : WindowManager,
  transfer_from_token : T0,
  transfer_to_token : T1,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_window_manager__transfer_touch_gesture.borrow_args(2)
  let held0 = transfer_from_token.as_input_transfer_token().as_jobject()
  args.set_obj(0, held0)
  let held1 = transfer_to_token.as_input_transfer_token().as_jobject()
  args.set_obj(1, held1)
  let value = m_window_manager__transfer_touch_gesture.invoke_bool(self.0, args)
  m_window_manager__transfer_touch_gesture.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn WindowManager::transfer_touch_gesture_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_window_manager__unregister_surface_control_input_receiver : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager", b"unregisterSurfaceControlInputReceiver", b"(Landroid/view/SurfaceControl;)V",
  false,
)

///|
/// Unregisters and cleans up the registered `SurfaceControlInputReceiver` for the specified token.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowManager#unregisterSurfaceControlInputReceiver(android.view.SurfaceControl)>
pub fn[T : IsSurfaceControl] WindowManager::unregister_surface_control_input_receiver(
  self : WindowManager,
  surface_control : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_window_manager__unregister_surface_control_input_receiver.invoke_void_obj(
    self.0,
    surface_control.as_surface_control().as_jobject(),
  )
}

///|
pub fn WindowManager::unregister_surface_control_input_receiver_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_window_manager__unregister_trusted_presentation_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager", b"unregisterTrustedPresentationListener", b"(Ljava/util/function/Consumer;)V",
  false,
)

///|
/// Removes a presentation listener associated with a window.
/// signature: (Ljava/util/function/Consumer<Ljava/lang/Boolean;>;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowManager#unregisterTrustedPresentationListener(java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] WindowManager::unregister_trusted_presentation_listener(
  self : WindowManager,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_window_manager__unregister_trusted_presentation_listener.invoke_void_obj(
    self.0,
    listener.as_consumer().as_jobject(),
  )
}

///|
pub fn WindowManager::unregister_trusted_presentation_listener_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] WindowManager::cast(
  obj : T,
) -> WindowManager? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Assign the passed LayoutParams to the passed View and add the view to the window.
/// Docs: <https://developer.android.com/reference/android/view/ViewManager#addView(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : IsView, T1 : IsViewGroup_LayoutParams] WindowManager::add_view(
  self : WindowManager,
  view : T0,
  params : T1,
) -> Unit {
  self.as_view_manager().add_view(view, params)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewManager#updateViewLayout(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : IsView, T1 : IsViewGroup_LayoutParams] WindowManager::update_view_layout(
  self : WindowManager,
  view : T0,
  params : T1,
) -> Unit {
  self.as_view_manager().update_view_layout(view, params)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewManager#removeView(android.view.View)>
pub fn[T : IsView] WindowManager::remove_view(
  self : WindowManager,
  view : T,
) -> Unit {
  self.as_view_manager().remove_view(view)
}

///|
/// Proxy implementing `android.view.WindowManager`.
pub fn WindowManager::implement(
  default_display? : () -> Display? raise?,
  remove_view_immediate? : (View?) -> Unit raise?,
  add_view? : (View?, ViewGroup_LayoutParams?) -> Unit raise?,
  update_view_layout? : (View?, ViewGroup_LayoutParams?) -> Unit raise?,
  remove_view? : (View?) -> Unit raise?,
) -> WindowManager raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"android/view/WindowManager"], (
    __sig,
    __args,
  ) => {
    if __sig == "getDefaultDisplay()Landroid/view/Display;" {
      match default_display {
        None => None
        Some(__cb) =>
          match __cb() {
            None => None
            Some(__v) => Some(__v.as_jobject())
          }
      }
    } else if __sig == "removeViewImmediate(Landroid/view/View;)V" &&
      __args.length() >= 1 {
      match remove_view_immediate {
        None => None
        Some(__cb) => {
          let __a0 : View? = match __args[0] {
            None => None
            Some(obj) => Some(View::from_jobject(obj))
          }
          __cb(__a0)
          None
        }
      }
    } else if __sig ==
      "addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V" &&
      __args.length() >= 2 {
      match add_view {
        None => None
        Some(__cb) => {
          let __a0 : View? = match __args[0] {
            None => None
            Some(obj) => Some(View::from_jobject(obj))
          }
          let __a1 : ViewGroup_LayoutParams? = match __args[1] {
            None => None
            Some(obj) => Some(ViewGroup_LayoutParams::from_jobject(obj))
          }
          __cb(__a0, __a1)
          None
        }
      }
    } else if __sig ==
      "updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V" &&
      __args.length() >= 2 {
      match update_view_layout {
        None => None
        Some(__cb) => {
          let __a0 : View? = match __args[0] {
            None => None
            Some(obj) => Some(View::from_jobject(obj))
          }
          let __a1 : ViewGroup_LayoutParams? = match __args[1] {
            None => None
            Some(obj) => Some(ViewGroup_LayoutParams::from_jobject(obj))
          }
          __cb(__a0, __a1)
          None
        }
      }
    } else if __sig == "removeView(Landroid/view/View;)V" &&
      __args.length() >= 1 {
      match remove_view {
        None => None
        Some(__cb) => {
          let __a0 : View? = match __args[0] {
            None => None
            Some(obj) => Some(View::from_jobject(obj))
          }
          __cb(__a0)
          None
        }
      }
    } else {
      None
    }
  })
  WindowManager::from_jobject(__proxy)
}
