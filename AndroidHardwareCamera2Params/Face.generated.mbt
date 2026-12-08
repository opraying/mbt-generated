///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/Face>
/// java: android.hardware.camera2.params.Face
pub struct Face(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Face with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Face with fn from_jobject(obj) {
  Face(obj)
}

///|
pub impl @JniRuntime.JavaObject for Face with fn static_class_name() {
  Some(b"android/hardware/camera2/params/Face")
}

///|
pub impl Eq for Face with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Face with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Face with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Face with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Face with Eq::{equal, not_equal}

///|
pub extend Face with Hash::{hash_combine, hash}

///|
pub extend Face with Show::{output, to_string}

///|
pub impl @debug.Debug for Face with fn to_repr(self) {
  @debug.Repr::opaque_("Face", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Face with @debug.Debug::{to_repr}

///|
pub(open) trait IsFace {
  fn as_face(Self) -> Face
}

///|
pub impl IsFace for Face with fn as_face(self) {
  self
}

///|
pub extend Face with IsFace::{as_face}

///|
pub impl @JavaLang.IsObject for Face with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Face with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/Face#ID_UNSUPPORTED>
pub const Face_ID_UNSUPPORTED : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/Face#SCORE_MAX>
pub const Face_SCORE_MAX : Int32 = 100

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/Face#SCORE_MIN>
pub const Face_SCORE_MIN : Int32 = 1

///|
let m_face__bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/Face", b"getBounds", b"()Landroid/graphics/Rect;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/Face#getBounds()>
pub fn Face::bounds(self : Face) -> @AndroidGraphics.Rect? {
  let value = m_face__bounds.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Rect::from_jobject(obj))
  }
}

///|
let m_face__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/Face", b"getId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/Face#getId()>
pub fn Face::id(self : Face) -> Int32 {
  let value = m_face__id.invoke_i32_0(self.0)
  value
}

///|
let m_face__left_eye_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/Face", b"getLeftEyePosition", b"()Landroid/graphics/Point;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/Face#getLeftEyePosition()>
pub fn Face::left_eye_position(self : Face) -> @AndroidGraphics.Point? {
  let value = m_face__left_eye_position.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Point::from_jobject(obj))
  }
}

///|
let m_face__mouth_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/Face", b"getMouthPosition", b"()Landroid/graphics/Point;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/Face#getMouthPosition()>
pub fn Face::mouth_position(self : Face) -> @AndroidGraphics.Point? {
  let value = m_face__mouth_position.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Point::from_jobject(obj))
  }
}

///|
let m_face__right_eye_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/Face", b"getRightEyePosition", b"()Landroid/graphics/Point;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/Face#getRightEyePosition()>
pub fn Face::right_eye_position(self : Face) -> @AndroidGraphics.Point? {
  let value = m_face__right_eye_position.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Point::from_jobject(obj))
  }
}

///|
let m_face__score : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/Face", b"getScore", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/Face#getScore()>
pub fn Face::score(self : Face) -> Int32 {
  let value = m_face__score.invoke_i32_0(self.0)
  value
}

///|
let m_face__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/Face", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/Face#toString()>
pub fn Face::to_string_(self : Face) -> String? {
  let value = m_face__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Face::cast(obj : T) -> Face? {
  @JniRuntime.cast(obj.as_jobject())
}
