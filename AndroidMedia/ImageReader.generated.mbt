///|
/// The ImageReader class allows direct application access to image data rendered into a `android.view.Surface`
/// Docs: <https://developer.android.com/reference/android/media/ImageReader>
/// java: android.media.ImageReader
pub struct ImageReader(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ImageReader with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ImageReader with fn from_jobject(obj) {
  ImageReader(obj)
}

///|
pub impl @JniRuntime.JavaObject for ImageReader with fn static_class_name() {
  Some(b"android/media/ImageReader")
}

///|
pub impl Eq for ImageReader with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ImageReader with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ImageReader with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ImageReader with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ImageReader with Eq::{equal, not_equal}

///|
pub extend ImageReader with Hash::{hash_combine, hash}

///|
pub extend ImageReader with Show::{output, to_string}

///|
pub impl @debug.Debug for ImageReader with fn to_repr(self) {
  @debug.Repr::opaque_("ImageReader", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ImageReader with @debug.Debug::{to_repr}

///|
pub(open) trait IsImageReader {
  fn as_image_reader(Self) -> ImageReader
}

///|
pub impl IsImageReader for ImageReader with fn as_image_reader(self) {
  self
}

///|
pub extend ImageReader with IsImageReader::{as_image_reader}

///|
pub impl @JavaLang.IsAutoCloseable for ImageReader with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend ImageReader with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for ImageReader with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ImageReader with @JavaLang.IsObject::{as_object}

///|
let m_image_reader__acquire_latest_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageReader", b"acquireLatestImage", b"()Landroid/media/Image;",
  false,
)

///|
/// Acquire the latest `Image` from the ImageReader's queue, dropping older `Image images`.
/// Docs: <https://developer.android.com/reference/android/media/ImageReader#acquireLatestImage()>
pub fn ImageReader::acquire_latest_image(self : ImageReader) -> Image? {
  let value = m_image_reader__acquire_latest_image.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Image::from_jobject(obj))
  }
}

///|
let m_image_reader__acquire_next_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageReader", b"acquireNextImage", b"()Landroid/media/Image;",
  false,
)

///|
/// Acquire the next Image from the ImageReader's queue.
/// Docs: <https://developer.android.com/reference/android/media/ImageReader#acquireNextImage()>
pub fn ImageReader::acquire_next_image(self : ImageReader) -> Image? {
  let value = m_image_reader__acquire_next_image.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Image::from_jobject(obj))
  }
}

///|
let m_image_reader__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageReader", b"close", b"()V", false,
)

///|
/// Free up all the resources associated with this ImageReader.
/// Docs: <https://developer.android.com/reference/android/media/ImageReader#close()>
pub fn ImageReader::close(self : ImageReader) -> Unit {
  m_image_reader__close.invoke_void_0(self.0)
}

///|
let m_image_reader__data_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageReader", b"getDataSpace", b"()I", false,
)

///|
/// The default dataspace of `Image Images`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ImageReader#getDataSpace()>
pub fn ImageReader::data_space(
  self : ImageReader,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_image_reader__data_space.invoke_i32_0(self.0)
  value
}

///|
pub fn ImageReader::data_space_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_image_reader__discard_free_buffers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageReader", b"discardFreeBuffers", b"()V", false,
)

///|
/// Discard any free buffers owned by this ImageReader.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ImageReader#discardFreeBuffers()>
pub fn ImageReader::discard_free_buffers(
  self : ImageReader,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_image_reader__discard_free_buffers.invoke_void_0(self.0)
}

///|
pub fn ImageReader::discard_free_buffers_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_image_reader__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageReader", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/ImageReader#finalize()>
pub fn ImageReader::finalize(
  self : ImageReader,
) -> Unit raise @JniRuntime.JniError {
  m_image_reader__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_image_reader__hardware_buffer_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageReader", b"getHardwareBufferFormat", b"()I", false,
)

///|
/// The default `HardwareBuffer` format of `Image Images`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ImageReader#getHardwareBufferFormat()>
pub fn ImageReader::hardware_buffer_format(
  self : ImageReader,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_image_reader__hardware_buffer_format.invoke_i32_0(self.0)
  value
}

///|
pub fn ImageReader::hardware_buffer_format_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_image_reader__height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageReader", b"getHeight", b"()I", false,
)

///|
/// The default height of `Image Images`, in pixels.
/// Docs: <https://developer.android.com/reference/android/media/ImageReader#getHeight()>
pub fn ImageReader::height(self : ImageReader) -> Int32 {
  let value = m_image_reader__height.invoke_i32_0(self.0)
  value
}

///|
let m_image_reader__image_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageReader", b"getImageFormat", b"()I", false,
)

