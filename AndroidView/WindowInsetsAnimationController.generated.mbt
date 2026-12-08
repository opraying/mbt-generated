///|
/// Controller for app-driven animation of system windows.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimationController>
/// java: android.view.WindowInsetsAnimationController
pub struct WindowInsetsAnimationController(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WindowInsetsAnimationController with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WindowInsetsAnimationController with fn from_jobject(
  obj,
) {
  WindowInsetsAnimationController(obj)
}

///|
pub impl @JniRuntime.JavaObject for WindowInsetsAnimationController with fn static_class_name() {
  Some(b"android/view/WindowInsetsAnimationController")
}

///|
pub impl Eq for WindowInsetsAnimationController with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WindowInsetsAnimationController with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WindowInsetsAnimationController with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WindowInsetsAnimationController with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WindowInsetsAnimationController with Eq::{equal, not_equal}

///|
pub extend WindowInsetsAnimationController with Hash::{hash_combine, hash}

///|
pub extend WindowInsetsAnimationController with Show::{output, to_string}

///|
pub impl @debug.Debug for WindowInsetsAnimationController with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WindowInsetsAnimationController",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WindowInsetsAnimationController with @debug.Debug::{to_repr}

///|
pub(open) trait IsWindowInsetsAnimationController {
  fn as_window_insets_animation_controller(Self) -> WindowInsetsAnimationController
}

///|
pub impl IsWindowInsetsAnimationController for WindowInsetsAnimationController with fn as_window_insets_animation_controller(
  self,
) {
  self
}

///|
pub extend WindowInsetsAnimationController with IsWindowInsetsAnimationController::{
  as_window_insets_animation_controller,
}

///|
pub impl @JavaLang.IsObject for WindowInsetsAnimationController with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WindowInsetsAnimationController with @JavaLang.IsObject::{as_object}

///|
let m_window_insets_animation_controller__current_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsAnimationController", b"getCurrentAlpha", b"()F", false,
)

///|
/// Current alpha value of the window.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimationController#getCurrentAlpha()>
pub fn WindowInsetsAnimationController::current_alpha(
  self : WindowInsetsAnimationController,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_insets_animation_controller__current_alpha.invoke_f32_0(
    self.0,
  )
  value
}

///|
pub fn WindowInsetsAnimationController::current_alpha_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets_animation_controller__current_fraction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsAnimationController", b"getCurrentFraction", b"()F",
  false,
)

///|
/// Returns the progress as previously set by `fraction` in `#setInsetsAndAlpha`
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimationController#getCurrentFraction()>
pub fn WindowInsetsAnimationController::current_fraction(
  self : WindowInsetsAnimationController,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_insets_animation_controller__current_fraction.invoke_f32_0(
    self.0,
  )
  value
}

///|
pub fn WindowInsetsAnimationController::current_fraction_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets_animation_controller__current_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsAnimationController", b"getCurrentInsets", b"()Landroid/graphics/Insets;",
  false,
)

///|
/// Retrieves the current insets.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimationController#getCurrentInsets()>
pub fn WindowInsetsAnimationController::current_insets(
  self : WindowInsetsAnimationController,
) -> @AndroidGraphics.Insets raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_insets_animation_controller__current_insets.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Insets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Insets::from_jobject(obj)
  }
}

///|
pub fn WindowInsetsAnimationController::current_insets_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets_animation_controller__finish : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsAnimationController", b"finish", b"(Z)V", false,
)

///|
/// Finishes the animation, and leaves the windows shown or hidden.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimationController#finish(boolean)>
pub fn WindowInsetsAnimationController::finish(
  self : WindowInsetsAnimationController,
  shown : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_window_insets_animation_controller__finish.invoke_void_bool(self.0, shown)
}

///|
pub fn WindowInsetsAnimationController::finish_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets_animation_controller__hidden_state_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsAnimationController", b"getHiddenStateInsets", b"()Landroid/graphics/Insets;",
  false,
)

///|
/// Retrieves the `Insets` when the windows this animation is controlling are fully hidden.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimationController#getHiddenStateInsets()>
pub fn WindowInsetsAnimationController::hidden_state_insets(
  self : WindowInsetsAnimationController,
) -> @AndroidGraphics.Insets raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_insets_animation_controller__hidden_state_insets.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Insets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Insets::from_jobject(obj)
  }
}

///|
pub fn WindowInsetsAnimationController::hidden_state_insets_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets_animation_controller__is_cancelled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsAnimationController", b"isCancelled", b"()Z", false,
)

///|
/// Returns whether this instance has been cancelled by the system, or by invoking the `android.os.CancellationSignal` passed into `WindowInsetsController#controlWindowInsetsAnimation`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimationController#isCancelled()>
pub fn WindowInsetsAnimationController::is_cancelled(
  self : WindowInsetsAnimationController,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_insets_animation_controller__is_cancelled.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn WindowInsetsAnimationController::is_cancelled_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets_animation_controller__is_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsAnimationController", b"isFinished", b"()Z", false,
)

///|
/// Returns whether this instance has been finished by a call to `#finish`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimationController#isFinished()>
pub fn WindowInsetsAnimationController::is_finished(
  self : WindowInsetsAnimationController,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_insets_animation_controller__is_finished.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn WindowInsetsAnimationController::is_finished_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets_animation_controller__is_ready : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsAnimationController", b"isReady", b"()Z", false,
)

