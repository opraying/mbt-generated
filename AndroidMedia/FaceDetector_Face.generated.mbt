///|
/// A Face contains all the information identifying the location of a face in a bitmap.
/// Docs: <https://developer.android.com/reference/android/media/FaceDetector.Face>
/// java: android.media.FaceDetector$Face
pub struct FaceDetector_Face(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FaceDetector_Face with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FaceDetector_Face with fn from_jobject(obj) {
  FaceDetector_Face(obj)
}

///|
pub impl @JniRuntime.JavaObject for FaceDetector_Face with fn static_class_name() {
  Some(b"android/media/FaceDetector$Face")
}

///|
pub impl Eq for FaceDetector_Face with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FaceDetector_Face with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FaceDetector_Face with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FaceDetector_Face with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FaceDetector_Face with Eq::{equal, not_equal}

///|
pub extend FaceDetector_Face with Hash::{hash_combine, hash}

///|
pub extend FaceDetector_Face with Show::{output, to_string}

///|
pub impl @debug.Debug for FaceDetector_Face with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FaceDetector_Face",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FaceDetector_Face with @debug.Debug::{to_repr}

///|
pub(open) trait IsFaceDetector_Face {
  fn as_face_detector_face(Self) -> FaceDetector_Face
}

///|
pub impl IsFaceDetector_Face for FaceDetector_Face with fn as_face_detector_face(
  self,
) {
  self
}

///|
pub extend FaceDetector_Face with IsFaceDetector_Face::{as_face_detector_face}

///|
pub impl @JavaLang.IsObject for FaceDetector_Face with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FaceDetector_Face with @JavaLang.IsObject::{as_object}

///|
let f_face_detector_face__confidence_threshold : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/FaceDetector$Face", b"CONFIDENCE_THRESHOLD", b"F", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/FaceDetector.Face#CONFIDENCE_THRESHOLD>
pub fn FaceDetector_Face::get_confidence_threshold() -> Float {
  f_face_detector_face__confidence_threshold.get_static_f32()
}

///|
/// Docs: <https://developer.android.com/reference/android/media/FaceDetector.Face#EULER_X>
pub const FaceDetector_Face_EULER_X : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/FaceDetector.Face#EULER_Y>
pub const FaceDetector_Face_EULER_Y : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/FaceDetector.Face#EULER_Z>
pub const FaceDetector_Face_EULER_Z : Int32 = 2

///|
let m_face_detector_face__confidence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/FaceDetector$Face", b"confidence", b"()F", false,
)

///|
/// Returns a confidence factor between 0 and 1.
/// Docs: <https://developer.android.com/reference/android/media/FaceDetector.Face#confidence()>
pub fn FaceDetector_Face::confidence(self : FaceDetector_Face) -> Float {
  let value = m_face_detector_face__confidence.invoke_f32_0(self.0)
  value
}

///|
let m_face_detector_face__eyes_distance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/FaceDetector$Face", b"eyesDistance", b"()F", false,
)

///|
/// Returns the distance between the eyes.
/// Docs: <https://developer.android.com/reference/android/media/FaceDetector.Face#eyesDistance()>
pub fn FaceDetector_Face::eyes_distance(self : FaceDetector_Face) -> Float {
  let value = m_face_detector_face__eyes_distance.invoke_f32_0(self.0)
  value
}

///|
let m_face_detector_face__get_mid_point : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/FaceDetector$Face", b"getMidPoint", b"(Landroid/graphics/PointF;)V",
  false,
)

///|
/// Sets the position of the mid-point between the eyes.
/// Docs: <https://developer.android.com/reference/android/media/FaceDetector.Face#getMidPoint(android.graphics.PointF)>
pub fn[T : @AndroidGraphics.IsPointF] FaceDetector_Face::get_mid_point(
  self : FaceDetector_Face,
  point : T,
) -> Unit {
  m_face_detector_face__get_mid_point.invoke_void_obj(
    self.0,
    point.as_point_f().as_jobject(),
  )
}

///|
let m_face_detector_face__pose : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/FaceDetector$Face", b"pose", b"(I)F", false,
)

///|
/// Returns the face's pose.
/// Docs: <https://developer.android.com/reference/android/media/FaceDetector.Face#pose(int)>
pub fn FaceDetector_Face::pose(
  self : FaceDetector_Face,
  euler : Int32,
) -> Float {
  let value = m_face_detector_face__pose.invoke_f32_i32(self.0, euler)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] FaceDetector_Face::cast(
  obj : T,
) -> FaceDetector_Face? {
  @JniRuntime.cast(obj.as_jobject())
}
