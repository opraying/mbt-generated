///|
/// Identifies the faces of people in a `android.graphics.Bitmap` graphic object.
/// Docs: <https://developer.android.com/reference/android/media/FaceDetector>
/// java: android.media.FaceDetector
pub struct FaceDetector(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FaceDetector with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FaceDetector with fn from_jobject(obj) {
  FaceDetector(obj)
}

///|
pub impl @JniRuntime.JavaObject for FaceDetector with fn static_class_name() {
  Some(b"android/media/FaceDetector")
}

///|
pub impl Eq for FaceDetector with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FaceDetector with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FaceDetector with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FaceDetector with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FaceDetector with Eq::{equal, not_equal}

///|
pub extend FaceDetector with Hash::{hash_combine, hash}

///|
pub extend FaceDetector with Show::{output, to_string}

///|
pub impl @debug.Debug for FaceDetector with fn to_repr(self) {
  @debug.Repr::opaque_("FaceDetector", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend FaceDetector with @debug.Debug::{to_repr}

///|
pub(open) trait IsFaceDetector {
  fn as_face_detector(Self) -> FaceDetector
}

///|
pub impl IsFaceDetector for FaceDetector with fn as_face_detector(self) {
  self
}

///|
pub extend FaceDetector with IsFaceDetector::{as_face_detector}

///|
pub impl @JavaLang.IsObject for FaceDetector with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FaceDetector with @JavaLang.IsObject::{as_object}

///|
let m_face_detector__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/FaceDetector", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/FaceDetector#finalize()>
pub fn FaceDetector::finalize(
  self : FaceDetector,
) -> Unit raise @JniRuntime.JniError {
  m_face_detector__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_face_detector__find_faces : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/FaceDetector", b"findFaces", b"(Landroid/graphics/Bitmap;[Landroid/media/FaceDetector$Face;)I",
  false,
)

///|
/// Finds all the faces found in a given `android.graphics.Bitmap`.
/// Docs: <https://developer.android.com/reference/android/media/FaceDetector#findFaces(android.graphics.Bitmap,%20android.media.FaceDetector.Face[])>
pub fn[T : @AndroidGraphics.IsBitmap] FaceDetector::find_faces(
  self : FaceDetector,
  bitmap : T,
  faces : @JniRuntime.JObjectArray[FaceDetector_Face],
) -> Int32 {
  let args = m_face_detector__find_faces.borrow_args(2)
  let held0 = bitmap.as_bitmap().as_jobject()
  args.set_obj(0, held0)
  let held1 = faces.as_jobject()
  args.set_obj(1, held1)
  let value = m_face_detector__find_faces.invoke_i32(self.0, args)
  m_face_detector__find_faces.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_face_detector__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/FaceDetector", b"<init>", b"(III)V", false,
)

///|
/// Creates a FaceDetector, configured with the size of the images to be analysed and the maximum number of faces that can be detected.
/// Docs: <https://developer.android.com/reference/android/media/FaceDetector#FaceDetector(int,%20int,%20int)>
pub fn FaceDetector::new(
  width : Int32,
  height : Int32,
  max_faces : Int32,
) -> FaceDetector {
  let args = m_face_detector__new.borrow_args(3)
  args.set_i32(0, width)
  args.set_i32(1, height)
  args.set_i32(2, max_faces)
  let made = m_face_detector__new.invoke_new(args)
  m_face_detector__new.release_args()
  match made {
    Some(obj) => FaceDetector::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FaceDetector::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] FaceDetector::cast(obj : T) -> FaceDetector? {
  @JniRuntime.cast(obj.as_jobject())
}
