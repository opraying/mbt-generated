///|
/// Metrics about a Window, consisting of the bounds and `WindowInsets`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowMetrics>
/// java: android.view.WindowMetrics
pub struct WindowMetrics(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WindowMetrics with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WindowMetrics with fn from_jobject(obj) {
  WindowMetrics(obj)
}

///|
pub impl @JniRuntime.JavaObject for WindowMetrics with fn static_class_name() {
  Some(b"android/view/WindowMetrics")
}

///|
pub impl Eq for WindowMetrics with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WindowMetrics with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WindowMetrics with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WindowMetrics with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WindowMetrics with Eq::{equal, not_equal}

///|
pub extend WindowMetrics with Hash::{hash_combine, hash}

///|
pub extend WindowMetrics with Show::{output, to_string}

///|
pub impl @debug.Debug for WindowMetrics with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WindowMetrics",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WindowMetrics with @debug.Debug::{to_repr}

///|
pub(open) trait IsWindowMetrics {
  fn as_window_metrics(Self) -> WindowMetrics
}

///|
pub impl IsWindowMetrics for WindowMetrics with fn as_window_metrics(self) {
  self
}

///|
pub extend WindowMetrics with IsWindowMetrics::{as_window_metrics}

///|
pub impl @JavaLang.IsObject for WindowMetrics with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WindowMetrics with @JavaLang.IsObject::{as_object}

///|
let m_window_metrics__bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowMetrics", b"getBounds", b"()Landroid/graphics/Rect;", false,
)

///|
/// Returns the bounds of the area associated with this window or `UiContext`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowMetrics#getBounds()>
pub fn WindowMetrics::bounds(
  self : WindowMetrics,
) -> @AndroidGraphics.Rect raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_metrics__bounds.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Rect::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Rect::from_jobject(obj)
  }
}

///|
pub fn WindowMetrics::bounds_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_metrics__density : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowMetrics", b"getDensity", b"()F", false,
)

///|
/// Returns the density of the area associated with this window or `UiContext`, which uses the same units as `android.util.DisplayMetrics#density`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowMetrics#getDensity()>
pub fn WindowMetrics::density(
  self : WindowMetrics,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_window_metrics__density.invoke_f32_0(self.0)
  value
}

///|
pub fn WindowMetrics::density_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_window_metrics__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowMetrics", b"<init>", b"(Landroid/graphics/Rect;Landroid/view/WindowInsets;)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowMetrics#WindowMetrics(android.graphics.Rect,%20android.view.WindowInsets)>
pub fn[T0 : @AndroidGraphics.IsRect, T1 : IsWindowInsets] WindowMetrics::new(
  bounds : T0,
  window_insets : T1,
) -> WindowMetrics raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_window_metrics__new.borrow_args(2)
  let held0 = bounds.as_rect().as_jobject()
  args.set_obj(0, held0)
  let held1 = window_insets.as_window_insets().as_jobject()
  args.set_obj(1, held1)
  let made = m_window_metrics__new.invoke_new(args)
  m_window_metrics__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => WindowMetrics::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WindowMetrics::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn WindowMetrics::new_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_metrics__new_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowMetrics", b"<init>", b"(Landroid/graphics/Rect;Landroid/view/WindowInsets;F)V",
  false,
)

///|
/// The constructor to create a `WindowMetrics` instance.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowMetrics#WindowMetrics(android.graphics.Rect,%20android.view.WindowInsets,%20float)>
pub fn[T0 : @AndroidGraphics.IsRect, T1 : IsWindowInsets] WindowMetrics::new_float(
  bounds : T0,
  window_insets : T1,
  density : Float,
) -> WindowMetrics raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_window_metrics__new_float.borrow_args(3)
  let held0 = bounds.as_rect().as_jobject()
  args.set_obj(0, held0)
  let held1 = window_insets.as_window_insets().as_jobject()
  args.set_obj(1, held1)
  args.set_f32(2, density)
  let made = m_window_metrics__new_float.invoke_new(args)
  m_window_metrics__new_float.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => WindowMetrics::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WindowMetrics::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn WindowMetrics::new_float_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_window_metrics__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowMetrics", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowMetrics#toString()>
pub fn WindowMetrics::to_string_(
  self : WindowMetrics,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_metrics__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn WindowMetrics::to_string__available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_metrics__window_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowMetrics", b"getWindowInsets", b"()Landroid/view/WindowInsets;",
  false,
)

///|
/// Returns the `WindowInsets` of the area associated with this window or `UiContext`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowMetrics#getWindowInsets()>
pub fn WindowMetrics::window_insets(
  self : WindowMetrics,
) -> WindowInsets raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_metrics__window_insets.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsets::from_jobject(obj)
  }
}

///|
pub fn WindowMetrics::window_insets_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] WindowMetrics::cast(
  obj : T,
) -> WindowMetrics? {
  @JniRuntime.cast(obj.as_jobject())
}
