/// Docs: <https://developer.android.com/reference/android/graphics/ImageFormat>
/// java: android.graphics.ImageFormat
pub struct ImageFormat(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ImageFormat with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ImageFormat with from_jobject(obj) {
  ImageFormat(obj)
}

pub impl @JniRuntime.JavaObject for ImageFormat with static_class_name() {
  Some(b"android/graphics/ImageFormat")
}

pub impl Eq for ImageFormat with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ImageFormat with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ImageFormat with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ImageFormat with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ImageFormat with Eq::{equal, not_equal}

pub extend ImageFormat with Hash::{hash_combine, hash}

pub extend ImageFormat with Show::{output, to_string}

pub impl @debug.Debug for ImageFormat with to_repr(self) {
  @debug.Repr::opaque_("ImageFormat", @debug.Repr::literal(self.0.to_string()))
}

pub extend ImageFormat with @debug.Debug::{to_repr}

pub(open) trait IsImageFormat {
  as_image_format(Self) -> ImageFormat
}

pub impl IsImageFormat for ImageFormat with as_image_format(self) {
  self
}

pub extend ImageFormat with IsImageFormat::{as_image_format}

pub impl @JavaLang.IsObject for ImageFormat with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend ImageFormat with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/android/graphics/ImageFormat#DEPTH16>
pub const ImageFormat_DEPTH16 : Int = 1144402265

/// Docs: <https://developer.android.com/reference/android/graphics/ImageFormat#DEPTH_JPEG>
pub const ImageFormat_DEPTH_JPEG : Int = 1768253795

/// Docs: <https://developer.android.com/reference/android/graphics/ImageFormat#DEPTH_POINT_CLOUD>
pub const ImageFormat_DEPTH_POINT_CLOUD : Int = 257

/// Docs: <https://developer.android.com/reference/android/graphics/ImageFormat#FLEX_RGBA_8888>
pub const ImageFormat_FLEX_RGBA_8888 : Int = 42

/// Docs: <https://developer.android.com/reference/android/graphics/ImageFormat#FLEX_RGB_888>
pub const ImageFormat_FLEX_RGB_888 : Int = 41

/// Docs: <https://developer.android.com/reference/android/graphics/ImageFormat#HEIC>
pub const ImageFormat_HEIC : Int = 1212500294

/// Docs: <https://developer.android.com/reference/android/graphics/ImageFormat#JPEG>
pub const ImageFormat_JPEG : Int = 256

/// Docs: <https://developer.android.com/reference/android/graphics/ImageFormat#JPEG_R>
pub const ImageFormat_JPEG_R : Int = 4101

/// Docs: <https://developer.android.com/reference/android/graphics/ImageFormat#NV16>
pub const ImageFormat_NV16 : Int = 16

/// Docs: <https://developer.android.com/reference/android/graphics/ImageFormat#NV21>
pub const ImageFormat_NV21 : Int = 17

/// Docs: <https://developer.android.com/reference/android/graphics/ImageFormat#PRIVATE>
pub const ImageFormat_PRIVATE : Int = 34

/// Docs: <https://developer.android.com/reference/android/graphics/ImageFormat#RAW10>
pub const ImageFormat_RAW10 : Int = 37

/// Docs: <https://developer.android.com/reference/android/graphics/ImageFormat#RAW12>
pub const ImageFormat_RAW12 : Int = 38

/// Docs: <https://developer.android.com/reference/android/graphics/ImageFormat#RAW_PRIVATE>
pub const ImageFormat_RAW_PRIVATE : Int = 36

/// Docs: <https://developer.android.com/reference/android/graphics/ImageFormat#RAW_SENSOR>
pub const ImageFormat_RAW_SENSOR : Int = 32

/// Docs: <https://developer.android.com/reference/android/graphics/ImageFormat#RGB_565>
pub const ImageFormat_RGB_565 : Int = 4

/// Docs: <https://developer.android.com/reference/android/graphics/ImageFormat#UNKNOWN>
pub const ImageFormat_UNKNOWN : Int = 0

/// Docs: <https://developer.android.com/reference/android/graphics/ImageFormat#Y8>
pub const ImageFormat_Y8 : Int = 538982489

/// Docs: <https://developer.android.com/reference/android/graphics/ImageFormat#YCBCR_P010>
pub const ImageFormat_YCBCR_P010 : Int = 54

/// Docs: <https://developer.android.com/reference/android/graphics/ImageFormat#YUV_420_888>
pub const ImageFormat_YUV_420_888 : Int = 35

/// Docs: <https://developer.android.com/reference/android/graphics/ImageFormat#YUV_422_888>
pub const ImageFormat_YUV_422_888 : Int = 39

/// Docs: <https://developer.android.com/reference/android/graphics/ImageFormat#YUV_444_888>
pub const ImageFormat_YUV_444_888 : Int = 40

/// Docs: <https://developer.android.com/reference/android/graphics/ImageFormat#YUY2>
pub const ImageFormat_YUY2 : Int = 20

/// Docs: <https://developer.android.com/reference/android/graphics/ImageFormat#YV12>
pub const ImageFormat_YV12 : Int = 842094169

let m_image_format__get_bits_per_pixel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/ImageFormat", b"getBitsPerPixel", b"(I)I", true)
/// Use this function to retrieve the number of bits per pixel of an ImageFormat.
/// Docs: <https://developer.android.com/reference/android/graphics/ImageFormat#getBitsPerPixel(int)>
pub fn ImageFormat::get_bits_per_pixel(format : Int) -> Int {
  let args = m_image_format__get_bits_per_pixel.borrow_args(1)
  args.set_i32(0, format)
  let value = m_image_format__get_bits_per_pixel.invoke_static_i32(args)
  m_image_format__get_bits_per_pixel.release_args()
  value
}

let m_image_format__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/ImageFormat", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/android/graphics/ImageFormat#ImageFormat()>
pub fn ImageFormat::new() -> ImageFormat {
  let made = m_image_format__new.invoke_new_0()
  match made {
    Some(obj) => ImageFormat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ImageFormat::from_jobject(@JniRuntime.null_object())
    }
  }
}

pub fn[T : @JniRuntime.JavaObject] ImageFormat::cast(obj : T) -> ImageFormat? {
  @JniRuntime.cast(obj.as_jobject())
}

