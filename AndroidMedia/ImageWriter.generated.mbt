///|
/// The ImageWriter class allows an application to produce Image data into a `android.view.Surface`, and have it be consumed by another component like `android.hardware.camera2.CameraDevice CameraDevice`.
/// Docs: <https://developer.android.com/reference/android/media/ImageWriter>
/// java: android.media.ImageWriter
pub struct ImageWriter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ImageWriter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ImageWriter with fn from_jobject(obj) {
  ImageWriter(obj)
}

///|
pub impl @JniRuntime.JavaObject for ImageWriter with fn static_class_name() {
  Some(b"android/media/ImageWriter")
}

///|
pub impl Eq for ImageWriter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ImageWriter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ImageWriter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ImageWriter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ImageWriter with Eq::{equal, not_equal}

///|
pub extend ImageWriter with Hash::{hash_combine, hash}

///|
pub extend ImageWriter with Show::{output, to_string}

///|
pub impl @debug.Debug for ImageWriter with fn to_repr(self) {
  @debug.Repr::opaque_("ImageWriter", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ImageWriter with @debug.Debug::{to_repr}

///|
pub(open) trait IsImageWriter {
  fn as_image_writer(Self) -> ImageWriter
}

///|
pub impl IsImageWriter for ImageWriter with fn as_image_writer(self) {
  self
}

///|
pub extend ImageWriter with IsImageWriter::{as_image_writer}

///|
pub impl @JavaLang.IsAutoCloseable for ImageWriter with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend ImageWriter with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for ImageWriter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ImageWriter with @JavaLang.IsObject::{as_object}

///|
let m_image_writer__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageWriter", b"close", b"()V", false,
)

///|
/// Free up all the resources associated with this ImageWriter.
/// Docs: <https://developer.android.com/reference/android/media/ImageWriter#close()>
pub fn ImageWriter::close(self : ImageWriter) -> Unit {
  m_image_writer__close.invoke_void_0(self.0)
}

///|
let m_image_writer__data_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageWriter", b"getDataSpace", b"()I", false,
)

///|
/// Get the ImageWriter dataspace.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ImageWriter#getDataSpace()>
pub fn ImageWriter::data_space(
  self : ImageWriter,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_image_writer__data_space.invoke_i32_0(self.0)
  value
}

///|
pub fn ImageWriter::data_space_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_image_writer__dequeue_input_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageWriter", b"dequeueInputImage", b"()Landroid/media/Image;",
  false,
)

///|
/// Dequeue the next available input Image for the application to produce data into.
/// Docs: <https://developer.android.com/reference/android/media/ImageWriter#dequeueInputImage()>
pub fn ImageWriter::dequeue_input_image(self : ImageWriter) -> Image? {
  let value = m_image_writer__dequeue_input_image.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Image::from_jobject(obj))
  }
}

///|
let m_image_writer__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageWriter", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/ImageWriter#finalize()>
pub fn ImageWriter::finalize(
  self : ImageWriter,
) -> Unit raise @JniRuntime.JniError {
  m_image_writer__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_image_writer__format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageWriter", b"getFormat", b"()I", false,
)

///|
/// Get the ImageWriter format.
/// Docs: <https://developer.android.com/reference/android/media/ImageWriter#getFormat()>
pub fn ImageWriter::format(self : ImageWriter) -> Int32 {
  let value = m_image_writer__format.invoke_i32_0(self.0)
  value
}

///|
let m_image_writer__hardware_buffer_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageWriter", b"getHardwareBufferFormat", b"()I", false,
)

///|
/// Get the ImageWriter hardwareBuffer format.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ImageWriter#getHardwareBufferFormat()>
pub fn ImageWriter::hardware_buffer_format(
  self : ImageWriter,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_image_writer__hardware_buffer_format.invoke_i32_0(self.0)
  value
}

///|
pub fn ImageWriter::hardware_buffer_format_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_image_writer__height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageWriter", b"getHeight", b"()I", false,
)

///|
/// The height of `Image Images`, in pixels.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ImageWriter#getHeight()>
pub fn ImageWriter::height(
  self : ImageWriter,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_image_writer__height.invoke_i32_0(self.0)
  value
}

///|
pub fn ImageWriter::height_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_image_writer__max_images : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageWriter", b"getMaxImages", b"()I", false,
)

