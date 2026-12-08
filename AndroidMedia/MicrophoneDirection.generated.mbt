///|
/// Interface defining mechanism for controlling the directionality and field width of audio capture.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneDirection>
/// java: android.media.MicrophoneDirection
pub struct MicrophoneDirection(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MicrophoneDirection with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MicrophoneDirection with fn from_jobject(
  obj,
) {
  MicrophoneDirection(obj)
}

///|
pub impl @JniRuntime.JavaObject for MicrophoneDirection with fn static_class_name() {
  Some(b"android/media/MicrophoneDirection")
}

///|
pub impl Eq for MicrophoneDirection with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MicrophoneDirection with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MicrophoneDirection with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MicrophoneDirection with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MicrophoneDirection with Eq::{equal, not_equal}

///|
pub extend MicrophoneDirection with Hash::{hash_combine, hash}

///|
pub extend MicrophoneDirection with Show::{output, to_string}

///|
pub impl @debug.Debug for MicrophoneDirection with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MicrophoneDirection",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MicrophoneDirection with @debug.Debug::{to_repr}

///|
pub(open) trait IsMicrophoneDirection {
  fn as_microphone_direction(Self) -> MicrophoneDirection
}

///|
pub impl IsMicrophoneDirection for MicrophoneDirection with fn as_microphone_direction(
  self,
) {
  self
}

///|
pub extend MicrophoneDirection with IsMicrophoneDirection::{
  as_microphone_direction,
}

///|
pub impl @JavaLang.IsObject for MicrophoneDirection with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MicrophoneDirection with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneDirection#MIC_DIRECTION_AWAY_FROM_USER>
pub const MicrophoneDirection_MIC_DIRECTION_AWAY_FROM_USER : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneDirection#MIC_DIRECTION_EXTERNAL>
pub const MicrophoneDirection_MIC_DIRECTION_EXTERNAL : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneDirection#MIC_DIRECTION_TOWARDS_USER>
pub const MicrophoneDirection_MIC_DIRECTION_TOWARDS_USER : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneDirection#MIC_DIRECTION_UNSPECIFIED>
pub const MicrophoneDirection_MIC_DIRECTION_UNSPECIFIED : Int32 = 0

///|
let m_microphone_direction__set_preferred_microphone_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MicrophoneDirection", b"setPreferredMicrophoneDirection", b"(I)Z",
  false,
)

///|
/// Specifies the logical microphone (for processing).
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneDirection#setPreferredMicrophoneDirection(int)>
pub fn MicrophoneDirection::set_preferred_microphone_direction(
  self : MicrophoneDirection,
  direction : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_microphone_direction__set_preferred_microphone_direction.invoke_bool_i32(
    self.0,
    direction,
  )
  value
}

///|
pub fn MicrophoneDirection::set_preferred_microphone_direction_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_microphone_direction__set_preferred_microphone_field_dimension : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MicrophoneDirection", b"setPreferredMicrophoneFieldDimension",
  b"(F)Z", false,
)

///|
/// Specifies the zoom factor (i.e.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneDirection#setPreferredMicrophoneFieldDimension(float)>
pub fn MicrophoneDirection::set_preferred_microphone_field_dimension(
  self : MicrophoneDirection,
  zoom : Float,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_microphone_direction__set_preferred_microphone_field_dimension.borrow_args(
    1,
  )
  args.set_f32(0, zoom)
  let value = m_microphone_direction__set_preferred_microphone_field_dimension.invoke_bool(
    self.0,
    args,
  )
  m_microphone_direction__set_preferred_microphone_field_dimension.release_args()
  value
}

///|
pub fn MicrophoneDirection::set_preferred_microphone_field_dimension_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] MicrophoneDirection::cast(
  obj : T,
) -> MicrophoneDirection? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.MicrophoneDirection`.
pub fn MicrophoneDirection::implement(
  set_preferred_microphone_direction? : (Int32) -> Bool raise?,
  set_preferred_microphone_field_dimension? : (Float) -> Bool raise?,
) -> MicrophoneDirection raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/MicrophoneDirection"],
    (__sig, __args) => {
      if __sig == "setPreferredMicrophoneDirection(I)Z" && __args.length() >= 1 {
        match set_preferred_microphone_direction {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            Some(@JniRuntime.box_bool(__cb(__a0)))
          }
        }
      } else if __sig == "setPreferredMicrophoneFieldDimension(F)Z" &&
        __args.length() >= 1 {
        match set_preferred_microphone_field_dimension {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_float(__args[0])
            Some(@JniRuntime.box_bool(__cb(__a0)))
          }
        }
      } else {
        None
      }
    },
  )
  MicrophoneDirection::from_jobject(__proxy)
}
