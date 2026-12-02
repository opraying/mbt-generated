/// Docs: <https://developer.android.com/reference/android/graphics/PixelFormat>
/// java: android.graphics.PixelFormat
pub struct PixelFormat(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for PixelFormat with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for PixelFormat with from_jobject(obj) {
  PixelFormat(obj)
}

pub impl @JniRuntime.JavaObject for PixelFormat with static_class_name() {
  Some(b"android/graphics/PixelFormat")
}

pub impl Eq for PixelFormat with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for PixelFormat with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for PixelFormat with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend PixelFormat with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend PixelFormat with Eq::{equal, not_equal}

pub extend PixelFormat with Hash::{hash_combine, hash}

pub extend PixelFormat with Show::{output, to_string}

pub impl @debug.Debug for PixelFormat with to_repr(self) {
  @debug.Repr::opaque_("PixelFormat", @debug.Repr::literal(self.0.to_string()))
}

pub extend PixelFormat with @debug.Debug::{to_repr}

pub(open) trait IsPixelFormat {
  as_pixel_format(Self) -> PixelFormat
}

pub impl IsPixelFormat for PixelFormat with as_pixel_format(self) {
  self
}

pub extend PixelFormat with IsPixelFormat::{as_pixel_format}

pub impl @JavaLang.IsObject for PixelFormat with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend PixelFormat with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/android/graphics/PixelFormat#A_8>
pub const PixelFormat_A_8 : Int = 8

/// Docs: <https://developer.android.com/reference/android/graphics/PixelFormat#JPEG>
pub const PixelFormat_JPEG : Int = 256

/// Docs: <https://developer.android.com/reference/android/graphics/PixelFormat#LA_88>
pub const PixelFormat_LA_88 : Int = 10

/// Docs: <https://developer.android.com/reference/android/graphics/PixelFormat#L_8>
pub const PixelFormat_L_8 : Int = 9

/// Docs: <https://developer.android.com/reference/android/graphics/PixelFormat#OPAQUE>
pub const PixelFormat_OPAQUE : Int = -1

/// Docs: <https://developer.android.com/reference/android/graphics/PixelFormat#RGBA_1010102>
pub const PixelFormat_RGBA_1010102 : Int = 43

/// Docs: <https://developer.android.com/reference/android/graphics/PixelFormat#RGBA_4444>
pub const PixelFormat_RGBA_4444 : Int = 7

/// Docs: <https://developer.android.com/reference/android/graphics/PixelFormat#RGBA_5551>
pub const PixelFormat_RGBA_5551 : Int = 6

/// Docs: <https://developer.android.com/reference/android/graphics/PixelFormat#RGBA_8888>
pub const PixelFormat_RGBA_8888 : Int = 1

/// Docs: <https://developer.android.com/reference/android/graphics/PixelFormat#RGBA_F16>
pub const PixelFormat_RGBA_F16 : Int = 22

/// Docs: <https://developer.android.com/reference/android/graphics/PixelFormat#RGBX_8888>
pub const PixelFormat_RGBX_8888 : Int = 2

/// Docs: <https://developer.android.com/reference/android/graphics/PixelFormat#RGB_332>
pub const PixelFormat_RGB_332 : Int = 11

/// Docs: <https://developer.android.com/reference/android/graphics/PixelFormat#RGB_565>
pub const PixelFormat_RGB_565 : Int = 4

/// Docs: <https://developer.android.com/reference/android/graphics/PixelFormat#RGB_888>
pub const PixelFormat_RGB_888 : Int = 3

/// Docs: <https://developer.android.com/reference/android/graphics/PixelFormat#TRANSLUCENT>
pub const PixelFormat_TRANSLUCENT : Int = -3

/// Docs: <https://developer.android.com/reference/android/graphics/PixelFormat#TRANSPARENT>
pub const PixelFormat_TRANSPARENT : Int = -2

/// Docs: <https://developer.android.com/reference/android/graphics/PixelFormat#UNKNOWN>
pub const PixelFormat_UNKNOWN : Int = 0

/// Docs: <https://developer.android.com/reference/android/graphics/PixelFormat#YCbCr_420_SP>
pub const PixelFormat_YCbCr_420_SP : Int = 17

/// Docs: <https://developer.android.com/reference/android/graphics/PixelFormat#YCbCr_422_I>
pub const PixelFormat_YCbCr_422_I : Int = 20

/// Docs: <https://developer.android.com/reference/android/graphics/PixelFormat#YCbCr_422_SP>
pub const PixelFormat_YCbCr_422_SP : Int = 16

let f_pixel_format__bits_per_pixel : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"android/graphics/PixelFormat", b"bitsPerPixel", b"I", false)
/// Docs: <https://developer.android.com/reference/android/graphics/PixelFormat#bitsPerPixel>
pub fn PixelFormat::get_bits_per_pixel(self : PixelFormat) -> Int {
  f_pixel_format__bits_per_pixel.get_i32(self.0)
}

pub fn PixelFormat::set_bits_per_pixel(self : PixelFormat, value : Int) -> Unit {
  f_pixel_format__bits_per_pixel.set_i32(self.0, value)
}

let f_pixel_format__bytes_per_pixel : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"android/graphics/PixelFormat", b"bytesPerPixel", b"I", false)
/// Docs: <https://developer.android.com/reference/android/graphics/PixelFormat#bytesPerPixel>
pub fn PixelFormat::get_bytes_per_pixel(self : PixelFormat) -> Int {
  f_pixel_format__bytes_per_pixel.get_i32(self.0)
}

pub fn PixelFormat::set_bytes_per_pixel(self : PixelFormat, value : Int) -> Unit {
  f_pixel_format__bytes_per_pixel.set_i32(self.0, value)
}

let m_pixel_format__format_has_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/PixelFormat", b"formatHasAlpha", b"(I)Z", true)
/// Docs: <https://developer.android.com/reference/android/graphics/PixelFormat#formatHasAlpha(int)>
pub fn PixelFormat::format_has_alpha(format : Int) -> Bool {
  let args = m_pixel_format__format_has_alpha.borrow_args(1)
  args.set_i32(0, format)
  let value = m_pixel_format__format_has_alpha.invoke_static_bool(args)
  m_pixel_format__format_has_alpha.release_args()
  value
}

let m_pixel_format__get_pixel_format_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/PixelFormat", b"getPixelFormatInfo", b"(ILandroid/graphics/PixelFormat;)V", true)
/// Docs: <https://developer.android.com/reference/android/graphics/PixelFormat#getPixelFormatInfo(int,%20android.graphics.PixelFormat)>
pub fn[T : IsPixelFormat] PixelFormat::get_pixel_format_info(format : Int, info : T) -> Unit {
  let args = m_pixel_format__get_pixel_format_info.borrow_args(2)
  args.set_i32(0, format)
  let held1 = info.as_pixel_format().as_jobject()
  args.set_obj(1, held1)
  m_pixel_format__get_pixel_format_info.invoke_static_void(args)
  m_pixel_format__get_pixel_format_info.release_args()
  @JniRuntime.keepalive(held1)
}

let m_pixel_format__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/PixelFormat", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/android/graphics/PixelFormat#PixelFormat()>
pub fn PixelFormat::new() -> PixelFormat {
  let made = m_pixel_format__new.invoke_new_0()
  match made {
    Some(obj) => PixelFormat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PixelFormat::from_jobject(@JniRuntime.null_object())
    }
  }
}

pub fn[T : @JniRuntime.JavaObject] PixelFormat::cast(obj : T) -> PixelFormat? {
  @JniRuntime.cast(obj.as_jobject())
}

