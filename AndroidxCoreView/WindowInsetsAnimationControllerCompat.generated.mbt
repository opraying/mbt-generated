///|
/// Controller for app-driven animation of system windows.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsAnimationControllerCompat>
/// java: androidx.core.view.WindowInsetsAnimationControllerCompat
pub struct WindowInsetsAnimationControllerCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WindowInsetsAnimationControllerCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WindowInsetsAnimationControllerCompat with fn from_jobject(
  obj,
) {
  WindowInsetsAnimationControllerCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for WindowInsetsAnimationControllerCompat with fn static_class_name() {
  Some(b"androidx/core/view/WindowInsetsAnimationControllerCompat")
}

///|
pub impl Eq for WindowInsetsAnimationControllerCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WindowInsetsAnimationControllerCompat with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WindowInsetsAnimationControllerCompat with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WindowInsetsAnimationControllerCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WindowInsetsAnimationControllerCompat with Eq::{equal, not_equal}

///|
pub extend WindowInsetsAnimationControllerCompat with Hash::{hash_combine, hash}

///|
pub extend WindowInsetsAnimationControllerCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for WindowInsetsAnimationControllerCompat with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WindowInsetsAnimationControllerCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WindowInsetsAnimationControllerCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsWindowInsetsAnimationControllerCompat {
  fn as_window_insets_animation_controller_compat(Self) -> WindowInsetsAnimationControllerCompat
}

///|
pub impl IsWindowInsetsAnimationControllerCompat for WindowInsetsAnimationControllerCompat with fn as_window_insets_animation_controller_compat(
  self,
) {
  self
}

///|
pub extend WindowInsetsAnimationControllerCompat with IsWindowInsetsAnimationControllerCompat::{
  as_window_insets_animation_controller_compat,
}

///|
pub impl @JavaLang.IsObject for WindowInsetsAnimationControllerCompat with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WindowInsetsAnimationControllerCompat with @JavaLang.IsObject::{
  as_object,
}

///|
let m_window_insets_animation_controller_compat__current_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsAnimationControllerCompat", b"getCurrentAlpha",
  b"()F", false,
)

///|
/// Current alpha value of the window.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsAnimationControllerCompat#getCurrentAlpha()>
pub fn WindowInsetsAnimationControllerCompat::current_alpha(
  self : WindowInsetsAnimationControllerCompat,
) -> Float {
  let value = m_window_insets_animation_controller_compat__current_alpha.invoke_f32_0(
    self.0,
  )
  value
}

///|
let m_window_insets_animation_controller_compat__current_fraction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsAnimationControllerCompat", b"getCurrentFraction",
  b"()F", false,
)

///|
/// Returns the progress as previously set by `fraction` in `#setInsetsAndAlpha`
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsAnimationControllerCompat#getCurrentFraction()>
pub fn WindowInsetsAnimationControllerCompat::current_fraction(
  self : WindowInsetsAnimationControllerCompat,
) -> Float {
  let value = m_window_insets_animation_controller_compat__current_fraction.invoke_f32_0(
    self.0,
  )
  value
}

///|
let m_window_insets_animation_controller_compat__current_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsAnimationControllerCompat", b"getCurrentInsets",
  b"()Landroidx/core/graphics/Insets;", false,
)

///|
/// Retrieves the current insets.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsAnimationControllerCompat#getCurrentInsets()>
pub fn WindowInsetsAnimationControllerCompat::current_insets(
  self : WindowInsetsAnimationControllerCompat,
) -> @AndroidxCoreGraphics.Insets {
  let value = m_window_insets_animation_controller_compat__current_insets.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxCoreGraphics.Insets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidxCoreGraphics.Insets::from_jobject(obj)
  }
}

///|
let m_window_insets_animation_controller_compat__finish : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsAnimationControllerCompat", b"finish", b"(Z)V",
  false,
)

///|
/// Finishes the animation, and leaves the windows shown or hidden.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsAnimationControllerCompat#finish(boolean)>
pub fn WindowInsetsAnimationControllerCompat::finish(
  self : WindowInsetsAnimationControllerCompat,
  shown : Bool,
) -> Unit {
  m_window_insets_animation_controller_compat__finish.invoke_void_bool(
    self.0,
    shown,
  )
}

///|
let m_window_insets_animation_controller_compat__hidden_state_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsAnimationControllerCompat", b"getHiddenStateInsets",
  b"()Landroidx/core/graphics/Insets;", false,
)