///|
/// Maximum number of Images that can be dequeued from the ImageWriter simultaneously (for example, with `#dequeueInputImage()`).
/// Docs: <https://developer.android.com/reference/android/media/ImageWriter#getMaxImages()>
pub fn ImageWriter::max_images(self : ImageWriter) -> Int32 {
  let value = m_image_writer__max_images.invoke_i32_0(self.0)
  value
}

///|
let m_image_writer__new_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageWriter", b"newInstance", b"(Landroid/view/Surface;I)Landroid/media/ImageWriter;",
  true,
)

///|
/// Create a new ImageWriter.
/// Docs: <https://developer.android.com/reference/android/media/ImageWriter#newInstance(android.view.Surface,%20int)>
pub fn[T : @AndroidView.IsSurface] ImageWriter::new_instance(
  surface : T,
  max_images : Int32,
) -> ImageWriter {
  let args = m_image_writer__new_instance.borrow_args(2)
  let held0 = surface.as_surface().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, max_images)
  let value = m_image_writer__new_instance.invoke_static_obj(args)
  m_image_writer__new_instance.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ImageWriter::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ImageWriter::from_jobject(obj)
  }
}

///|
let m_image_writer__new_instance_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageWriter", b"newInstance", b"(Landroid/view/Surface;II)Landroid/media/ImageWriter;",
  true,
)

///|
/// Create a new ImageWriter with given number of max Images and format.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ImageWriter#newInstance(android.view.Surface,%20int,%20int)>
pub fn[T : @AndroidView.IsSurface] ImageWriter::new_instance_int(
  surface : T,
  max_images : Int32,
  format : Int32,
) -> ImageWriter raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_image_writer__new_instance_int.borrow_args(3)
  let held0 = surface.as_surface().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, max_images)
  args.set_i32(2, format)
  let value = m_image_writer__new_instance_int.invoke_static_obj(args)
  m_image_writer__new_instance_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ImageWriter::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ImageWriter::from_jobject(obj)
  }
}

///|
pub fn ImageWriter::new_instance_int_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_image_writer__queue_input_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageWriter", b"queueInputImage", b"(Landroid/media/Image;)V",
  false,
)

///|
/// Queue an input `Image` back to ImageWriter for the downstream consumer to access.
/// Docs: <https://developer.android.com/reference/android/media/ImageWriter#queueInputImage(android.media.Image)>
pub fn[T : IsImage] ImageWriter::queue_input_image(
  self : ImageWriter,
  image : T,
) -> Unit {
  m_image_writer__queue_input_image.invoke_void_obj(
    self.0,
    image.as_image().as_jobject(),
  )
}

///|
let m_image_writer__set_on_image_released_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageWriter", b"setOnImageReleasedListener", b"(Landroid/media/ImageWriter$OnImageReleasedListener;Landroid/os/Handler;)V",
  false,
)

///|
/// Register a listener to be invoked when an input Image is returned to the ImageWriter.
/// Docs: <https://developer.android.com/reference/android/media/ImageWriter#setOnImageReleasedListener(android.media.ImageWriter.OnImageReleasedListener,%20android.os.Handler)>
pub fn[T0 : IsImageWriter_OnImageReleasedListener, T1 : @AndroidOs.IsHandler] ImageWriter::set_on_image_released_listener(
  self : ImageWriter,
  listener : T0,
  handler : T1,
) -> Unit {
  m_image_writer__set_on_image_released_listener.invoke_void_obj_obj(
    self.0,
    listener.as_image_writer_on_image_released_listener().as_jobject(),
    handler.as_handler().as_jobject(),
  )
}

///|
let m_image_writer__usage : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageWriter", b"getUsage", b"()J", false,
)

///|
/// Get the ImageWriter usage flag.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ImageWriter#getUsage()>
pub fn ImageWriter::usage(
  self : ImageWriter,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_image_writer__usage.invoke_i64_0(self.0)
  value
}

///|
pub fn ImageWriter::usage_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_image_writer__width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageWriter", b"getWidth", b"()I", false,
)

///|
/// The width of `Image Images`, in pixels.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ImageWriter#getWidth()>
pub fn ImageWriter::width(
  self : ImageWriter,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_image_writer__width.invoke_i32_0(self.0)
  value
}

///|
pub fn ImageWriter::width_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] ImageWriter::cast(obj : T) -> ImageWriter? {
  @JniRuntime.cast(obj.as_jobject())
}
