///|
/// A single color plane of image data.
/// Docs: <https://developer.android.com/reference/android/media/Image.Plane>
/// java: android.media.Image$Plane
pub struct Image_Plane(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Image_Plane with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Image_Plane with fn from_jobject(obj) {
  Image_Plane(obj)
}

///|
pub impl @JniRuntime.JavaObject for Image_Plane with fn static_class_name() {
  Some(b"android/media/Image$Plane")
}

///|
pub impl Eq for Image_Plane with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Image_Plane with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Image_Plane with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Image_Plane with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Image_Plane with Eq::{equal, not_equal}

///|
pub extend Image_Plane with Hash::{hash_combine, hash}

///|
pub extend Image_Plane with Show::{output, to_string}

///|
pub impl @debug.Debug for Image_Plane with fn to_repr(self) {
  @debug.Repr::opaque_("Image_Plane", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Image_Plane with @debug.Debug::{to_repr}

///|
pub(open) trait IsImage_Plane {
  fn as_image_plane(Self) -> Image_Plane
}

///|
pub impl IsImage_Plane for Image_Plane with fn as_image_plane(self) {
  self
}

///|
pub extend Image_Plane with IsImage_Plane::{as_image_plane}

///|
pub impl @JavaLang.IsObject for Image_Plane with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Image_Plane with @JavaLang.IsObject::{as_object}

///|
let m_image_plane__buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Image$Plane", b"getBuffer", b"()Ljava/nio/ByteBuffer;", false,
)

///|
/// Get a direct `java.nio.ByteBuffer ByteBuffer` containing the frame data.
/// Docs: <https://developer.android.com/reference/android/media/Image.Plane#getBuffer()>
pub fn Image_Plane::buffer(self : Image_Plane) -> @JavaNio.ByteBuffer? {
  let value = m_image_plane__buffer.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaNio.ByteBuffer::from_jobject(obj))
  }
}

///|
let m_image_plane__pixel_stride : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Image$Plane", b"getPixelStride", b"()I", false,
)

///|
/// The distance between adjacent pixel samples, in bytes.
/// Docs: <https://developer.android.com/reference/android/media/Image.Plane#getPixelStride()>
pub fn Image_Plane::pixel_stride(self : Image_Plane) -> Int32 {
  let value = m_image_plane__pixel_stride.invoke_i32_0(self.0)
  value
}

///|
let m_image_plane__row_stride : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Image$Plane", b"getRowStride", b"()I", false,
)

///|
/// The row stride for this color plane, in bytes.
/// Docs: <https://developer.android.com/reference/android/media/Image.Plane#getRowStride()>
pub fn Image_Plane::row_stride(self : Image_Plane) -> Int32 {
  let value = m_image_plane__row_stride.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Image_Plane::cast(obj : T) -> Image_Plane? {
  @JniRuntime.cast(obj.as_jobject())
}