///|
/// Retrieves the `Insets` when the windows this animation is controlling are fully hidden.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsAnimationControllerCompat#getHiddenStateInsets()>
pub fn WindowInsetsAnimationControllerCompat::hidden_state_insets(
  self : WindowInsetsAnimationControllerCompat,
) -> @AndroidxCoreGraphics.Insets {
  let value = m_window_insets_animation_controller_compat__hidden_state_insets.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxCoreGraphics.Insets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidxCoreGraphics.Insets::from_jobject(obj)
  }
}

///|
let m_window_insets_animation_controller_compat__is_cancelled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsAnimationControllerCompat", b"isCancelled", b"()Z",
  false,
)

///|
/// Returns whether this instance has been cancelled by the system, or by invoking the `android.os.CancellationSignal` passed into `WindowInsetsControllerCompat#controlWindowInsetsAnimation`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsAnimationControllerCompat#isCancelled()>
pub fn WindowInsetsAnimationControllerCompat::is_cancelled(
  self : WindowInsetsAnimationControllerCompat,
) -> Bool {
  let value = m_window_insets_animation_controller_compat__is_cancelled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_window_insets_animation_controller_compat__is_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsAnimationControllerCompat", b"isFinished", b"()Z",
  false,
)

///|
/// Returns whether this instance has been finished by a call to `#finish`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsAnimationControllerCompat#isFinished()>
pub fn WindowInsetsAnimationControllerCompat::is_finished(
  self : WindowInsetsAnimationControllerCompat,
) -> Bool {
  let value = m_window_insets_animation_controller_compat__is_finished.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_window_insets_animation_controller_compat__is_ready : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsAnimationControllerCompat", b"isReady", b"()Z",
  false,
)

///|
/// Returns whether this instance is ready to be used to control window insets.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsAnimationControllerCompat#isReady()>
pub fn WindowInsetsAnimationControllerCompat::is_ready(
  self : WindowInsetsAnimationControllerCompat,
) -> Bool {
  let value = m_window_insets_animation_controller_compat__is_ready.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_window_insets_animation_controller_compat__set_insets_and_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsAnimationControllerCompat", b"setInsetsAndAlpha",
  b"(Landroidx/core/graphics/Insets;FF)V", false,
)

///|
/// Modifies the insets for the frame being drawn by indirectly moving the windows around in the system that are causing window insets.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsAnimationControllerCompat#setInsetsAndAlpha(androidx.core.graphics.Insets,%20float,%20float)>
pub fn[T : @AndroidxCoreGraphics.IsInsets] WindowInsetsAnimationControllerCompat::set_insets_and_alpha(
  self : WindowInsetsAnimationControllerCompat,
  insets : T?,
  alpha : Float,
  fraction : Float,
) -> Unit {
  let args = m_window_insets_animation_controller_compat__set_insets_and_alpha.borrow_args(
    3,
  )
  let held0 = match insets {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_insets().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_f32(1, alpha)
  args.set_f32(2, fraction)
  m_window_insets_animation_controller_compat__set_insets_and_alpha.invoke_void(
    self.0,
    args,
  )
  m_window_insets_animation_controller_compat__set_insets_and_alpha.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_window_insets_animation_controller_compat__shown_state_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsAnimationControllerCompat", b"getShownStateInsets",
  b"()Landroidx/core/graphics/Insets;", false,
)

///|
/// Retrieves the `Insets` when the windows this animation is controlling are fully shown.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsAnimationControllerCompat#getShownStateInsets()>
pub fn WindowInsetsAnimationControllerCompat::shown_state_insets(
  self : WindowInsetsAnimationControllerCompat,
) -> @AndroidxCoreGraphics.Insets {
  let value = m_window_insets_animation_controller_compat__shown_state_insets.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxCoreGraphics.Insets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidxCoreGraphics.Insets::from_jobject(obj)
  }
}

///|
let m_window_insets_animation_controller_compat__types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsAnimationControllerCompat", b"getTypes", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsAnimationControllerCompat#getTypes()>
pub fn WindowInsetsAnimationControllerCompat::types(
  self : WindowInsetsAnimationControllerCompat,
) -> Int32 {
  let value = m_window_insets_animation_controller_compat__types.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] WindowInsetsAnimationControllerCompat::cast(
  obj : T,
) -> WindowInsetsAnimationControllerCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
