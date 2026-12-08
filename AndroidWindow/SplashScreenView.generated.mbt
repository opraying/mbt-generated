///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/SplashScreenView>
/// java: android.window.SplashScreenView
pub struct SplashScreenView(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SplashScreenView with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SplashScreenView with fn from_jobject(obj) {
  SplashScreenView(obj)
}

///|
pub impl @JniRuntime.JavaObject for SplashScreenView with fn static_class_name() {
  Some(b"android/window/SplashScreenView")
}

///|
pub impl Eq for SplashScreenView with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SplashScreenView with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SplashScreenView with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SplashScreenView with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SplashScreenView with Eq::{equal, not_equal}

///|
pub extend SplashScreenView with Hash::{hash_combine, hash}

///|
pub extend SplashScreenView with Show::{output, to_string}

///|
pub impl @debug.Debug for SplashScreenView with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SplashScreenView",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SplashScreenView with @debug.Debug::{to_repr}

///|
pub(open) trait IsSplashScreenView {
  fn as_splash_screen_view(Self) -> SplashScreenView
}

///|
pub impl IsSplashScreenView for SplashScreenView with fn as_splash_screen_view(
  self,
) {
  self
}

///|
pub extend SplashScreenView with IsSplashScreenView::{as_splash_screen_view}

///|
pub impl @AndroidGraphicsDrawable.IsDrawable_Callback for SplashScreenView with fn as_drawable_callback(
  self,
) {
  @AndroidGraphicsDrawable.Drawable_Callback::from_jobject(self.0)
}

///|
pub extend SplashScreenView with @AndroidGraphicsDrawable.IsDrawable_Callback::{
  as_drawable_callback,
}

///|
pub fn SplashScreenView::as_key_event_callback(
  self : SplashScreenView,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn SplashScreenView::as_view(
  self : SplashScreenView,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn SplashScreenView::as_view_group(
  self : SplashScreenView,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn SplashScreenView::as_view_manager(
  self : SplashScreenView,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn SplashScreenView::as_view_parent(
  self : SplashScreenView,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn SplashScreenView::as_accessibility_event_source(
  self : SplashScreenView,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn SplashScreenView::as_frame_layout(
  self : SplashScreenView,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl @JavaLang.IsObject for SplashScreenView with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SplashScreenView with @JavaLang.IsObject::{as_object}

///|
let m_splash_screen_view__icon_animation_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/window/SplashScreenView", b"getIconAnimationDuration", b"()Ljava/time/Duration;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/SplashScreenView#getIconAnimationDuration()>
pub fn SplashScreenView::icon_animation_duration(
  self : SplashScreenView,
) -> @JavaTime.Duration? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_splash_screen_view__icon_animation_duration.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaTime.Duration::from_jobject(obj))
  }
}

///|
pub fn SplashScreenView::icon_animation_duration_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_splash_screen_view__icon_animation_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/window/SplashScreenView", b"getIconAnimationStart", b"()Ljava/time/Instant;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/SplashScreenView#getIconAnimationStart()>
pub fn SplashScreenView::icon_animation_start(
  self : SplashScreenView,
) -> @JavaTime.Instant? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_splash_screen_view__icon_animation_start.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaTime.Instant::from_jobject(obj))
  }
}

///|
pub fn SplashScreenView::icon_animation_start_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_splash_screen_view__icon_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/window/SplashScreenView", b"getIconView", b"()Landroid/view/View;", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/SplashScreenView#getIconView()>
pub fn SplashScreenView::icon_view(
  self : SplashScreenView,
) -> @JniRuntime.JObject? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_splash_screen_view__icon_view.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
pub fn SplashScreenView::icon_view_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_splash_screen_view__on_detached_from_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/window/SplashScreenView", b"onDetachedFromWindow", b"()V", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/SplashScreenView#onDetachedFromWindow()>
pub fn SplashScreenView::on_detached_from_window(
  self : SplashScreenView,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_splash_screen_view__on_detached_from_window.invoke_void_0(self.0)
}

///|
pub fn SplashScreenView::on_detached_from_window_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_splash_screen_view__on_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/window/SplashScreenView", b"onLayout", b"(ZIIII)V", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/SplashScreenView#onLayout(boolean,%20int,%20int,%20int,%20int)>
pub fn SplashScreenView::on_layout(
  self : SplashScreenView,
  changed : Bool,
  l : Int32,
  t : Int32,
  r : Int32,
  b : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_splash_screen_view__on_layout.borrow_args(5)
  args.set_bool(0, changed)
  args.set_i32(1, l)
  args.set_i32(2, t)
  args.set_i32(3, r)
  args.set_i32(4, b)
  m_splash_screen_view__on_layout.invoke_void(self.0, args)
  m_splash_screen_view__on_layout.release_args()
}

///|
pub fn SplashScreenView::on_layout_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_splash_screen_view__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/window/SplashScreenView", b"remove", b"()V", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/SplashScreenView#remove()>
pub fn SplashScreenView::remove(
  self : SplashScreenView,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_splash_screen_view__remove.invoke_void_0(self.0)
}

///|
pub fn SplashScreenView::remove_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_splash_screen_view__set_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/window/SplashScreenView", b"setAlpha", b"(F)V", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/SplashScreenView#setAlpha(float)>
pub fn SplashScreenView::set_alpha(
  self : SplashScreenView,
  alpha : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_splash_screen_view__set_alpha.invoke_void_f32(self.0, alpha)
}

///|
pub fn SplashScreenView::set_alpha_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] SplashScreenView::cast(
  obj : T,
) -> SplashScreenView? {
  @JniRuntime.cast(obj.as_jobject())
}
