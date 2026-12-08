///|
/// Class representing an animation of a set of windows that cause insets.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimation>
/// java: android.view.WindowInsetsAnimation
pub struct WindowInsetsAnimation(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WindowInsetsAnimation with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WindowInsetsAnimation with fn from_jobject(
  obj,
) {
  WindowInsetsAnimation(obj)
}

///|
pub impl @JniRuntime.JavaObject for WindowInsetsAnimation with fn static_class_name() {
  Some(b"android/view/WindowInsetsAnimation")
}

///|
pub impl Eq for WindowInsetsAnimation with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WindowInsetsAnimation with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WindowInsetsAnimation with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WindowInsetsAnimation with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WindowInsetsAnimation with Eq::{equal, not_equal}

///|
pub extend WindowInsetsAnimation with Hash::{hash_combine, hash}

///|
pub extend WindowInsetsAnimation with Show::{output, to_string}

///|
pub impl @debug.Debug for WindowInsetsAnimation with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WindowInsetsAnimation",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WindowInsetsAnimation with @debug.Debug::{to_repr}

///|
pub(open) trait IsWindowInsetsAnimation {
  fn as_window_insets_animation(Self) -> WindowInsetsAnimation
}

///|
pub impl IsWindowInsetsAnimation for WindowInsetsAnimation with fn as_window_insets_animation(
  self,
) {
  self
}

///|
pub extend WindowInsetsAnimation with IsWindowInsetsAnimation::{
  as_window_insets_animation,
}

///|
pub impl @JavaLang.IsObject for WindowInsetsAnimation with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WindowInsetsAnimation with @JavaLang.IsObject::{as_object}

///|
let m_window_insets_animation__alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsAnimation", b"getAlpha", b"()F", false,
)

///|
/// Retrieves the translucency of the windows that are animating.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimation#getAlpha()>
pub fn WindowInsetsAnimation::alpha(
  self : WindowInsetsAnimation,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_insets_animation__alpha.invoke_f32_0(self.0)
  value
}

///|
pub fn WindowInsetsAnimation::alpha_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets_animation__duration_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsAnimation", b"getDurationMillis", b"()J", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimation#getDurationMillis()>
pub fn WindowInsetsAnimation::duration_millis(
  self : WindowInsetsAnimation,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_insets_animation__duration_millis.invoke_i64_0(self.0)
  value
}

///|
pub fn WindowInsetsAnimation::duration_millis_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets_animation__fraction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsAnimation", b"getFraction", b"()F", false,
)

///|
/// Returns the raw fractional progress of this animation between start state of the animation and the end state of the animation.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimation#getFraction()>
pub fn WindowInsetsAnimation::fraction(
  self : WindowInsetsAnimation,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_insets_animation__fraction.invoke_f32_0(self.0)
  value
}

///|
pub fn WindowInsetsAnimation::fraction_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets_animation__interpolated_fraction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsAnimation", b"getInterpolatedFraction", b"()F", false,
)

///|
/// Returns the interpolated fractional progress of this animation between start state of the animation and the end state of the animation.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimation#getInterpolatedFraction()>
pub fn WindowInsetsAnimation::interpolated_fraction(
  self : WindowInsetsAnimation,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_insets_animation__interpolated_fraction.invoke_f32_0(
    self.0,
  )
  value
}

///|
pub fn WindowInsetsAnimation::interpolated_fraction_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets_animation__interpolator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsAnimation", b"getInterpolator", b"()Landroid/view/animation/Interpolator;",
  false,
)

///|
/// Retrieves the interpolator used for this animation, or `null` if this animation doesn't follow an interpolation curved.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimation#getInterpolator()>
pub fn WindowInsetsAnimation::interpolator(
  self : WindowInsetsAnimation,
) -> @JniRuntime.JObject? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_insets_animation__interpolator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
pub fn WindowInsetsAnimation::interpolator_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets_animation__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsAnimation", b"<init>", b"(ILandroid/view/animation/Interpolator;J)V",
  false,
)

///|
/// Creates a new `WindowInsetsAnimation` object.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimation#WindowInsetsAnimation(int,%20android.view.animation.Interpolator,%20long)>
pub fn WindowInsetsAnimation::new(
  type_mask : Int32,
  interpolator : @JniRuntime.JObject?,
  duration_millis : Int64,
) -> WindowInsetsAnimation raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_window_insets_animation__new.borrow_args(3)
  args.set_i32(0, type_mask)
  let held1 = match interpolator {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i64(2, duration_millis)
  let made = m_window_insets_animation__new.invoke_new(args)
  m_window_insets_animation__new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => WindowInsetsAnimation::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WindowInsetsAnimation::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn WindowInsetsAnimation::new_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets_animation__set_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsAnimation", b"setAlpha", b"(F)V", false,
)

///|
/// Sets the translucency of the windows that are animating.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimation#setAlpha(float)>
pub fn WindowInsetsAnimation::set_alpha(
  self : WindowInsetsAnimation,
  alpha : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_window_insets_animation__set_alpha.invoke_void_f32(self.0, alpha)
}

///|
pub fn WindowInsetsAnimation::set_alpha_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets_animation__set_fraction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsAnimation", b"setFraction", b"(F)V", false,
)

///|
/// Set fraction of the progress if `WindowInsets.Type` animation is controlled by the app.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimation#setFraction(float)>
pub fn WindowInsetsAnimation::set_fraction(
  self : WindowInsetsAnimation,
  fraction : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_window_insets_animation__set_fraction.invoke_void_f32(self.0, fraction)
}

///|
pub fn WindowInsetsAnimation::set_fraction_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets_animation__type_mask : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsAnimation", b"getTypeMask", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimation#getTypeMask()>
pub fn WindowInsetsAnimation::type_mask(
  self : WindowInsetsAnimation,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_insets_animation__type_mask.invoke_i32_0(self.0)
  value
}

///|
pub fn WindowInsetsAnimation::type_mask_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] WindowInsetsAnimation::cast(
  obj : T,
) -> WindowInsetsAnimation? {
  @JniRuntime.cast(obj.as_jobject())
}
