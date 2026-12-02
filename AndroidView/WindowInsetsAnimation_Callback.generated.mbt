/// Interface that allows the application to listen to animation events for windows that cause insets.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimation.Callback>
/// java: android.view.WindowInsetsAnimation$Callback
pub struct WindowInsetsAnimation_Callback(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for WindowInsetsAnimation_Callback with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for WindowInsetsAnimation_Callback with from_jobject(obj) {
  WindowInsetsAnimation_Callback(obj)
}

pub impl @JniRuntime.JavaObject for WindowInsetsAnimation_Callback with static_class_name() {
  Some(b"android/view/WindowInsetsAnimation$Callback")
}

pub impl Eq for WindowInsetsAnimation_Callback with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for WindowInsetsAnimation_Callback with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for WindowInsetsAnimation_Callback with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend WindowInsetsAnimation_Callback with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend WindowInsetsAnimation_Callback with Eq::{equal, not_equal}

pub extend WindowInsetsAnimation_Callback with Hash::{hash_combine, hash}

pub extend WindowInsetsAnimation_Callback with Show::{output, to_string}

pub impl @debug.Debug for WindowInsetsAnimation_Callback with to_repr(self) {
  @debug.Repr::opaque_("WindowInsetsAnimation_Callback", @debug.Repr::literal(self.0.to_string()))
}

pub extend WindowInsetsAnimation_Callback with @debug.Debug::{to_repr}

pub(open) trait IsWindowInsetsAnimation_Callback {
  as_window_insets_animation_callback(Self) -> WindowInsetsAnimation_Callback
}

pub impl IsWindowInsetsAnimation_Callback for WindowInsetsAnimation_Callback with as_window_insets_animation_callback(self) {
  self
}

pub extend WindowInsetsAnimation_Callback with IsWindowInsetsAnimation_Callback::{as_window_insets_animation_callback}

pub impl @JavaLang.IsObject for WindowInsetsAnimation_Callback with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend WindowInsetsAnimation_Callback with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimation.Callback#DISPATCH_MODE_CONTINUE_ON_SUBTREE>
pub const WindowInsetsAnimation_Callback_DISPATCH_MODE_CONTINUE_ON_SUBTREE : Int = 1

/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimation.Callback#DISPATCH_MODE_STOP>
pub const WindowInsetsAnimation_Callback_DISPATCH_MODE_STOP : Int = 0

let m_window_insets_animation_callback__dispatch_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/WindowInsetsAnimation$Callback", b"getDispatchMode", b"()I", false)
/// Retrieves the dispatch mode of this listener.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimation.Callback#getDispatchMode()>
pub fn WindowInsetsAnimation_Callback::dispatch_mode(self : WindowInsetsAnimation_Callback) -> Int raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_insets_animation_callback__dispatch_mode.invoke_i32_0(self.0)
  value
}
pub fn WindowInsetsAnimation_Callback::dispatch_mode_available() -> Bool {
  @JniRuntime.api_available(30)
}

let m_window_insets_animation_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/WindowInsetsAnimation$Callback", b"<init>", b"(I)V", false)
/// Creates a new `WindowInsetsAnimation` callback with the given `#getDispatchMode() dispatch mode`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimation.Callback#Callback(int)>
pub fn WindowInsetsAnimation_Callback::new(dispatch_mode : Int) -> WindowInsetsAnimation_Callback raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let made = m_window_insets_animation_callback__new.invoke_new_i32(dispatch_mode)
  match made {
    Some(obj) => WindowInsetsAnimation_Callback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WindowInsetsAnimation_Callback::from_jobject(@JniRuntime.null_object())
    }
  }
}
pub fn WindowInsetsAnimation_Callback::new_available() -> Bool {
  @JniRuntime.api_available(30)
}

