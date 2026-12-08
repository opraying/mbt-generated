///|
/// Class representing the range of an `WindowInsetsAnimationCompat`
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsAnimationCompat.BoundsCompat>
/// java: androidx.core.view.WindowInsetsAnimationCompat$BoundsCompat
pub struct WindowInsetsAnimationCompat_BoundsCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WindowInsetsAnimationCompat_BoundsCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WindowInsetsAnimationCompat_BoundsCompat with fn from_jobject(
  obj,
) {
  WindowInsetsAnimationCompat_BoundsCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for WindowInsetsAnimationCompat_BoundsCompat with fn static_class_name() {
  Some(b"androidx/core/view/WindowInsetsAnimationCompat$BoundsCompat")
}

///|
pub impl Eq for WindowInsetsAnimationCompat_BoundsCompat with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for WindowInsetsAnimationCompat_BoundsCompat with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WindowInsetsAnimationCompat_BoundsCompat with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WindowInsetsAnimationCompat_BoundsCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WindowInsetsAnimationCompat_BoundsCompat with Eq::{equal, not_equal}

///|
pub extend WindowInsetsAnimationCompat_BoundsCompat with Hash::{
  hash_combine,
  hash,
}

///|
pub extend WindowInsetsAnimationCompat_BoundsCompat with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for WindowInsetsAnimationCompat_BoundsCompat with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WindowInsetsAnimationCompat_BoundsCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WindowInsetsAnimationCompat_BoundsCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsWindowInsetsAnimationCompat_BoundsCompat {
  fn as_window_insets_animation_compat_bounds_compat(Self) -> WindowInsetsAnimationCompat_BoundsCompat
}

///|
pub impl IsWindowInsetsAnimationCompat_BoundsCompat for WindowInsetsAnimationCompat_BoundsCompat with fn as_window_insets_animation_compat_bounds_compat(
  self,
) {
  self
}

///|
pub extend WindowInsetsAnimationCompat_BoundsCompat with IsWindowInsetsAnimationCompat_BoundsCompat::{
  as_window_insets_animation_compat_bounds_compat,
}

///|
pub impl @JavaLang.IsObject for WindowInsetsAnimationCompat_BoundsCompat with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WindowInsetsAnimationCompat_BoundsCompat with @JavaLang.IsObject::{
  as_object,
}

///|
let m_window_insets_animation_compat_bounds_compat__inset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsAnimationCompat$BoundsCompat", b"inset", b"(Landroidx/core/graphics/Insets;)Landroidx/core/view/WindowInsetsAnimationCompat$BoundsCompat;",
  false,
)

///|
/// Insets both the lower and upper bound by the specified insets.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsAnimationCompat.BoundsCompat#inset(androidx.core.graphics.Insets)>
pub fn[T : @AndroidxCoreGraphics.IsInsets] WindowInsetsAnimationCompat_BoundsCompat::inset(
  self : WindowInsetsAnimationCompat_BoundsCompat,
  insets : T,
) -> WindowInsetsAnimationCompat_BoundsCompat {
  let value = m_window_insets_animation_compat_bounds_compat__inset.invoke_obj_obj(
    self.0,
    insets.as_insets().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsetsAnimationCompat_BoundsCompat::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => WindowInsetsAnimationCompat_BoundsCompat::from_jobject(obj)
  }
}

///|
let m_window_insets_animation_compat_bounds_compat__lower_bound : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsAnimationCompat$BoundsCompat", b"getLowerBound",
  b"()Landroidx/core/graphics/Insets;", false,
)

