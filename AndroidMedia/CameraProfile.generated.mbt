///|
/// The CameraProfile class is used to retrieve the pre-defined still image capture (jpeg) quality levels (0-100) used for low, medium, and high quality settings in the Camera application.
/// Docs: <https://developer.android.com/reference/android/media/CameraProfile>
/// java: android.media.CameraProfile
pub struct CameraProfile(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CameraProfile with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CameraProfile with fn from_jobject(obj) {
  CameraProfile(obj)
}

///|
pub impl @JniRuntime.JavaObject for CameraProfile with fn static_class_name() {
  Some(b"android/media/CameraProfile")
}

///|
pub impl Eq for CameraProfile with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CameraProfile with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CameraProfile with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CameraProfile with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CameraProfile with Eq::{equal, not_equal}

///|
pub extend CameraProfile with Hash::{hash_combine, hash}

///|
pub extend CameraProfile with Show::{output, to_string}

///|
pub impl @debug.Debug for CameraProfile with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CameraProfile",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CameraProfile with @debug.Debug::{to_repr}

///|
pub(open) trait IsCameraProfile {
  fn as_camera_profile(Self) -> CameraProfile
}

///|
pub impl IsCameraProfile for CameraProfile with fn as_camera_profile(self) {
  self
}

///|
pub extend CameraProfile with IsCameraProfile::{as_camera_profile}

///|
pub impl @JavaLang.IsObject for CameraProfile with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CameraProfile with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/CameraProfile#QUALITY_HIGH>
pub const CameraProfile_QUALITY_HIGH : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/CameraProfile#QUALITY_LOW>
pub const CameraProfile_QUALITY_LOW : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/CameraProfile#QUALITY_MEDIUM>
pub const CameraProfile_QUALITY_MEDIUM : Int32 = 1

///|
let m_camera_profile__get_jpeg_encoding_quality_parameter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/CameraProfile", b"getJpegEncodingQualityParameter", b"(I)I", true,
)

///|
/// Returns a pre-defined still image capture (jpeg) quality level used for the given quality level in the Camera application for the first back-facing camera on the device.
/// Docs: <https://developer.android.com/reference/android/media/CameraProfile#getJpegEncodingQualityParameter(int)>
pub fn CameraProfile::get_jpeg_encoding_quality_parameter(
  quality : Int32,
) -> Int32 {
  let args = m_camera_profile__get_jpeg_encoding_quality_parameter.borrow_args(
    1,
  )
  args.set_i32(0, quality)
  let value = m_camera_profile__get_jpeg_encoding_quality_parameter.invoke_static_i32(
    args,
  )
  m_camera_profile__get_jpeg_encoding_quality_parameter.release_args()
  value
}

///|
let m_camera_profile__get_jpeg_encoding_quality_parameter_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/CameraProfile", b"getJpegEncodingQualityParameter", b"(II)I", true,
)

///|
/// Returns a pre-defined still image capture (jpeg) quality level used for the given quality level in the Camera application for the specified camera.
/// Docs: <https://developer.android.com/reference/android/media/CameraProfile#getJpegEncodingQualityParameter(int,%20int)>
pub fn CameraProfile::get_jpeg_encoding_quality_parameter_int(
  camera_id : Int32,
  quality : Int32,
) -> Int32 {
  let args = m_camera_profile__get_jpeg_encoding_quality_parameter_int.borrow_args(
    2,
  )
  args.set_i32(0, camera_id)
  args.set_i32(1, quality)
  let value = m_camera_profile__get_jpeg_encoding_quality_parameter_int.invoke_static_i32(
    args,
  )
  m_camera_profile__get_jpeg_encoding_quality_parameter_int.release_args()
  value
}

///|
let m_camera_profile__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/CameraProfile", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/CameraProfile#CameraProfile()>
pub fn CameraProfile::new() -> CameraProfile {
  let made = m_camera_profile__new.invoke_new_0()
  match made {
    Some(obj) => CameraProfile::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CameraProfile::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CameraProfile::cast(
  obj : T,
) -> CameraProfile? {
  @JniRuntime.cast(obj.as_jobject())
}
