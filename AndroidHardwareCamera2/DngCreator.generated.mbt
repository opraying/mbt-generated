///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/DngCreator>
/// java: android.hardware.camera2.DngCreator
pub struct DngCreator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DngCreator with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DngCreator with fn from_jobject(obj) {
  DngCreator(obj)
}

///|
pub impl @JniRuntime.JavaObject for DngCreator with fn static_class_name() {
  Some(b"android/hardware/camera2/DngCreator")
}

///|
pub impl Eq for DngCreator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DngCreator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DngCreator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DngCreator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DngCreator with Eq::{equal, not_equal}

///|
pub extend DngCreator with Hash::{hash_combine, hash}

///|
pub extend DngCreator with Show::{output, to_string}

///|
pub impl @debug.Debug for DngCreator with fn to_repr(self) {
  @debug.Repr::opaque_("DngCreator", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend DngCreator with @debug.Debug::{to_repr}

///|
pub(open) trait IsDngCreator {
  fn as_dng_creator(Self) -> DngCreator
}

///|
pub impl IsDngCreator for DngCreator with fn as_dng_creator(self) {
  self
}

///|
pub extend DngCreator with IsDngCreator::{as_dng_creator}

///|
pub impl @JavaLang.IsAutoCloseable for DngCreator with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend DngCreator with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for DngCreator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DngCreator with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/DngCreator#MAX_THUMBNAIL_DIMENSION>
pub const DngCreator_MAX_THUMBNAIL_DIMENSION : Int32 = 256

///|
let m_dng_creator__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/DngCreator", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/DngCreator#close()>
pub fn DngCreator::close(self : DngCreator) -> Unit {
  m_dng_creator__close.invoke_void_0(self.0)
}

///|
let m_dng_creator__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/DngCreator", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/DngCreator#finalize()>
pub fn DngCreator::finalize(
  self : DngCreator,
) -> Unit raise @JniRuntime.JniError {
  m_dng_creator__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_dng_creator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/DngCreator", b"<init>", b"(Landroid/hardware/camera2/CameraCharacteristics;Landroid/hardware/camera2/CaptureResult;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/DngCreator#DngCreator(android.hardware.camera2.CameraCharacteristics,%20android.hardware.camera2.CaptureResult)>
pub fn[T0 : IsCameraCharacteristics, T1 : IsCaptureResult] DngCreator::new(
  characteristics : T0,
  metadata : T1,
) -> DngCreator {
  let args = m_dng_creator__new.borrow_args(2)
  let held0 = characteristics.as_camera_characteristics().as_jobject()
  args.set_obj(0, held0)
  let held1 = metadata.as_capture_result().as_jobject()
  args.set_obj(1, held1)
  let made = m_dng_creator__new.invoke_new(args)
  m_dng_creator__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => DngCreator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DngCreator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_dng_creator__set_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/DngCreator", b"setDescription", b"(Ljava/lang/String;)Landroid/hardware/camera2/DngCreator;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/DngCreator#setDescription(java.lang.String)>
pub fn DngCreator::set_description(
  self : DngCreator,
  description : String,
) -> DngCreator {
  let args = m_dng_creator__set_description.borrow_args(1)
  args.set_string(0, description)
  let value = m_dng_creator__set_description.invoke_obj(self.0, args)
  args.drop_locals()
  m_dng_creator__set_description.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DngCreator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DngCreator::from_jobject(obj)
  }
}

///|
let m_dng_creator__set_location : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/DngCreator", b"setLocation", b"(Landroid/location/Location;)Landroid/hardware/camera2/DngCreator;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/DngCreator#setLocation(android.location.Location)>
pub fn[T : @AndroidLocation.IsLocation] DngCreator::set_location(
  self : DngCreator,
  location : T,
) -> DngCreator {
  let value = m_dng_creator__set_location.invoke_obj_obj(
    self.0,
    location.as_location().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DngCreator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DngCreator::from_jobject(obj)
  }
}

///|
let m_dng_creator__set_orientation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/DngCreator", b"setOrientation", b"(I)Landroid/hardware/camera2/DngCreator;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/DngCreator#setOrientation(int)>
pub fn DngCreator::set_orientation(
  self : DngCreator,
  orientation : Int32,
) -> DngCreator {
  let value = m_dng_creator__set_orientation.invoke_obj_i32(self.0, orientation)
  match value {
    None => {
      @JniRuntime.abort_null()
      DngCreator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DngCreator::from_jobject(obj)
  }
}

///|
let m_dng_creator__set_thumbnail : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/DngCreator", b"setThumbnail", b"(Landroid/graphics/Bitmap;)Landroid/hardware/camera2/DngCreator;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/DngCreator#setThumbnail(android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] DngCreator::set_thumbnail(
  self : DngCreator,
  pixels : T,
) -> DngCreator {
  let value = m_dng_creator__set_thumbnail.invoke_obj_obj(
    self.0,
    pixels.as_bitmap().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DngCreator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DngCreator::from_jobject(obj)
  }
}

///|
let m_dng_creator__set_thumbnail_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/DngCreator", b"setThumbnail", b"(Landroid/media/Image;)Landroid/hardware/camera2/DngCreator;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/DngCreator#setThumbnail(android.media.Image)>
pub fn DngCreator::set_thumbnail_image(
  self : DngCreator,
  pixels : @JniRuntime.JObject,
) -> DngCreator {
  let value = m_dng_creator__set_thumbnail_image.invoke_obj_obj(
    self.0,
    pixels.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DngCreator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DngCreator::from_jobject(obj)
  }
}

///|
let m_dng_creator__write_byte_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/DngCreator", b"writeByteBuffer", b"(Ljava/io/OutputStream;Landroid/util/Size;Ljava/nio/ByteBuffer;J)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/DngCreator#writeByteBuffer(java.io.OutputStream,%20android.util.Size,%20java.nio.ByteBuffer,%20long)>
pub fn[
  T0 : @JavaIo.IsOutputStream,
  T1 : @AndroidUtil.IsSize,
  T2 : @JavaNio.IsByteBuffer,
] DngCreator::write_byte_buffer(
  self : DngCreator,
  dng_output : T0,
  size : T1,
  pixels : T2,
  offset : Int64,
) -> Unit raise @JniRuntime.JniError {
  let args = m_dng_creator__write_byte_buffer.borrow_args(4)
  let held0 = dng_output.as_output_stream().as_jobject()
  args.set_obj(0, held0)
  let held1 = size.as_size().as_jobject()
  args.set_obj(1, held1)
  let held2 = pixels.as_byte_buffer().as_jobject()
  args.set_obj(2, held2)
  args.set_i64(3, offset)
  m_dng_creator__write_byte_buffer.invoke_void(self.0, args)
  m_dng_creator__write_byte_buffer.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
let m_dng_creator__write_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/DngCreator", b"writeImage", b"(Ljava/io/OutputStream;Landroid/media/Image;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/DngCreator#writeImage(java.io.OutputStream,%20android.media.Image)>
pub fn[T : @JavaIo.IsOutputStream] DngCreator::write_image(
  self : DngCreator,
  dng_output : T,
  pixels : @JniRuntime.JObject,
) -> Unit raise @JniRuntime.JniError {
  m_dng_creator__write_image.invoke_void_obj_obj(
    self.0,
    dng_output.as_output_stream().as_jobject(),
    pixels.as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_dng_creator__write_input_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/DngCreator", b"writeInputStream", b"(Ljava/io/OutputStream;Landroid/util/Size;Ljava/io/InputStream;J)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/DngCreator#writeInputStream(java.io.OutputStream,%20android.util.Size,%20java.io.InputStream,%20long)>
pub fn[
  T0 : @JavaIo.IsOutputStream,
  T1 : @AndroidUtil.IsSize,
  T2 : @JavaIo.IsInputStream,
] DngCreator::write_input_stream(
  self : DngCreator,
  dng_output : T0,
  size : T1,
  pixels : T2,
  offset : Int64,
) -> Unit raise @JniRuntime.JniError {
  let args = m_dng_creator__write_input_stream.borrow_args(4)
  let held0 = dng_output.as_output_stream().as_jobject()
  args.set_obj(0, held0)
  let held1 = size.as_size().as_jobject()
  args.set_obj(1, held1)
  let held2 = pixels.as_input_stream().as_jobject()
  args.set_obj(2, held2)
  args.set_i64(3, offset)
  m_dng_creator__write_input_stream.invoke_void(self.0, args)
  m_dng_creator__write_input_stream.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] DngCreator::cast(obj : T) -> DngCreator? {
  @JniRuntime.cast(obj.as_jobject())
}
