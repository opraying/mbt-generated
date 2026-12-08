///|
/// A single complete image buffer to use with a media source such as a `MediaCodec` or a `android.hardware.camera2.CameraDevice CameraDevice`.
/// Docs: <https://developer.android.com/reference/android/media/Image>
/// java: android.media.Image
pub struct Image(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Image with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Image with fn from_jobject(obj) {
  Image(obj)
}

///|
pub impl @JniRuntime.JavaObject for Image with fn static_class_name() {
  Some(b"android/media/Image")
}

///|
pub impl Eq for Image with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Image with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Image with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Image with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Image with Eq::{equal, not_equal}

///|
pub extend Image with Hash::{hash_combine, hash}

///|
pub extend Image with Show::{output, to_string}

///|
pub impl @debug.Debug for Image with fn to_repr(self) {
  @debug.Repr::opaque_("Image", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Image with @debug.Debug::{to_repr}

///|
pub(open) trait IsImage {
  fn as_image(Self) -> Image
}

///|
pub impl IsImage for Image with fn as_image(self) {
  self
}

///|
pub extend Image with IsImage::{as_image}

///|
pub impl @JavaLang.IsAutoCloseable for Image with fn as_auto_closeable(self) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend Image with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for Image with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Image with @JavaLang.IsObject::{as_object}

///|
let m_image__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Image", b"close", b"()V", false,
)

///|
/// Free up this frame for reuse.
/// Docs: <https://developer.android.com/reference/android/media/Image#close()>
pub fn Image::close(self : Image) -> Unit {
  m_image__close.invoke_void_0(self.0)
}

///|
let m_image__crop_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Image", b"getCropRect", b"()Landroid/graphics/Rect;", false,
)

///|
/// Get the crop rectangle associated with this frame.
/// Docs: <https://developer.android.com/reference/android/media/Image#getCropRect()>
pub fn Image::crop_rect(self : Image) -> @AndroidGraphics.Rect? {
  let value = m_image__crop_rect.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Rect::from_jobject(obj))
  }
}

///|
let m_image__data_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Image", b"getDataSpace", b"()I", false,
)

///|
/// Get the dataspace associated with this frame.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Image#getDataSpace()>
pub fn Image::data_space(self : Image) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_image__data_space.invoke_i32_0(self.0)
  value
}

///|
pub fn Image::data_space_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_image__fence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Image", b"getFence", b"()Landroid/hardware/SyncFence;", false,
)

///|
/// Get the SyncFence object associated with this frame.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Image#getFence()>
pub fn Image::fence(
  self : Image,
) -> @AndroidHardware.SyncFence raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_image__fence.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidHardware.SyncFence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidHardware.SyncFence::from_jobject(obj)
  }
}

///|
pub fn Image::fence_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_image__format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Image", b"getFormat", b"()I", false,
)

///|
/// Get the format for this image.
/// Docs: <https://developer.android.com/reference/android/media/Image#getFormat()>
pub fn Image::format(self : Image) -> Int32 {
  let value = m_image__format.invoke_i32_0(self.0)
  value
}

///|
let m_image__hardware_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Image", b"getHardwareBuffer", b"()Landroid/hardware/HardwareBuffer;",
  false,
)

///|
/// Get the `android.hardware.HardwareBuffer HardwareBuffer` handle of the input image intended for GPU and/or hardware access.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Image#getHardwareBuffer()>
pub fn Image::hardware_buffer(
  self : Image,
) -> @AndroidHardware.HardwareBuffer? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_image__hardware_buffer.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidHardware.HardwareBuffer::from_jobject(obj))
  }
}

///|
pub fn Image::hardware_buffer_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_image__height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Image", b"getHeight", b"()I", false,
)

///|
/// The height of the image in pixels.
/// Docs: <https://developer.android.com/reference/android/media/Image#getHeight()>
pub fn Image::height(self : Image) -> Int32 {
  let value = m_image__height.invoke_i32_0(self.0)
  value
}

///|
let m_image__planes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Image", b"getPlanes", b"()[Landroid/media/Image$Plane;", false,
)

///|
/// Get the array of pixel planes for this Image.
/// Docs: <https://developer.android.com/reference/android/media/Image#getPlanes()>
pub fn Image::planes(self : Image) -> @JniRuntime.JObjectArray[Image_Plane]? {
  let value = m_image__planes.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_image__set_crop_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Image", b"setCropRect", b"(Landroid/graphics/Rect;)V", false,
)

///|
/// Set the crop rectangle associated with this frame.
/// Docs: <https://developer.android.com/reference/android/media/Image#setCropRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] Image::set_crop_rect(
  self : Image,
  crop_rect : T,
) -> Unit {
  m_image__set_crop_rect.invoke_void_obj(
    self.0,
    crop_rect.as_rect().as_jobject(),
  )
}

///|
let m_image__set_data_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Image", b"setDataSpace", b"(I)V", false,
)

///|
/// Set the dataspace associated with this frame.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Image#setDataSpace(int)>
pub fn Image::set_data_space(
  self : Image,
  data_space : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_image__set_data_space.invoke_void_i32(self.0, data_space)
}

///|
pub fn Image::set_data_space_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_image__set_fence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Image", b"setFence", b"(Landroid/hardware/SyncFence;)V", false,
)

///|
/// Set the fence file descriptor with this frame.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Image#setFence(android.hardware.SyncFence)>
pub fn[T : @AndroidHardware.IsSyncFence] Image::set_fence(
  self : Image,
  fence : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_image__set_fence.invoke_void_obj(self.0, fence.as_sync_fence().as_jobject())
  @JniRuntime.check_jni()
}

///|
pub fn Image::set_fence_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_image__set_timestamp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Image", b"setTimestamp", b"(J)V", false,
)

///|
/// Set the timestamp associated with this frame.
/// Docs: <https://developer.android.com/reference/android/media/Image#setTimestamp(long)>
pub fn Image::set_timestamp(self : Image, timestamp : Int64) -> Unit {
  m_image__set_timestamp.invoke_void_i64(self.0, timestamp)
}

///|
let m_image__timestamp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Image", b"getTimestamp", b"()J", false,
)

///|
/// Get the timestamp associated with this frame.
/// Docs: <https://developer.android.com/reference/android/media/Image#getTimestamp()>
pub fn Image::timestamp(self : Image) -> Int64 {
  let value = m_image__timestamp.invoke_i64_0(self.0)
  value
}

///|
let m_image__width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Image", b"getWidth", b"()I", false,
)

///|
/// The width of the image in pixels.
/// Docs: <https://developer.android.com/reference/android/media/Image#getWidth()>
pub fn Image::width(self : Image) -> Int32 {
  let value = m_image__width.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Image::cast(obj : T) -> Image? {
  @JniRuntime.cast(obj.as_jobject())
}