///|
/// Queries the lower inset bound of the animation.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsAnimationCompat.BoundsCompat#getLowerBound()>
pub fn WindowInsetsAnimationCompat_BoundsCompat::lower_bound(
  self : WindowInsetsAnimationCompat_BoundsCompat,
) -> @AndroidxCoreGraphics.Insets {
  let value = m_window_insets_animation_compat_bounds_compat__lower_bound.invoke_obj_0(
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
let m_window_insets_animation_compat_bounds_compat__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsAnimationCompat$BoundsCompat", b"<init>", b"(Landroidx/core/graphics/Insets;Landroidx/core/graphics/Insets;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsAnimationCompat.BoundsCompat#BoundsCompat(androidx.core.graphics.Insets,%20androidx.core.graphics.Insets)>
pub fn[T0 : @AndroidxCoreGraphics.IsInsets, T1 : @AndroidxCoreGraphics.IsInsets] WindowInsetsAnimationCompat_BoundsCompat::new(
  lower_bound : T0,
  upper_bound : T1,
) -> WindowInsetsAnimationCompat_BoundsCompat {
  let args = m_window_insets_animation_compat_bounds_compat__new.borrow_args(2)
  let held0 = lower_bound.as_insets().as_jobject()
  args.set_obj(0, held0)
  let held1 = upper_bound.as_insets().as_jobject()
  args.set_obj(1, held1)
  let made = m_window_insets_animation_compat_bounds_compat__new.invoke_new(
    args,
  )
  m_window_insets_animation_compat_bounds_compat__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => WindowInsetsAnimationCompat_BoundsCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WindowInsetsAnimationCompat_BoundsCompat::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_window_insets_animation_compat_bounds_compat__to_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsAnimationCompat$BoundsCompat", b"toBounds", b"()Landroid/view/WindowInsetsAnimation$Bounds;",
  false,
)

///|
/// Creates a new instance of `WindowInsetsAnimation.Bounds` from this compat instance.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsAnimationCompat.BoundsCompat#toBounds()>
pub fn WindowInsetsAnimationCompat_BoundsCompat::to_bounds(
  self : WindowInsetsAnimationCompat_BoundsCompat,
) -> @AndroidView.WindowInsetsAnimation_Bounds {
  let value = m_window_insets_animation_compat_bounds_compat__to_bounds.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidView.WindowInsetsAnimation_Bounds::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidView.WindowInsetsAnimation_Bounds::from_jobject(obj)
  }
}

///|
let m_window_insets_animation_compat_bounds_compat__to_bounds_compat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsAnimationCompat$BoundsCompat", b"toBoundsCompat",
  b"(Landroid/view/WindowInsetsAnimation$Bounds;)Landroidx/core/view/WindowInsetsAnimationCompat$BoundsCompat;",
  true,
)

///|
/// Create a new insance of `BoundsCompat` using the provided platform `android.view.WindowInsetsAnimation.Bounds`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsAnimationCompat.BoundsCompat#toBoundsCompat(android.view.WindowInsetsAnimation.Bounds)>
pub fn[T : @AndroidView.IsWindowInsetsAnimation_Bounds] WindowInsetsAnimationCompat_BoundsCompat::to_bounds_compat(
  bounds : T,
) -> WindowInsetsAnimationCompat_BoundsCompat {
  let value = m_window_insets_animation_compat_bounds_compat__to_bounds_compat.invoke_static_obj_obj(
    bounds.as_window_insets_animation_bounds().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsetsAnimationCompat_BoundsCompat::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => WindowInsetsAnimationCompat_BoundsCompat::from_jobject(obj)
  }
}

///|
let m_window_insets_animation_compat_bounds_compat__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsAnimationCompat$BoundsCompat", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsAnimationCompat.BoundsCompat#toString()>
pub fn WindowInsetsAnimationCompat_BoundsCompat::to_string_(
  self : WindowInsetsAnimationCompat_BoundsCompat,
) -> String? {
  let value = m_window_insets_animation_compat_bounds_compat__to_string_.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_window_insets_animation_compat_bounds_compat__upper_bound : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsAnimationCompat$BoundsCompat", b"getUpperBound",
  b"()Landroidx/core/graphics/Insets;", false,
)

///|
/// Queries the upper inset bound of the animation.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsAnimationCompat.BoundsCompat#getUpperBound()>
pub fn WindowInsetsAnimationCompat_BoundsCompat::upper_bound(
  self : WindowInsetsAnimationCompat_BoundsCompat,
) -> @AndroidxCoreGraphics.Insets {
  let value = m_window_insets_animation_compat_bounds_compat__upper_bound.invoke_obj_0(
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
pub fn[T : @JniRuntime.JavaObject] WindowInsetsAnimationCompat_BoundsCompat::cast(
  obj : T,
) -> WindowInsetsAnimationCompat_BoundsCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
