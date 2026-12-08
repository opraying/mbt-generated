///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/SplashScreen.OnExitAnimationListener>
/// java: android.window.SplashScreen$OnExitAnimationListener
pub struct SplashScreen_OnExitAnimationListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SplashScreen_OnExitAnimationListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SplashScreen_OnExitAnimationListener with fn from_jobject(
  obj,
) {
  SplashScreen_OnExitAnimationListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for SplashScreen_OnExitAnimationListener with fn static_class_name() {
  Some(b"android/window/SplashScreen$OnExitAnimationListener")
}

///|
pub impl Eq for SplashScreen_OnExitAnimationListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SplashScreen_OnExitAnimationListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SplashScreen_OnExitAnimationListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SplashScreen_OnExitAnimationListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SplashScreen_OnExitAnimationListener with Eq::{equal, not_equal}

///|
pub extend SplashScreen_OnExitAnimationListener with Hash::{hash_combine, hash}

///|
pub extend SplashScreen_OnExitAnimationListener with Show::{output, to_string}

///|
pub impl @debug.Debug for SplashScreen_OnExitAnimationListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "SplashScreen_OnExitAnimationListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SplashScreen_OnExitAnimationListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsSplashScreen_OnExitAnimationListener {
  fn as_splash_screen_on_exit_animation_listener(Self) -> SplashScreen_OnExitAnimationListener
}

///|
pub impl IsSplashScreen_OnExitAnimationListener for SplashScreen_OnExitAnimationListener with fn as_splash_screen_on_exit_animation_listener(
  self,
) {
  self
}

///|
pub extend SplashScreen_OnExitAnimationListener with IsSplashScreen_OnExitAnimationListener::{
  as_splash_screen_on_exit_animation_listener,
}

///|
pub impl @JavaLang.IsObject for SplashScreen_OnExitAnimationListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SplashScreen_OnExitAnimationListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_splash_screen_on_exit_animation_listener__on_splash_screen_exit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/window/SplashScreen$OnExitAnimationListener", b"onSplashScreenExit",
  b"(Landroid/window/SplashScreenView;)V", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/SplashScreen.OnExitAnimationListener#onSplashScreenExit(android.window.SplashScreenView)>
pub fn[T : IsSplashScreenView] SplashScreen_OnExitAnimationListener::on_splash_screen_exit(
  self : SplashScreen_OnExitAnimationListener,
  arg0 : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_splash_screen_on_exit_animation_listener__on_splash_screen_exit.invoke_void_obj(
    self.0,
    arg0.as_splash_screen_view().as_jobject(),
  )
}

///|
pub fn SplashScreen_OnExitAnimationListener::on_splash_screen_exit_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] SplashScreen_OnExitAnimationListener::cast(
  obj : T,
) -> SplashScreen_OnExitAnimationListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.window.SplashScreen$OnExitAnimationListener.onSplashScreenExit`.
pub fn SplashScreen_OnExitAnimationListener::implement(
  on_splash_screen_exit : (SplashScreenView) -> Unit raise?,
) -> SplashScreen_OnExitAnimationListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/window/SplashScreen$OnExitAnimationListener"],
    (__sig, __args) => {
      if __sig == "onSplashScreenExit(Landroid/window/SplashScreenView;)V" &&
        __args.length() >= 1 {
        let __a0 : SplashScreenView = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            SplashScreenView::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => SplashScreenView::from_jobject(obj)
        }
        on_splash_screen_exit(__a0)
        None
      } else {
        None
      }
    },
  )
  SplashScreen_OnExitAnimationListener::from_jobject(__proxy)
}
