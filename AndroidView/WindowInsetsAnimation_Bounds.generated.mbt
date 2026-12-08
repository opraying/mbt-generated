///|
/// Class representing the range of an `WindowInsetsAnimation`
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimation.Bounds>
/// java: android.view.WindowInsetsAnimation$Bounds
pub struct WindowInsetsAnimation_Bounds(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WindowInsetsAnimation_Bounds with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WindowInsetsAnimation_Bounds with fn from_jobject(
  obj,
) {
  WindowInsetsAnimation_Bounds(obj)
}

///|
pub impl @JniRuntime.JavaObject for WindowInsetsAnimation_Bounds with fn static_class_name() {
  Some(b"android/view/WindowInsetsAnimation$Bounds")
}

///|
pub impl Eq for WindowInsetsAnimation_Bounds with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WindowInsetsAnimation_Bounds with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WindowInsetsAnimation_Bounds with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WindowInsetsAnimation_Bounds with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WindowInsetsAnimation_Bounds with Eq::{equal, not_equal}

///|
pub extend WindowInsetsAnimation_Bounds with Hash::{hash_combine, hash}

///|
pub extend WindowInsetsAnimation_Bounds with Show::{output, to_string}

///|
pub impl @debug.Debug for WindowInsetsAnimation_Bounds with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WindowInsetsAnimation_Bounds",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WindowInsetsAnimation_Bounds with @debug.Debug::{to_repr}

///|
pub(open) trait IsWindowInsetsAnimation_Bounds {
  fn as_window_insets_animation_bounds(Self) -> WindowInsetsAnimation_Bounds
}

///|
pub impl IsWindowInsetsAnimation_Bounds for WindowInsetsAnimation_Bounds with fn as_window_insets_animation_bounds(
  self,
) {
  self
}

///|
pub extend WindowInsetsAnimation_Bounds with IsWindowInsetsAnimation_Bounds::{
  as_window_insets_animation_bounds,
}

///|
pub impl @JavaLang.IsObject for WindowInsetsAnimation_Bounds with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WindowInsetsAnimation_Bounds with @JavaLang.IsObject::{as_object}

///|
let m_window_insets_animation_bounds__inset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsAnimation$Bounds", b"inset", b"(Landroid/graphics/Insets;)Landroid/view/WindowInsetsAnimation$Bounds;",
  false,
)

///|
/// Insets both the lower and upper bound by the specified insets.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimation.Bounds#inset(android.graphics.Insets)>
pub fn[T : @AndroidGraphics.IsInsets] WindowInsetsAnimation_Bounds::inset(
  self : WindowInsetsAnimation_Bounds,
  insets : T,
) -> WindowInsetsAnimation_Bounds raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_insets_animation_bounds__inset.invoke_obj_obj(
    self.0,
    insets.as_insets().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsetsAnimation_Bounds::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsetsAnimation_Bounds::from_jobject(obj)
  }
}

///|
pub fn WindowInsetsAnimation_Bounds::inset_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets_animation_bounds__lower_bound : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsAnimation$Bounds", b"getLowerBound", b"()Landroid/graphics/Insets;",
  false,
)

///|
/// Queries the lower inset bound of the animation.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimation.Bounds#getLowerBound()>
pub fn WindowInsetsAnimation_Bounds::lower_bound(
  self : WindowInsetsAnimation_Bounds,
) -> @AndroidGraphics.Insets raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_insets_animation_bounds__lower_bound.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Insets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Insets::from_jobject(obj)
  }
}

///|
pub fn WindowInsetsAnimation_Bounds::lower_bound_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets_animation_bounds__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsAnimation$Bounds", b"<init>", b"(Landroid/graphics/Insets;Landroid/graphics/Insets;)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimation.Bounds#Bounds(android.graphics.Insets,%20android.graphics.Insets)>
pub fn[T0 : @AndroidGraphics.IsInsets, T1 : @AndroidGraphics.IsInsets] WindowInsetsAnimation_Bounds::new(
  lower_bound : T0,
  upper_bound : T1,
) -> WindowInsetsAnimation_Bounds raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_window_insets_animation_bounds__new.borrow_args(2)
  let held0 = lower_bound.as_insets().as_jobject()
  args.set_obj(0, held0)
  let held1 = upper_bound.as_insets().as_jobject()
  args.set_obj(1, held1)
  let made = m_window_insets_animation_bounds__new.invoke_new(args)
  m_window_insets_animation_bounds__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => WindowInsetsAnimation_Bounds::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WindowInsetsAnimation_Bounds::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn WindowInsetsAnimation_Bounds::new_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets_animation_bounds__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsAnimation$Bounds", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimation.Bounds#toString()>
pub fn WindowInsetsAnimation_Bounds::to_string_(
  self : WindowInsetsAnimation_Bounds,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_insets_animation_bounds__to_string_.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn WindowInsetsAnimation_Bounds::to_string__available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets_animation_bounds__upper_bound : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsAnimation$Bounds", b"getUpperBound", b"()Landroid/graphics/Insets;",
  false,
)

///|
/// Queries the upper inset bound of the animation.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsAnimation.Bounds#getUpperBound()>
pub fn WindowInsetsAnimation_Bounds::upper_bound(
  self : WindowInsetsAnimation_Bounds,
) -> @AndroidGraphics.Insets raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_insets_animation_bounds__upper_bound.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Insets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Insets::from_jobject(obj)
  }
}

///|
pub fn WindowInsetsAnimation_Bounds::upper_bound_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] WindowInsetsAnimation_Bounds::cast(
  obj : T,
) -> WindowInsetsAnimation_Bounds? {
  @JniRuntime.cast(obj.as_jobject())
}
