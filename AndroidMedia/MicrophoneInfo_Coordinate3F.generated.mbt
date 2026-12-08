///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneInfo.Coordinate3F>
/// java: android.media.MicrophoneInfo$Coordinate3F
pub struct MicrophoneInfo_Coordinate3F(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MicrophoneInfo_Coordinate3F with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MicrophoneInfo_Coordinate3F with fn from_jobject(
  obj,
) {
  MicrophoneInfo_Coordinate3F(obj)
}

///|
pub impl @JniRuntime.JavaObject for MicrophoneInfo_Coordinate3F with fn static_class_name() {
  Some(b"android/media/MicrophoneInfo$Coordinate3F")
}

///|
pub impl Eq for MicrophoneInfo_Coordinate3F with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MicrophoneInfo_Coordinate3F with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MicrophoneInfo_Coordinate3F with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MicrophoneInfo_Coordinate3F with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MicrophoneInfo_Coordinate3F with Eq::{equal, not_equal}

///|
pub extend MicrophoneInfo_Coordinate3F with Hash::{hash_combine, hash}

///|
pub extend MicrophoneInfo_Coordinate3F with Show::{output, to_string}

///|
pub impl @debug.Debug for MicrophoneInfo_Coordinate3F with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MicrophoneInfo_Coordinate3F",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MicrophoneInfo_Coordinate3F with @debug.Debug::{to_repr}

///|
pub(open) trait IsMicrophoneInfo_Coordinate3F {
  fn as_microphone_info_coordinate3f(Self) -> MicrophoneInfo_Coordinate3F
}

///|
pub impl IsMicrophoneInfo_Coordinate3F for MicrophoneInfo_Coordinate3F with fn as_microphone_info_coordinate3f(
  self,
) {
  self
}

///|
pub extend MicrophoneInfo_Coordinate3F with IsMicrophoneInfo_Coordinate3F::{
  as_microphone_info_coordinate3f,
}

///|
pub impl @JavaLang.IsObject for MicrophoneInfo_Coordinate3F with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MicrophoneInfo_Coordinate3F with @JavaLang.IsObject::{as_object}

///|
let f_microphone_info_coordinate3f__x : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MicrophoneInfo$Coordinate3F", b"x", b"F", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneInfo.Coordinate3F#x>
pub fn MicrophoneInfo_Coordinate3F::get_x(
  self : MicrophoneInfo_Coordinate3F,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  f_microphone_info_coordinate3f__x.get_f32(self.0)
}

///|
pub fn MicrophoneInfo_Coordinate3F::x_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_microphone_info_coordinate3f__y : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MicrophoneInfo$Coordinate3F", b"y", b"F", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneInfo.Coordinate3F#y>
pub fn MicrophoneInfo_Coordinate3F::get_y(
  self : MicrophoneInfo_Coordinate3F,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  f_microphone_info_coordinate3f__y.get_f32(self.0)
}

///|
pub fn MicrophoneInfo_Coordinate3F::y_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_microphone_info_coordinate3f__z : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MicrophoneInfo$Coordinate3F", b"z", b"F", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneInfo.Coordinate3F#z>
pub fn MicrophoneInfo_Coordinate3F::get_z(
  self : MicrophoneInfo_Coordinate3F,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  f_microphone_info_coordinate3f__z.get_f32(self.0)
}

///|
pub fn MicrophoneInfo_Coordinate3F::z_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_microphone_info_coordinate3f__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MicrophoneInfo$Coordinate3F", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MicrophoneInfo.Coordinate3F#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MicrophoneInfo_Coordinate3F::equals(
  self : MicrophoneInfo_Coordinate3F,
  obj : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_microphone_info_coordinate3f__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
pub fn MicrophoneInfo_Coordinate3F::equals_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] MicrophoneInfo_Coordinate3F::cast(
  obj : T,
) -> MicrophoneInfo_Coordinate3F? {
  @JniRuntime.cast(obj.as_jobject())
}