///|
/// Returns whether this instance is ready to be used to control window insets.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimationController#isReady()>
pub fn WindowInsetsAnimationController::is_ready(
  self : WindowInsetsAnimationController,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_insets_animation_controller__is_ready.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn WindowInsetsAnimationController::is_ready_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets_animation_controller__set_insets_and_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsAnimationController", b"setInsetsAndAlpha", b"(Landroid/graphics/Insets;FF)V",
  false,
)

///|
/// Modifies the insets for the frame being drawn by indirectly moving the windows around in the system that are causing window insets.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimationController#setInsetsAndAlpha(android.graphics.Insets,%20float,%20float)>
pub fn[T : @AndroidGraphics.IsInsets] WindowInsetsAnimationController::set_insets_and_alpha(
  self : WindowInsetsAnimationController,
  insets : T?,
  alpha : Float,
  fraction : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_window_insets_animation_controller__set_insets_and_alpha.borrow_args(
    3,
  )
  let held0 = match insets {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_insets().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_f32(1, alpha)
  args.set_f32(2, fraction)
  m_window_insets_animation_controller__set_insets_and_alpha.invoke_void(
    self.0,
    args,
  )
  m_window_insets_animation_controller__set_insets_and_alpha.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn WindowInsetsAnimationController::set_insets_and_alpha_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets_animation_controller__shown_state_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsAnimationController", b"getShownStateInsets", b"()Landroid/graphics/Insets;",
  false,
)

///|
/// Retrieves the `Insets` when the windows this animation is controlling are fully shown.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimationController#getShownStateInsets()>
pub fn WindowInsetsAnimationController::shown_state_insets(
  self : WindowInsetsAnimationController,
) -> @AndroidGraphics.Insets raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_insets_animation_controller__shown_state_insets.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Insets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Insets::from_jobject(obj)
  }
}

///|
pub fn WindowInsetsAnimationController::shown_state_insets_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets_animation_controller__types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsAnimationController", b"getTypes", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimationController#getTypes()>
pub fn WindowInsetsAnimationController::types(
  self : WindowInsetsAnimationController,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_insets_animation_controller__types.invoke_i32_0(self.0)
  value
}

///|
pub fn WindowInsetsAnimationController::types_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] WindowInsetsAnimationController::cast(
  obj : T,
) -> WindowInsetsAnimationController? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.WindowInsetsAnimationController`.
pub fn WindowInsetsAnimationController::implement(
  hidden_state_insets~ : () -> @AndroidGraphics.Insets raise?,
  shown_state_insets~ : () -> @AndroidGraphics.Insets raise?,
  current_insets~ : () -> @AndroidGraphics.Insets raise?,
  current_fraction? : () -> Float raise?,
  current_alpha? : () -> Float raise?,
  types? : () -> Int32 raise?,
  set_insets_and_alpha? : (@AndroidGraphics.Insets?, Float, Float) -> Unit raise?,
  finish? : (Bool) -> Unit raise?,
  is_finished? : () -> Bool raise?,
  is_cancelled? : () -> Bool raise?,
) -> WindowInsetsAnimationController raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/WindowInsetsAnimationController"],
    (__sig, __args) => {
      if __sig == "getHiddenStateInsets()Landroid/graphics/Insets;" {
        Some(hidden_state_insets().as_jobject())
      } else if __sig == "getShownStateInsets()Landroid/graphics/Insets;" {
        Some(shown_state_insets().as_jobject())
      } else if __sig == "getCurrentInsets()Landroid/graphics/Insets;" {
        Some(current_insets().as_jobject())
      } else if __sig == "getCurrentFraction()F" {
        match current_fraction {
          None => Some(@JniRuntime.box_float((0.0 : Float)))
          Some(__cb) => Some(@JniRuntime.box_float(__cb()))
        }
      } else if __sig == "getCurrentAlpha()F" {
        match current_alpha {
          None => Some(@JniRuntime.box_float((0.0 : Float)))
          Some(__cb) => Some(@JniRuntime.box_float(__cb()))
        }
      } else if __sig == "getTypes()I" {
        match types {
          None => Some(@JniRuntime.box_int(0))
          Some(__cb) => Some(@JniRuntime.box_int(__cb()))
        }
      } else if __sig == "setInsetsAndAlpha(Landroid/graphics/Insets;FF)V" &&
        __args.length() >= 3 {
        match set_insets_and_alpha {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidGraphics.Insets? = match __args[0] {
              None => None
              Some(obj) => Some(@AndroidGraphics.Insets::from_jobject(obj))
            }
            let __a1 = @JniRuntime.unbox_float(__args[1])
            let __a2 = @JniRuntime.unbox_float(__args[2])
            __cb(__a0, __a1, __a2)
            None
          }
        }
      } else if __sig == "finish(Z)V" && __args.length() >= 1 {
        match finish {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_bool(__args[0])
            __cb(__a0)
            None
          }
        }
      } else if __sig == "isFinished()Z" {
        match is_finished {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => Some(@JniRuntime.box_bool(__cb()))
        }
      } else if __sig == "isCancelled()Z" {
        match is_cancelled {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => Some(@JniRuntime.box_bool(__cb()))
        }
      } else {
        None
      }
    },
  )
  WindowInsetsAnimationController::from_jobject(__proxy)
}
