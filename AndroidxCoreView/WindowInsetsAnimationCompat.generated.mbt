///|
/// Class representing an animation of a set of windows that cause insets.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsAnimationCompat>
/// java: androidx.core.view.WindowInsetsAnimationCompat
pub struct WindowInsetsAnimationCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WindowInsetsAnimationCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WindowInsetsAnimationCompat with fn from_jobject(
  obj,
) {
  WindowInsetsAnimationCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for WindowInsetsAnimationCompat with fn static_class_name() {
  Some(b"androidx/core/view/WindowInsetsAnimationCompat")
}

///|
pub impl Eq for WindowInsetsAnimationCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WindowInsetsAnimationCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WindowInsetsAnimationCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WindowInsetsAnimationCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WindowInsetsAnimationCompat with Eq::{equal, not_equal}

///|
pub extend WindowInsetsAnimationCompat with Hash::{hash_combine, hash}

///|
pub extend WindowInsetsAnimationCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for WindowInsetsAnimationCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WindowInsetsAnimationCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WindowInsetsAnimationCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsWindowInsetsAnimationCompat {
  fn as_window_insets_animation_compat(Self) -> WindowInsetsAnimationCompat
}

///|
pub impl IsWindowInsetsAnimationCompat for WindowInsetsAnimationCompat with fn as_window_insets_animation_compat(
  self,
) {
  self
}

///|
pub extend WindowInsetsAnimationCompat with IsWindowInsetsAnimationCompat::{
  as_window_insets_animation_compat,
}

///|
pub impl @JavaLang.IsObject for WindowInsetsAnimationCompat with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WindowInsetsAnimationCompat with @JavaLang.IsObject::{as_object}

///|
let m_window_insets_animation_compat__alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsAnimationCompat", b"getAlpha", b"()F", false,
)

///|
/// Retrieves the translucency of the windows that are animating.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsAnimationCompat#getAlpha()>
pub fn WindowInsetsAnimationCompat::alpha(
  self : WindowInsetsAnimationCompat,
) -> Float {
  let value = m_window_insets_animation_compat__alpha.invoke_f32_0(self.0)
  value
}

///|
let m_window_insets_animation_compat__duration_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsAnimationCompat", b"getDurationMillis", b"()J",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsAnimationCompat#getDurationMillis()>
pub fn WindowInsetsAnimationCompat::duration_millis(
  self : WindowInsetsAnimationCompat,
) -> Int64 {
  let value = m_window_insets_animation_compat__duration_millis.invoke_i64_0(
    self.0,
  )
  value
}

///|
let m_window_insets_animation_compat__fraction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsAnimationCompat", b"getFraction", b"()F", false,
)

///|
/// Returns the raw fractional progress of this animation between start state of the animation and the end state of the animation.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsAnimationCompat#getFraction()>
pub fn WindowInsetsAnimationCompat::fraction(
  self : WindowInsetsAnimationCompat,
) -> Float {
  let value = m_window_insets_animation_compat__fraction.invoke_f32_0(self.0)
  value
}

///|
let m_window_insets_animation_compat__interpolated_fraction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsAnimationCompat", b"getInterpolatedFraction",
  b"()F", false,
)

///|
/// Returns the interpolated fractional progress of this animation between start state of the animation and the end state of the animation.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsAnimationCompat#getInterpolatedFraction()>
pub fn WindowInsetsAnimationCompat::interpolated_fraction(
  self : WindowInsetsAnimationCompat,
) -> Float {
  let value = m_window_insets_animation_compat__interpolated_fraction.invoke_f32_0(
    self.0,
  )
  value
}

///|
let m_window_insets_animation_compat__interpolator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsAnimationCompat", b"getInterpolator", b"()Landroid/view/animation/Interpolator;",
  false,
)

///|
/// Retrieves the interpolator used for this animation, or `null` if this animation doesn't follow an interpolation curved.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsAnimationCompat#getInterpolator()>
pub fn WindowInsetsAnimationCompat::interpolator(
  self : WindowInsetsAnimationCompat,
) -> @AndroidViewAnimation.Interpolator? {
  let value = m_window_insets_animation_compat__interpolator.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidViewAnimation.Interpolator::from_jobject(obj))
  }
}

///|
let m_window_insets_animation_compat__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsAnimationCompat", b"<init>", b"(ILandroid/view/animation/Interpolator;J)V",
  false,
)

///|
/// Creates a new `WindowInsetsAnimationCompat` object.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsAnimationCompat#WindowInsetsAnimationCompat(int,%20android.view.animation.Interpolator,%20long)>
pub fn[T : @AndroidViewAnimation.IsInterpolator] WindowInsetsAnimationCompat::new(
  type_mask : Int32,
  interpolator : T?,
  duration_millis : Int64,
) -> WindowInsetsAnimationCompat {
  let args = m_window_insets_animation_compat__new.borrow_args(3)
  args.set_i32(0, type_mask)
  let held1 = match interpolator {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_interpolator().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i64(2, duration_millis)
  let made = m_window_insets_animation_compat__new.invoke_new(args)
  m_window_insets_animation_compat__new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => WindowInsetsAnimationCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WindowInsetsAnimationCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_window_insets_animation_compat__set_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsAnimationCompat", b"setAlpha", b"(F)V", false,
)

///|
/// Sets the translucency of the windows that are animating.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsAnimationCompat#setAlpha(float)>
pub fn WindowInsetsAnimationCompat::set_alpha(
  self : WindowInsetsAnimationCompat,
  alpha : Float,
) -> Unit {
  m_window_insets_animation_compat__set_alpha.invoke_void_f32(self.0, alpha)
}

///|
let m_window_insets_animation_compat__set_fraction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsAnimationCompat", b"setFraction", b"(F)V", false,
)

///|
/// Set fraction of the progress if `Type` animation is controlled by the app.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsAnimationCompat#setFraction(float)>
pub fn WindowInsetsAnimationCompat::set_fraction(
  self : WindowInsetsAnimationCompat,
  fraction : Float,
) -> Unit {
  m_window_insets_animation_compat__set_fraction.invoke_void_f32(
    self.0,
    fraction,
  )
}

///|
let m_window_insets_animation_compat__type_mask : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsAnimationCompat", b"getTypeMask", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsAnimationCompat#getTypeMask()>
pub fn WindowInsetsAnimationCompat::type_mask(
  self : WindowInsetsAnimationCompat,
) -> Int32 {
  let value = m_window_insets_animation_compat__type_mask.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] WindowInsetsAnimationCompat::cast(
  obj : T,
) -> WindowInsetsAnimationCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
