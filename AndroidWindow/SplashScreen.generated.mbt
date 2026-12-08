///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/SplashScreen>
/// java: android.window.SplashScreen
pub struct SplashScreen(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SplashScreen with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SplashScreen with fn from_jobject(obj) {
  SplashScreen(obj)
}

///|
pub impl @JniRuntime.JavaObject for SplashScreen with fn static_class_name() {
  Some(b"android/window/SplashScreen")
}

///|
pub impl Eq for SplashScreen with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SplashScreen with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SplashScreen with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SplashScreen with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SplashScreen with Eq::{equal, not_equal}

///|
pub extend SplashScreen with Hash::{hash_combine, hash}

///|
pub extend SplashScreen with Show::{output, to_string}

///|
pub impl @debug.Debug for SplashScreen with fn to_repr(self) {
  @debug.Repr::opaque_("SplashScreen", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SplashScreen with @debug.Debug::{to_repr}

///|
pub(open) trait IsSplashScreen {
  fn as_splash_screen(Self) -> SplashScreen
}

///|
pub impl IsSplashScreen for SplashScreen with fn as_splash_screen(self) {
  self
}

///|
pub extend SplashScreen with IsSplashScreen::{as_splash_screen}

///|
pub impl @JavaLang.IsObject for SplashScreen with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SplashScreen with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/window/SplashScreen#SPLASH_SCREEN_STYLE_ICON>
pub const SplashScreen_SPLASH_SCREEN_STYLE_ICON : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/window/SplashScreen#SPLASH_SCREEN_STYLE_SOLID_COLOR>
pub const SplashScreen_SPLASH_SCREEN_STYLE_SOLID_COLOR : Int32 = 0

///|
let m_splash_screen__clear_on_exit_animation_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/window/SplashScreen", b"clearOnExitAnimationListener", b"()V", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/SplashScreen#clearOnExitAnimationListener()>
pub fn SplashScreen::clear_on_exit_animation_listener(
  self : SplashScreen,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_splash_screen__clear_on_exit_animation_listener.invoke_void_0(self.0)
}

///|
pub fn SplashScreen::clear_on_exit_animation_listener_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_splash_screen__set_on_exit_animation_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/window/SplashScreen", b"setOnExitAnimationListener", b"(Landroid/window/SplashScreen$OnExitAnimationListener;)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/SplashScreen#setOnExitAnimationListener(android.window.SplashScreen.OnExitAnimationListener)>
pub fn[T : IsSplashScreen_OnExitAnimationListener] SplashScreen::set_on_exit_animation_listener(
  self : SplashScreen,
  arg0 : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_splash_screen__set_on_exit_animation_listener.invoke_void_obj(
    self.0,
    arg0.as_splash_screen_on_exit_animation_listener().as_jobject(),
  )
}

///|
pub fn SplashScreen::set_on_exit_animation_listener_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_splash_screen__set_splash_screen_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/window/SplashScreen", b"setSplashScreenTheme", b"(I)V", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/SplashScreen#setSplashScreenTheme(int)>
pub fn SplashScreen::set_splash_screen_theme(
  self : SplashScreen,
  arg0 : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_splash_screen__set_splash_screen_theme.invoke_void_i32(self.0, arg0)
}

///|
pub fn SplashScreen::set_splash_screen_theme_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] SplashScreen::cast(obj : T) -> SplashScreen? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.window.SplashScreen`.
pub fn SplashScreen::implement(
  set_on_exit_animation_listener? : (SplashScreen_OnExitAnimationListener) -> Unit raise?,
  clear_on_exit_animation_listener? : () -> Unit raise?,
  set_splash_screen_theme? : (Int32) -> Unit raise?,
) -> SplashScreen raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"android/window/SplashScreen"], (
    __sig,
    __args,
  ) => {
    if __sig ==
      "setOnExitAnimationListener(Landroid/window/SplashScreen$OnExitAnimationListener;)V" &&
      __args.length() >= 1 {
      match set_on_exit_animation_listener {
        None => None
        Some(__cb) => {
          let __a0 : SplashScreen_OnExitAnimationListener = match __args[0] {
            None => {
              @JniRuntime.abort_null()
              SplashScreen_OnExitAnimationListener::from_jobject(
                @JniRuntime.null_object(),
              )
            }
            Some(obj) => SplashScreen_OnExitAnimationListener::from_jobject(obj)
          }
          __cb(__a0)
          None
        }
      }
    } else if __sig == "clearOnExitAnimationListener()V" {
      match clear_on_exit_animation_listener {
        None => None
        Some(__cb) => {
          __cb()
          None
        }
      }
    } else if __sig == "setSplashScreenTheme(I)V" && __args.length() >= 1 {
      match set_splash_screen_theme {
        None => None
        Some(__cb) => {
          let __a0 = @JniRuntime.unbox_int(__args[0])
          __cb(__a0)
          None
        }
      }
    } else {
      None
    }
  })
  SplashScreen::from_jobject(__proxy)
}
