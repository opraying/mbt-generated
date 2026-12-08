///|
/// YuvImage contains YUV data and provides a method that compresses a region of the YUV data to a Jpeg.
/// Docs: <https://developer.android.com/reference/android/graphics/YuvImage>
/// java: android.graphics.YuvImage
pub struct YuvImage(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for YuvImage with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for YuvImage with fn from_jobject(obj) {
  YuvImage(obj)
}

///|
pub impl @JniRuntime.JavaObject for YuvImage with fn static_class_name() {
  Some(b"android/graphics/YuvImage")
}

///|
pub impl Eq for YuvImage with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for YuvImage with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for YuvImage with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend YuvImage with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend YuvImage with Eq::{equal, not_equal}

///|
pub extend YuvImage with Hash::{hash_combine, hash}

///|
pub extend YuvImage with Show::{output, to_string}

///|
pub impl @debug.Debug for YuvImage with fn to_repr(self) {
  @debug.Repr::opaque_("YuvImage", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend YuvImage with @debug.Debug::{to_repr}

///|
pub(open) trait IsYuvImage {
  fn as_yuv_image(Self) -> YuvImage
}

///|
pub impl IsYuvImage for YuvImage with fn as_yuv_image(self) {
  self
}

///|
pub extend YuvImage with IsYuvImage::{as_yuv_image}

///|
pub impl @JavaLang.IsObject for YuvImage with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend YuvImage with @JavaLang.IsObject::{as_object}

///|
let m_yuv_image__color_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/YuvImage", b"getColorSpace", b"()Landroid/graphics/ColorSpace;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/YuvImage#getColorSpace()>
pub fn YuvImage::color_space(
  self : YuvImage,
) -> ColorSpace raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_yuv_image__color_space.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ColorSpace::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorSpace::from_jobject(obj)
  }
}

///|
pub fn YuvImage::color_space_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_yuv_image__compress_to_jpeg : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/YuvImage", b"compressToJpeg", b"(Landroid/graphics/Rect;ILjava/io/OutputStream;)Z",
  false,
)

///|
/// Compress a rectangle region in the YuvImage to a jpeg.
/// Docs: <https://developer.android.com/reference/android/graphics/YuvImage#compressToJpeg(android.graphics.Rect,%20int,%20java.io.OutputStream)>
pub fn[T0 : IsRect, T2 : @JavaIo.IsOutputStream] YuvImage::compress_to_jpeg(
  self : YuvImage,
  rectangle : T0,
  quality : Int32,
  stream : T2,
) -> Bool {
  let args = m_yuv_image__compress_to_jpeg.borrow_args(3)
  let held0 = rectangle.as_rect().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, quality)
  let held2 = stream.as_output_stream().as_jobject()
  args.set_obj(2, held2)
  let value = m_yuv_image__compress_to_jpeg.invoke_bool(self.0, args)
  m_yuv_image__compress_to_jpeg.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_yuv_image__compress_to_jpeg_r : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/YuvImage", b"compressToJpegR", b"(Landroid/graphics/YuvImage;ILjava/io/OutputStream;)Z",
  false,
)

///|
/// Compress the HDR image into JPEG/R format.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/YuvImage#compressToJpegR(android.graphics.YuvImage,%20int,%20java.io.OutputStream)>
pub fn[T0 : IsYuvImage, T2 : @JavaIo.IsOutputStream] YuvImage::compress_to_jpeg_r(
  self : YuvImage,
  sdr : T0,
  quality : Int32,
  stream : T2,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_yuv_image__compress_to_jpeg_r.borrow_args(3)
  let held0 = sdr.as_yuv_image().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, quality)
  let held2 = stream.as_output_stream().as_jobject()
  args.set_obj(2, held2)
  let value = m_yuv_image__compress_to_jpeg_r.invoke_bool(self.0, args)
  m_yuv_image__compress_to_jpeg_r.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
pub fn YuvImage::compress_to_jpeg_r_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_yuv_image__height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/YuvImage", b"getHeight", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/YuvImage#getHeight()>
pub fn YuvImage::height(self : YuvImage) -> Int32 {
  let value = m_yuv_image__height.invoke_i32_0(self.0)
  value
}

///|
let m_yuv_image__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/YuvImage", b"<init>", b"([BIII[I)V", false,
)

///|
/// Construct an YuvImage.
/// Docs: <https://developer.android.com/reference/android/graphics/YuvImage#YuvImage(byte[],%20int,%20int,%20int,%20int[])>
pub fn YuvImage::new(
  yuv : @JniRuntime.JByteArray,
  format : Int32,
  width : Int32,
  height : Int32,
  strides : @JniRuntime.JIntArray,
) -> YuvImage {
  let args = m_yuv_image__new.borrow_args(5)
  let held0 = yuv.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, format)
  args.set_i32(2, width)
  args.set_i32(3, height)
  let held4 = strides.as_jobject()
  args.set_obj(4, held4)
  let made = m_yuv_image__new.invoke_new(args)
  m_yuv_image__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held4)
  match made {
    Some(obj) => YuvImage::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      YuvImage::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_yuv_image__new_color_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/YuvImage", b"<init>", b"([BIII[ILandroid/graphics/ColorSpace;)V",
  false,
)

///|
/// Construct an YuvImage.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/YuvImage#YuvImage(byte[],%20int,%20int,%20int,%20int[],%20android.graphics.ColorSpace)>
pub fn[T : IsColorSpace] YuvImage::new_color_space(
  yuv : @JniRuntime.JByteArray,
  format : Int32,
  width : Int32,
  height : Int32,
  strides : @JniRuntime.JIntArray?,
  color_space : T,
) -> YuvImage raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_yuv_image__new_color_space.borrow_args(6)
  let held0 = yuv.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, format)
  args.set_i32(2, width)
  args.set_i32(3, height)
  let held4 = match strides {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(4, held4)
  let held5 = color_space.as_color_space().as_jobject()
  args.set_obj(5, held5)
  let made = m_yuv_image__new_color_space.invoke_new(args)
  m_yuv_image__new_color_space.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  match made {
    Some(obj) => YuvImage::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      YuvImage::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn YuvImage::new_color_space_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_yuv_image__strides : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/YuvImage", b"getStrides", b"()[I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/YuvImage#getStrides()>
pub fn YuvImage::strides(self : YuvImage) -> @JniRuntime.JIntArray? {
  let value = m_yuv_image__strides.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let m_yuv_image__width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/YuvImage", b"getWidth", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/YuvImage#getWidth()>
pub fn YuvImage::width(self : YuvImage) -> Int32 {
  let value = m_yuv_image__width.invoke_i32_0(self.0)
  value
}

///|
let m_yuv_image__yuv_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/YuvImage", b"getYuvData", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/YuvImage#getYuvData()>
pub fn YuvImage::yuv_data(self : YuvImage) -> @JniRuntime.JByteArray? {
  let value = m_yuv_image__yuv_data.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_yuv_image__yuv_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/YuvImage", b"getYuvFormat", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/YuvImage#getYuvFormat()>
pub fn YuvImage::yuv_format(self : YuvImage) -> Int32 {
  let value = m_yuv_image__yuv_format.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] YuvImage::cast(obj : T) -> YuvImage? {
  @JniRuntime.cast(obj.as_jobject())
}