///|
/// The default `ImageFormat image format` of `Image Images`.
/// Docs: <https://developer.android.com/reference/android/media/ImageReader#getImageFormat()>
pub fn ImageReader::image_format(self : ImageReader) -> Int32 {
  let value = m_image_reader__image_format.invoke_i32_0(self.0)
  value
}

///|
let m_image_reader__max_images : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageReader", b"getMaxImages", b"()I", false,
)

///|
/// Maximum number of images that can be acquired from the ImageReader by any time (for example, with `#acquireNextImage`).
/// Docs: <https://developer.android.com/reference/android/media/ImageReader#getMaxImages()>
pub fn ImageReader::max_images(self : ImageReader) -> Int32 {
  let value = m_image_reader__max_images.invoke_i32_0(self.0)
  value
}

///|
let m_image_reader__new_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageReader", b"newInstance", b"(IIII)Landroid/media/ImageReader;",
  true,
)

///|
/// Create a new reader for images of the desired size and format.
/// Docs: <https://developer.android.com/reference/android/media/ImageReader#newInstance(int,%20int,%20int,%20int)>
pub fn ImageReader::new_instance(
  width : Int32,
  height : Int32,
  format : Int32,
  max_images : Int32,
) -> ImageReader {
  let args = m_image_reader__new_instance.borrow_args(4)
  args.set_i32(0, width)
  args.set_i32(1, height)
  args.set_i32(2, format)
  args.set_i32(3, max_images)
  let value = m_image_reader__new_instance.invoke_static_obj(args)
  m_image_reader__new_instance.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ImageReader::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ImageReader::from_jobject(obj)
  }
}

///|
let m_image_reader__new_instance_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageReader", b"newInstance", b"(IIIIJ)Landroid/media/ImageReader;",
  true,
)

///|
/// Create a new reader for images of the desired size, format and consumer usage flag.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ImageReader#newInstance(int,%20int,%20int,%20int,%20long)>
pub fn ImageReader::new_instance_long(
  width : Int32,
  height : Int32,
  format : Int32,
  max_images : Int32,
  usage : Int64,
) -> ImageReader raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_image_reader__new_instance_long.borrow_args(5)
  args.set_i32(0, width)
  args.set_i32(1, height)
  args.set_i32(2, format)
  args.set_i32(3, max_images)
  args.set_i64(4, usage)
  let value = m_image_reader__new_instance_long.invoke_static_obj(args)
  m_image_reader__new_instance_long.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ImageReader::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ImageReader::from_jobject(obj)
  }
}

///|
pub fn ImageReader::new_instance_long_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_image_reader__set_on_image_available_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageReader", b"setOnImageAvailableListener", b"(Landroid/media/ImageReader$OnImageAvailableListener;Landroid/os/Handler;)V",
  false,
)

///|
/// Register a listener to be invoked when a new image becomes available from the ImageReader.
/// Docs: <https://developer.android.com/reference/android/media/ImageReader#setOnImageAvailableListener(android.media.ImageReader.OnImageAvailableListener,%20android.os.Handler)>
pub fn[T0 : IsImageReader_OnImageAvailableListener, T1 : @AndroidOs.IsHandler] ImageReader::set_on_image_available_listener(
  self : ImageReader,
  listener : T0,
  handler : T1,
) -> Unit {
  m_image_reader__set_on_image_available_listener.invoke_void_obj_obj(
    self.0,
    listener.as_image_reader_on_image_available_listener().as_jobject(),
    handler.as_handler().as_jobject(),
  )
}

///|
let m_image_reader__surface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageReader", b"getSurface", b"()Landroid/view/Surface;", false,
)

///|
/// Get a `Surface` that can be used to produce `Image Images` for this `ImageReader`.
/// Docs: <https://developer.android.com/reference/android/media/ImageReader#getSurface()>
pub fn ImageReader::surface(self : ImageReader) -> @AndroidView.Surface? {
  let value = m_image_reader__surface.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.Surface::from_jobject(obj))
  }
}

///|
let m_image_reader__usage : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageReader", b"getUsage", b"()J", false,
)

///|
/// The usage flag of images that can be produced by the ImageReader.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ImageReader#getUsage()>
pub fn ImageReader::usage(
  self : ImageReader,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_image_reader__usage.invoke_i64_0(self.0)
  value
}

///|
pub fn ImageReader::usage_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_image_reader__width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageReader", b"getWidth", b"()I", false,
)

///|
/// The default width of `Image Images`, in pixels.
/// Docs: <https://developer.android.com/reference/android/media/ImageReader#getWidth()>
pub fn ImageReader::width(self : ImageReader) -> Int32 {
  let value = m_image_reader__width.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ImageReader::cast(obj : T) -> ImageReader? {
  @JniRuntime.cast(obj.as_jobject())
}
