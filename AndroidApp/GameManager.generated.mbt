///|
/// The GameManager allows system apps to modify and query the game mode of apps.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/GameManager>
/// java: android.app.GameManager
pub struct GameManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GameManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GameManager with fn from_jobject(obj) {
  GameManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for GameManager with fn static_class_name() {
  Some(b"android/app/GameManager")
}

///|
pub impl Eq for GameManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GameManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GameManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GameManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GameManager with Eq::{equal, not_equal}

///|
pub extend GameManager with Hash::{hash_combine, hash}

///|
pub extend GameManager with Show::{output, to_string}

///|
pub impl @debug.Debug for GameManager with fn to_repr(self) {
  @debug.Repr::opaque_("GameManager", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend GameManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsGameManager {
  fn as_game_manager(Self) -> GameManager
}

///|
pub impl IsGameManager for GameManager with fn as_game_manager(self) {
  self
}

///|
pub extend GameManager with IsGameManager::{as_game_manager}

///|
pub impl @JavaLang.IsObject for GameManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GameManager with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/app/GameManager#GAME_MODE_BATTERY>
pub const GameManager_GAME_MODE_BATTERY : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/app/GameManager#GAME_MODE_CUSTOM>
pub const GameManager_GAME_MODE_CUSTOM : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/app/GameManager#GAME_MODE_PERFORMANCE>
pub const GameManager_GAME_MODE_PERFORMANCE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/GameManager#GAME_MODE_STANDARD>
pub const GameManager_GAME_MODE_STANDARD : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/GameManager#GAME_MODE_UNSUPPORTED>
pub const GameManager_GAME_MODE_UNSUPPORTED : Int32 = 0

///|
let m_game_manager__game_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/GameManager", b"getGameMode", b"()I", false,
)

///|
/// Return the user selected game mode for this application.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/GameManager#getGameMode()>
pub fn GameManager::game_mode(
  self : GameManager,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_game_manager__game_mode.invoke_i32_0(self.0)
  value
}

///|
pub fn GameManager::game_mode_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_game_manager__set_game_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/GameManager", b"setGameState", b"(Landroid/app/GameState;)V", false,
)

///|
/// Called by games to communicate the current state to the platform.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/GameManager#setGameState(android.app.GameState)>
pub fn[T : IsGameState] GameManager::set_game_state(
  self : GameManager,
  game_state : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_game_manager__set_game_state.invoke_void_obj(
    self.0,
    game_state.as_game_state().as_jobject(),
  )
}

///|
pub fn GameManager::set_game_state_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] GameManager::cast(obj : T) -> GameManager? {
  @JniRuntime.cast(obj.as_jobject())
}
