///|
/// Constants to be used to play sound effects via `View#playSoundEffect(int)`
/// Docs: <https://developer.android.com/reference/android/view/SoundEffectConstants>
/// java: android.view.SoundEffectConstants
pub struct SoundEffectConstants(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SoundEffectConstants with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SoundEffectConstants with fn from_jobject(
  obj,
) {
  SoundEffectConstants(obj)
}

///|
pub impl @JniRuntime.JavaObject for SoundEffectConstants with fn static_class_name() {
  Some(b"android/view/SoundEffectConstants")
}

///|
pub impl Eq for SoundEffectConstants with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SoundEffectConstants with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SoundEffectConstants with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SoundEffectConstants with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SoundEffectConstants with Eq::{equal, not_equal}

///|
pub extend SoundEffectConstants with Hash::{hash_combine, hash}

///|
pub extend SoundEffectConstants with Show::{output, to_string}

///|
pub impl @debug.Debug for SoundEffectConstants with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SoundEffectConstants",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SoundEffectConstants with @debug.Debug::{to_repr}

///|
pub(open) trait IsSoundEffectConstants {
  fn as_sound_effect_constants(Self) -> SoundEffectConstants
}

///|
pub impl IsSoundEffectConstants for SoundEffectConstants with fn as_sound_effect_constants(
  self,
) {
  self
}

///|
pub extend SoundEffectConstants with IsSoundEffectConstants::{
  as_sound_effect_constants,
}

///|
pub impl @JavaLang.IsObject for SoundEffectConstants with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SoundEffectConstants with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/SoundEffectConstants#CLICK>
pub const SoundEffectConstants_CLICK : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/SoundEffectConstants#NAVIGATION_DOWN>
pub const SoundEffectConstants_NAVIGATION_DOWN : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/SoundEffectConstants#NAVIGATION_LEFT>
pub const SoundEffectConstants_NAVIGATION_LEFT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/SoundEffectConstants#NAVIGATION_REPEAT_DOWN>
pub const SoundEffectConstants_NAVIGATION_REPEAT_DOWN : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/view/SoundEffectConstants#NAVIGATION_REPEAT_LEFT>
pub const SoundEffectConstants_NAVIGATION_REPEAT_LEFT : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/view/SoundEffectConstants#NAVIGATION_REPEAT_RIGHT>
pub const SoundEffectConstants_NAVIGATION_REPEAT_RIGHT : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/view/SoundEffectConstants#NAVIGATION_REPEAT_UP>
pub const SoundEffectConstants_NAVIGATION_REPEAT_UP : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/view/SoundEffectConstants#NAVIGATION_RIGHT>
pub const SoundEffectConstants_NAVIGATION_RIGHT : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/view/SoundEffectConstants#NAVIGATION_UP>
pub const SoundEffectConstants_NAVIGATION_UP : Int32 = 2

///|
let m_sound_effect_constants__get_constant_for_focus_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SoundEffectConstants", b"getConstantForFocusDirection", b"(IZ)I",
  true,
)

///|
/// Get the sonification constant for the focus directions
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SoundEffectConstants#getConstantForFocusDirection(int,%20boolean)>
pub fn SoundEffectConstants::get_constant_for_focus_direction(
  direction : Int32,
  repeating : Bool,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_sound_effect_constants__get_constant_for_focus_direction.borrow_args(
    2,
  )
  args.set_i32(0, direction)
  args.set_bool(1, repeating)
  let value = m_sound_effect_constants__get_constant_for_focus_direction.invoke_static_i32(
    args,
  )
  m_sound_effect_constants__get_constant_for_focus_direction.release_args()
  value
}

///|
pub fn SoundEffectConstants::get_constant_for_focus_direction_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_sound_effect_constants__get_contant_for_focus_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SoundEffectConstants", b"getContantForFocusDirection", b"(I)I",
  true,
)

///|
/// Get the sonification constant for the focus directions.
/// Docs: <https://developer.android.com/reference/android/view/SoundEffectConstants#getContantForFocusDirection(int)>
pub fn SoundEffectConstants::get_contant_for_focus_direction(
  direction : Int32,
) -> Int32 {
  let args = m_sound_effect_constants__get_contant_for_focus_direction.borrow_args(
    1,
  )
  args.set_i32(0, direction)
  let value = m_sound_effect_constants__get_contant_for_focus_direction.invoke_static_i32(
    args,
  )
  m_sound_effect_constants__get_contant_for_focus_direction.release_args()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] SoundEffectConstants::cast(
  obj : T,
) -> SoundEffectConstants? {
  @JniRuntime.cast(obj.as_jobject())
}
