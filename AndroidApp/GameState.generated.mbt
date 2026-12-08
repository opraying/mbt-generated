///|
/// State of the game passed to the GameManager.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/GameState>
/// java: android.app.GameState
pub struct GameState(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GameState with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GameState with fn from_jobject(obj) {
  GameState(obj)
}

///|
pub impl @JniRuntime.JavaObject for GameState with fn static_class_name() {
  Some(b"android/app/GameState")
}

///|
pub impl Eq for GameState with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GameState with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GameState with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GameState with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GameState with Eq::{equal, not_equal}

///|
pub extend GameState with Hash::{hash_combine, hash}

///|
pub extend GameState with Show::{output, to_string}

///|
pub impl @debug.Debug for GameState with fn to_repr(self) {
  @debug.Repr::opaque_("GameState", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend GameState with @debug.Debug::{to_repr}

///|
pub(open) trait IsGameState {
  fn as_game_state(Self) -> GameState
}

///|
pub impl IsGameState for GameState with fn as_game_state(self) {
  self
}

///|
pub extend GameState with IsGameState::{as_game_state}

///|
pub impl @AndroidOs.IsParcelable for GameState with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend GameState with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for GameState with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GameState with @JavaLang.IsObject::{as_object}

///|
let f_game_state__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/GameState", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/app/GameState;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/GameState#CREATOR>
pub fn GameState::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match f_game_state__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn GameState::creator_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/GameState#MODE_CONTENT>
pub const GameState_MODE_CONTENT : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/app/GameState#MODE_GAMEPLAY_INTERRUPTIBLE>
pub const GameState_MODE_GAMEPLAY_INTERRUPTIBLE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/GameState#MODE_GAMEPLAY_UNINTERRUPTIBLE>
pub const GameState_MODE_GAMEPLAY_UNINTERRUPTIBLE : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/app/GameState#MODE_NONE>
pub const GameState_MODE_NONE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/GameState#MODE_UNKNOWN>
pub const GameState_MODE_UNKNOWN : Int32 = 0

///|
let m_game_state__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/GameState", b"describeContents", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/GameState#describeContents()>
pub fn GameState::describe_contents(
  self : GameState,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_game_state__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn GameState::describe_contents_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_game_state__is_loading : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/GameState", b"isLoading", b"()Z", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/GameState#isLoading()>
pub fn GameState::is_loading(
  self : GameState,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_game_state__is_loading.invoke_bool_0(self.0)
  value
}

///|
pub fn GameState::is_loading_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_game_state__label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/GameState", b"getLabel", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/GameState#getLabel()>
pub fn GameState::label(self : GameState) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_game_state__label.invoke_i32_0(self.0)
  value
}

///|
pub fn GameState::label_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_game_state__mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/GameState", b"getMode", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/GameState#getMode()>
pub fn GameState::mode(self : GameState) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_game_state__mode.invoke_i32_0(self.0)
  value
}

///|
pub fn GameState::mode_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_game_state__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/GameState", b"<init>", b"(ZI)V", false,
)

///|
/// Create a GameState with the specified loading status.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/GameState#GameState(boolean,%20int)>
pub fn GameState::new(
  is_loading : Bool,
  mode : Int32,
) -> GameState raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_game_state__new.borrow_args(2)
  args.set_bool(0, is_loading)
  args.set_i32(1, mode)
  let made = m_game_state__new.invoke_new(args)
  m_game_state__new.release_args()
  match made {
    Some(obj) => GameState::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GameState::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn GameState::new_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_game_state__new_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/GameState", b"<init>", b"(ZIII)V", false,
)

///|
/// Create a GameState with the given state variables.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/GameState#GameState(boolean,%20int,%20int,%20int)>
pub fn GameState::new_int_int(
  is_loading : Bool,
  mode : Int32,
  label : Int32,
  quality : Int32,
) -> GameState raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_game_state__new_int_int.borrow_args(4)
  args.set_bool(0, is_loading)
  args.set_i32(1, mode)
  args.set_i32(2, label)
  args.set_i32(3, quality)
  let made = m_game_state__new_int_int.invoke_new(args)
  m_game_state__new_int_int.release_args()
  match made {
    Some(obj) => GameState::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GameState::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn GameState::new_int_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_game_state__quality : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/GameState", b"getQuality", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/GameState#getQuality()>
pub fn GameState::quality(self : GameState) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_game_state__quality.invoke_i32_0(self.0)
  value
}

///|
pub fn GameState::quality_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_game_state__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/GameState", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/GameState#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] GameState::write_to_parcel(
  self : GameState,
  parcel : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_game_state__write_to_parcel.invoke_void_obj_i32(
    self.0,
    parcel.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn GameState::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] GameState::cast(obj : T) -> GameState? {
  @JniRuntime.cast(obj.as_jobject())
}