let m_window_insets_animation_callback__on_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/WindowInsetsAnimation$Callback", b"onEnd", b"(Landroid/view/WindowInsetsAnimation;)V", false)
/// Called when an insets animation has ended.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimation.Callback#onEnd(android.view.WindowInsetsAnimation)>
pub fn[T : IsWindowInsetsAnimation] WindowInsetsAnimation_Callback::on_end(self : WindowInsetsAnimation_Callback, animation : T) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_window_insets_animation_callback__on_end.invoke_void_obj(self.0, animation.as_window_insets_animation().as_jobject())
}
pub fn WindowInsetsAnimation_Callback::on_end_available() -> Bool {
  @JniRuntime.api_available(30)
}

let m_window_insets_animation_callback__on_prepare : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/WindowInsetsAnimation$Callback", b"onPrepare", b"(Landroid/view/WindowInsetsAnimation;)V", false)
/// Called when an insets animation is about to start and before the views have been laid out in the end state of the animation.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimation.Callback#onPrepare(android.view.WindowInsetsAnimation)>
pub fn[T : IsWindowInsetsAnimation] WindowInsetsAnimation_Callback::on_prepare(self : WindowInsetsAnimation_Callback, animation : T) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_window_insets_animation_callback__on_prepare.invoke_void_obj(self.0, animation.as_window_insets_animation().as_jobject())
}
pub fn WindowInsetsAnimation_Callback::on_prepare_available() -> Bool {
  @JniRuntime.api_available(30)
}

let m_window_insets_animation_callback__on_progress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/WindowInsetsAnimation$Callback", b"onProgress", b"(Landroid/view/WindowInsets;Ljava/util/List;)Landroid/view/WindowInsets;", false)
/// Called when the insets change as part of running an animation.
/// signature: (Landroid/view/WindowInsets;Ljava/util/List<Landroid/view/WindowInsetsAnimation;>;)Landroid/view/WindowInsets;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimation.Callback#onProgress(android.view.WindowInsets,%20java.util.List)>
pub fn[T0 : IsWindowInsets, T1 : @JavaUtil.IsList] WindowInsetsAnimation_Callback::on_progress(self : WindowInsetsAnimation_Callback, insets : T0, running_animations : T1) -> WindowInsets raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_window_insets_animation_callback__on_progress.borrow_args(2)
  let held0 = insets.as_window_insets().as_jobject()
  args.set_obj(0, held0)
  let held1 = running_animations.as_list().as_jobject()
  args.set_obj(1, held1)
  let value = m_window_insets_animation_callback__on_progress.invoke_obj(self.0, args)
  m_window_insets_animation_callback__on_progress.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsets::from_jobject(obj)
  }
}
pub fn WindowInsetsAnimation_Callback::on_progress_available() -> Bool {
  @JniRuntime.api_available(30)
}

let m_window_insets_animation_callback__on_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/WindowInsetsAnimation$Callback", b"onStart", b"(Landroid/view/WindowInsetsAnimation;Landroid/view/WindowInsetsAnimation$Bounds;)Landroid/view/WindowInsetsAnimation$Bounds;", false)
/// Called when an insets animation gets started.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimation.Callback#onStart(android.view.WindowInsetsAnimation,%20android.view.WindowInsetsAnimation.Bounds)>
pub fn[T0 : IsWindowInsetsAnimation, T1 : IsWindowInsetsAnimation_Bounds] WindowInsetsAnimation_Callback::on_start(self : WindowInsetsAnimation_Callback, animation : T0, bounds : T1) -> WindowInsetsAnimation_Bounds raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_window_insets_animation_callback__on_start.borrow_args(2)
  let held0 = animation.as_window_insets_animation().as_jobject()
  args.set_obj(0, held0)
  let held1 = bounds.as_window_insets_animation_bounds().as_jobject()
  args.set_obj(1, held1)
  let value = m_window_insets_animation_callback__on_start.invoke_obj(self.0, args)
  m_window_insets_animation_callback__on_start.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsetsAnimation_Bounds::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsetsAnimation_Bounds::from_jobject(obj)
  }
}
pub fn WindowInsetsAnimation_Callback::on_start_available() -> Bool {
  @JniRuntime.api_available(30)
}

pub fn[T : @JniRuntime.JavaObject] WindowInsetsAnimation_Callback::cast(obj : T) -> WindowInsetsAnimation_Callback? {
  @JniRuntime.cast(obj.as_jobject())
}

