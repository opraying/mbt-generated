/// Interface that allows the application to listen to animation events for windows that cause insets.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsAnimationCompat.Callback>
/// java: androidx.core.view.WindowInsetsAnimationCompat$Callback
pub struct WindowInsetsAnimationCompat_Callback(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for WindowInsetsAnimationCompat_Callback with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for WindowInsetsAnimationCompat_Callback with from_jobject(obj) {
  WindowInsetsAnimationCompat_Callback(obj)
}

pub impl @JniRuntime.JavaObject for WindowInsetsAnimationCompat_Callback with static_class_name() {
  Some(b"androidx/core/view/WindowInsetsAnimationCompat$Callback")
}

pub impl Eq for WindowInsetsAnimationCompat_Callback with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for WindowInsetsAnimationCompat_Callback with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for WindowInsetsAnimationCompat_Callback with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend WindowInsetsAnimationCompat_Callback with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend WindowInsetsAnimationCompat_Callback with Eq::{equal, not_equal}

pub extend WindowInsetsAnimationCompat_Callback with Hash::{hash_combine, hash}

pub extend WindowInsetsAnimationCompat_Callback with Show::{output, to_string}

pub impl @debug.Debug for WindowInsetsAnimationCompat_Callback with to_repr(self) {
  @debug.Repr::opaque_("WindowInsetsAnimationCompat_Callback", @debug.Repr::literal(self.0.to_string()))
}

pub extend WindowInsetsAnimationCompat_Callback with @debug.Debug::{to_repr}

pub(open) trait IsWindowInsetsAnimationCompat_Callback {
  as_window_insets_animation_compat_callback(Self) -> WindowInsetsAnimationCompat_Callback
}

pub impl IsWindowInsetsAnimationCompat_Callback for WindowInsetsAnimationCompat_Callback with as_window_insets_animation_compat_callback(self) {
  self
}

pub extend WindowInsetsAnimationCompat_Callback with IsWindowInsetsAnimationCompat_Callback::{as_window_insets_animation_compat_callback}

pub impl @JavaLang.IsObject for WindowInsetsAnimationCompat_Callback with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend WindowInsetsAnimationCompat_Callback with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsAnimationCompat.Callback#DISPATCH_MODE_CONTINUE_ON_SUBTREE>
pub const WindowInsetsAnimationCompat_Callback_DISPATCH_MODE_CONTINUE_ON_SUBTREE : Int = 1

/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsAnimationCompat.Callback#DISPATCH_MODE_STOP>
pub const WindowInsetsAnimationCompat_Callback_DISPATCH_MODE_STOP : Int = 0

let m_window_insets_animation_compat_callback__dispatch_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/WindowInsetsAnimationCompat$Callback", b"getDispatchMode", b"()I", false)
/// Retrieves the dispatch mode of this listener.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsAnimationCompat.Callback#getDispatchMode()>
pub fn WindowInsetsAnimationCompat_Callback::dispatch_mode(self : WindowInsetsAnimationCompat_Callback) -> Int {
  let value = m_window_insets_animation_compat_callback__dispatch_mode.invoke_i32_0(self.0)
  value
}

let m_window_insets_animation_compat_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/WindowInsetsAnimationCompat$Callback", b"<init>", b"(I)V", false)
/// Creates a new `WindowInsetsAnimationCompat` callback with the given `#getDispatchMode() dispatch mode`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsAnimationCompat.Callback#Callback(int)>
pub fn WindowInsetsAnimationCompat_Callback::new(dispatch_mode : Int) -> WindowInsetsAnimationCompat_Callback {
  let made = m_window_insets_animation_compat_callback__new.invoke_new_i32(dispatch_mode)
  match made {
    Some(obj) => WindowInsetsAnimationCompat_Callback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WindowInsetsAnimationCompat_Callback::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_window_insets_animation_compat_callback__on_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/WindowInsetsAnimationCompat$Callback", b"onEnd", b"(Landroidx/core/view/WindowInsetsAnimationCompat;)V", false)
/// Called when an insets animation has ended.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsAnimationCompat.Callback#onEnd(androidx.core.view.WindowInsetsAnimationCompat)>
pub fn[T : IsWindowInsetsAnimationCompat] WindowInsetsAnimationCompat_Callback::on_end(self : WindowInsetsAnimationCompat_Callback, animation : T) -> Unit {
  m_window_insets_animation_compat_callback__on_end.invoke_void_obj(self.0, animation.as_window_insets_animation_compat().as_jobject())
}

let m_window_insets_animation_compat_callback__on_prepare : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/WindowInsetsAnimationCompat$Callback", b"onPrepare", b"(Landroidx/core/view/WindowInsetsAnimationCompat;)V", false)
/// Called when an insets animation is about to start and before the views have been re-laid out due to an animation.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsAnimationCompat.Callback#onPrepare(androidx.core.view.WindowInsetsAnimationCompat)>
pub fn[T : IsWindowInsetsAnimationCompat] WindowInsetsAnimationCompat_Callback::on_prepare(self : WindowInsetsAnimationCompat_Callback, animation : T) -> Unit {
  m_window_insets_animation_compat_callback__on_prepare.invoke_void_obj(self.0, animation.as_window_insets_animation_compat().as_jobject())
}

let m_window_insets_animation_compat_callback__on_progress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/WindowInsetsAnimationCompat$Callback", b"onProgress", b"(Landroidx/core/view/WindowInsetsCompat;Ljava/util/List;)Landroidx/core/view/WindowInsetsCompat;", false)
/// Called when the insets change as part of running an animation.
/// signature: (Landroidx/core/view/WindowInsetsCompat;Ljava/util/List<Landroidx/core/view/WindowInsetsAnimationCompat;>;)Landroidx/core/view/WindowInsetsCompat;
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsAnimationCompat.Callback#onProgress(androidx.core.view.WindowInsetsCompat,%20java.util.List)>
pub fn[T0 : IsWindowInsetsCompat, T1 : @JavaUtil.IsList] WindowInsetsAnimationCompat_Callback::on_progress(self : WindowInsetsAnimationCompat_Callback, insets : T0, running_animations : T1) -> WindowInsetsCompat {
  let args = m_window_insets_animation_compat_callback__on_progress.borrow_args(2)
  let held0 = insets.as_window_insets_compat().as_jobject()
  args.set_obj(0, held0)
  let held1 = running_animations.as_list().as_jobject()
  args.set_obj(1, held1)
  let value = m_window_insets_animation_compat_callback__on_progress.invoke_obj(self.0, args)
  m_window_insets_animation_compat_callback__on_progress.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsetsCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsetsCompat::from_jobject(obj)
  }
}

let m_window_insets_animation_compat_callback__on_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/WindowInsetsAnimationCompat$Callback", b"onStart", b"(Landroidx/core/view/WindowInsetsAnimationCompat;Landroidx/core/view/WindowInsetsAnimationCompat$BoundsCompat;)Landroidx/core/view/WindowInsetsAnimationCompat$BoundsCompat;", false)
/// Called when an insets animation gets started.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsAnimationCompat.Callback#onStart(androidx.core.view.WindowInsetsAnimationCompat,%20androidx.core.view.WindowInsetsAnimationCompat.BoundsCompat)>
pub fn[T0 : IsWindowInsetsAnimationCompat, T1 : IsWindowInsetsAnimationCompat_BoundsCompat] WindowInsetsAnimationCompat_Callback::on_start(self : WindowInsetsAnimationCompat_Callback, animation : T0, bounds : T1) -> WindowInsetsAnimationCompat_BoundsCompat? {
  let args = m_window_insets_animation_compat_callback__on_start.borrow_args(2)
  let held0 = animation.as_window_insets_animation_compat().as_jobject()
  args.set_obj(0, held0)
  let held1 = bounds.as_window_insets_animation_compat_bounds_compat().as_jobject()
  args.set_obj(1, held1)
  let value = m_window_insets_animation_compat_callback__on_start.invoke_obj(self.0, args)
  m_window_insets_animation_compat_callback__on_start.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(WindowInsetsAnimationCompat_BoundsCompat::from_jobject(obj))
  }
}

pub fn[T : @JniRuntime.JavaObject] WindowInsetsAnimationCompat_Callback::cast(obj : T) -> WindowInsetsAnimationCompat_Callback? {
  @JniRuntime.cast(obj.as_jobject())
}

