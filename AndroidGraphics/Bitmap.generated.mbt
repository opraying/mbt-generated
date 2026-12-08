///|
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap>
/// java: android.graphics.Bitmap
pub struct Bitmap(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Bitmap with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Bitmap with fn from_jobject(obj) {
  Bitmap(obj)
}

///|
pub impl @JniRuntime.JavaObject for Bitmap with fn static_class_name() {
  Some(b"android/graphics/Bitmap")
}

///|
pub impl Eq for Bitmap with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Bitmap with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Bitmap with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Bitmap with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Bitmap with Eq::{equal, not_equal}

///|
pub extend Bitmap with Hash::{hash_combine, hash}

///|
pub extend Bitmap with Show::{output, to_string}

///|
pub impl @debug.Debug for Bitmap with fn to_repr(self) {
  @debug.Repr::opaque_("Bitmap", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Bitmap with @debug.Debug::{to_repr}

///|
pub(open) trait IsBitmap {
  fn as_bitmap(Self) -> Bitmap
}

///|
pub impl IsBitmap for Bitmap with fn as_bitmap(self) {
  self
}

///|
pub extend Bitmap with IsBitmap::{as_bitmap}

///|
pub impl @AndroidOs.IsParcelable for Bitmap with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend Bitmap with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for Bitmap with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Bitmap with @JavaLang.IsObject::{as_object}

///|
let f_bitmap__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Bitmap", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/graphics/Bitmap;>;
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#CREATOR>
pub fn Bitmap::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_bitmap__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#DENSITY_NONE>
pub const Bitmap_DENSITY_NONE : Int32 = 0

///|
let m_bitmap__allocation_byte_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"getAllocationByteCount", b"()I", false,
)

///|
/// Returns the size of the allocated memory used to store this bitmap's pixels.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#getAllocationByteCount()>
pub fn Bitmap::allocation_byte_count(self : Bitmap) -> Int32 {
  let value = m_bitmap__allocation_byte_count.invoke_i32_0(self.0)
  value
}

///|
let m_bitmap__as_shared : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"asShared", b"()Landroid/graphics/Bitmap;", false,
)

///|
/// Return an immutable bitmap backed by shared memory which can be efficiently passed between processes via Parcelable.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#asShared()>
pub fn Bitmap::as_shared(self : Bitmap) -> Bitmap raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_bitmap__as_shared.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Bitmap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Bitmap::from_jobject(obj)
  }
}

///|
pub fn Bitmap::as_shared_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_bitmap__byte_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"getByteCount", b"()I", false,
)

///|
/// Returns the minimum number of bytes that can be used to store this bitmap's pixels.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#getByteCount()>
pub fn Bitmap::byte_count(self : Bitmap) -> Int32 {
  let value = m_bitmap__byte_count.invoke_i32_0(self.0)
  value
}

///|
let m_bitmap__color_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"getColorSpace", b"()Landroid/graphics/ColorSpace;",
  false,
)

///|
/// Returns the color space associated with this bitmap.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#getColorSpace()>
pub fn Bitmap::color_space(self : Bitmap) -> ColorSpace? {
  let value = m_bitmap__color_space.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ColorSpace::from_jobject(obj))
  }
}

///|
let m_bitmap__compress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"compress", b"(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z",
  false,
)

///|
/// Write a compressed version of the bitmap to the specified outputstream.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#compress(android.graphics.Bitmap.CompressFormat,%20int,%20java.io.OutputStream)>
pub fn[T0 : IsBitmap_CompressFormat, T2 : @JavaIo.IsOutputStream] Bitmap::compress(
  self : Bitmap,
  format : T0,
  quality : Int32,
  stream : T2,
) -> Bool {
  let args = m_bitmap__compress.borrow_args(3)
  let held0 = format.as_bitmap_compress_format().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, quality)
  let held2 = stream.as_output_stream().as_jobject()
  args.set_obj(2, held2)
  let value = m_bitmap__compress.invoke_bool(self.0, args)
  m_bitmap__compress.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_bitmap__config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"getConfig", b"()Landroid/graphics/Bitmap$Config;",
  false,
)

///|
/// If the bitmap's internal config is in one of the public formats, return that config, otherwise return null.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#getConfig()>
pub fn Bitmap::config(self : Bitmap) -> Bitmap_Config? {
  let value = m_bitmap__config.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Bitmap_Config::from_jobject(obj))
  }
}

///|
let m_bitmap__copy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"copy", b"(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;",
  false,
)

///|
/// Tries to make a new bitmap based on the dimensions of this bitmap, setting the new bitmap's config to the one specified, and then copying this bitmap's pixels into the new bitmap.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#copy(android.graphics.Bitmap.Config,%20boolean)>
pub fn[T : IsBitmap_Config] Bitmap::copy(
  self : Bitmap,
  config : T,
  is_mutable : Bool,
) -> Bitmap? {
  let args = m_bitmap__copy.borrow_args(2)
  let held0 = config.as_bitmap_config().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, is_mutable)
  let value = m_bitmap__copy.invoke_obj(self.0, args)
  m_bitmap__copy.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(Bitmap::from_jobject(obj))
  }
}

///|
let m_bitmap__copy_pixels_from_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"copyPixelsFromBuffer", b"(Ljava/nio/Buffer;)V", false,
)

///|
/// Copy the pixels from the buffer, beginning at the current position, overwriting the bitmap's pixels.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#copyPixelsFromBuffer(java.nio.Buffer)>
pub fn[T : @JavaNio.IsBuffer] Bitmap::copy_pixels_from_buffer(
  self : Bitmap,
  src : T,
) -> Unit {
  m_bitmap__copy_pixels_from_buffer.invoke_void_obj(
    self.0,
    src.as_buffer().as_jobject(),
  )
}

///|
let m_bitmap__copy_pixels_to_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"copyPixelsToBuffer", b"(Ljava/nio/Buffer;)V", false,
)

///|
/// Copy the bitmap's pixels into the specified buffer (allocated by the caller).
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#copyPixelsToBuffer(java.nio.Buffer)>
pub fn[T : @JavaNio.IsBuffer] Bitmap::copy_pixels_to_buffer(
  self : Bitmap,
  dst : T,
) -> Unit {
  m_bitmap__copy_pixels_to_buffer.invoke_void_obj(
    self.0,
    dst.as_buffer().as_jobject(),
  )
}

///|
let m_bitmap__create_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"createBitmap", b"(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Returns a bitmap from the source bitmap.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#createBitmap(android.graphics.Bitmap)>
pub fn[T : IsBitmap] Bitmap::create_bitmap(src : T) -> Bitmap {
  let value = m_bitmap__create_bitmap.invoke_static_obj_obj(
    src.as_bitmap().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Bitmap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Bitmap::from_jobject(obj)
  }
}

///|
let m_bitmap__create_bitmap_array_int_int_int_config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"createBitmap", b"([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Returns a immutable bitmap with the specified width and height, with each pixel value set to the corresponding value in the colors array.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#createBitmap(int[],%20int,%20int,%20android.graphics.Bitmap.Config)>
pub fn[T : IsBitmap_Config] Bitmap::create_bitmap_array_int_int_int_config(
  colors : @JniRuntime.JIntArray,
  width : Int32,
  height : Int32,
  config : T,
) -> Bitmap {
  let args = m_bitmap__create_bitmap_array_int_int_int_config.borrow_args(4)
  let held0 = colors.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, width)
  args.set_i32(2, height)
  let held3 = config.as_bitmap_config().as_jobject()
  args.set_obj(3, held3)
  let value = m_bitmap__create_bitmap_array_int_int_int_config.invoke_static_obj(
    args,
  )
  m_bitmap__create_bitmap_array_int_int_int_config.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  match value {
    None => {
      @JniRuntime.abort_null()
      Bitmap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Bitmap::from_jobject(obj)
  }
}

///|
let m_bitmap__create_bitmap_array_int_int_int_int_int_config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"createBitmap", b"([IIIIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Returns a immutable bitmap with the specified width and height, with each pixel value set to the corresponding value in the colors array.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#createBitmap(int[],%20int,%20int,%20int,%20int,%20android.graphics.Bitmap.Config)>
pub fn[T : IsBitmap_Config] Bitmap::create_bitmap_array_int_int_int_int_int_config(
  colors : @JniRuntime.JIntArray,
  offset : Int32,
  stride : Int32,
  width : Int32,
  height : Int32,
  config : T,
) -> Bitmap {
  let args = m_bitmap__create_bitmap_array_int_int_int_int_int_config.borrow_args(
    6,
  )
  let held0 = colors.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, stride)
  args.set_i32(3, width)
  args.set_i32(4, height)
  let held5 = config.as_bitmap_config().as_jobject()
  args.set_obj(5, held5)
  let value = m_bitmap__create_bitmap_array_int_int_int_int_int_config.invoke_static_obj(
    args,
  )
  m_bitmap__create_bitmap_array_int_int_int_int_int_config.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held5)
  match value {
    None => {
      @JniRuntime.abort_null()
      Bitmap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Bitmap::from_jobject(obj)
  }
}

///|
let m_bitmap__create_bitmap_display_metrics_array_int_int_int_config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"createBitmap", b"(Landroid/util/DisplayMetrics;[IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Returns a immutable bitmap with the specified width and height, with each pixel value set to the corresponding value in the colors array.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#createBitmap(android.util.DisplayMetrics,%20int[],%20int,%20int,%20android.graphics.Bitmap.Config)>
pub fn[T0 : @AndroidUtil.IsDisplayMetrics, T4 : IsBitmap_Config] Bitmap::create_bitmap_display_metrics_array_int_int_int_config(
  display : T0?,
  colors : @JniRuntime.JIntArray,
  width : Int32,
  height : Int32,
  config : T4,
) -> Bitmap {
  let args = m_bitmap__create_bitmap_display_metrics_array_int_int_int_config.borrow_args(
    5,
  )
  let held0 = match display {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_display_metrics().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = colors.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, width)
  args.set_i32(3, height)
  let held4 = config.as_bitmap_config().as_jobject()
  args.set_obj(4, held4)
  let value = m_bitmap__create_bitmap_display_metrics_array_int_int_int_config.invoke_static_obj(
    args,
  )
  m_bitmap__create_bitmap_display_metrics_array_int_int_int_config.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held4)
  match value {
    None => {
      @JniRuntime.abort_null()
      Bitmap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Bitmap::from_jobject(obj)
  }
}

///|
let m_bitmap__create_bitmap_display_metrics_array_int_int_int_int_int_config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"createBitmap", b"(Landroid/util/DisplayMetrics;[IIIIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Returns a immutable bitmap with the specified width and height, with each pixel value set to the corresponding value in the colors array.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#createBitmap(android.util.DisplayMetrics,%20int[],%20int,%20int,%20int,%20int,%20android.graphics.Bitmap.Config)>
pub fn[T0 : @AndroidUtil.IsDisplayMetrics, T6 : IsBitmap_Config] Bitmap::create_bitmap_display_metrics_array_int_int_int_int_int_config(
  display : T0,
  colors : @JniRuntime.JIntArray,
  offset : Int32,
  stride : Int32,
  width : Int32,
  height : Int32,
  config : T6,
) -> Bitmap {
  let args = m_bitmap__create_bitmap_display_metrics_array_int_int_int_int_int_config.borrow_args(
    7,
  )
  let held0 = display.as_display_metrics().as_jobject()
  args.set_obj(0, held0)
  let held1 = colors.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, offset)
  args.set_i32(3, stride)
  args.set_i32(4, width)
  args.set_i32(5, height)
  let held6 = config.as_bitmap_config().as_jobject()
  args.set_obj(6, held6)
  let value = m_bitmap__create_bitmap_display_metrics_array_int_int_int_int_int_config.invoke_static_obj(
    args,
  )
  m_bitmap__create_bitmap_display_metrics_array_int_int_int_int_int_config.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held6)
  match value {
    None => {
      @JniRuntime.abort_null()
      Bitmap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Bitmap::from_jobject(obj)
  }
}

///|
let m_bitmap__create_bitmap_display_metrics_int_int_config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"createBitmap", b"(Landroid/util/DisplayMetrics;IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Returns a mutable bitmap with the specified width and height.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#createBitmap(android.util.DisplayMetrics,%20int,%20int,%20android.graphics.Bitmap.Config)>
pub fn[T0 : @AndroidUtil.IsDisplayMetrics, T3 : IsBitmap_Config] Bitmap::create_bitmap_display_metrics_int_int_config(
  display : T0?,
  width : Int32,
  height : Int32,
  config : T3,
) -> Bitmap {
  let args = m_bitmap__create_bitmap_display_metrics_int_int_config.borrow_args(
    4,
  )
  let held0 = match display {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_display_metrics().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_i32(1, width)
  args.set_i32(2, height)
  let held3 = config.as_bitmap_config().as_jobject()
  args.set_obj(3, held3)
  let value = m_bitmap__create_bitmap_display_metrics_int_int_config.invoke_static_obj(
    args,
  )
  m_bitmap__create_bitmap_display_metrics_int_int_config.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  match value {
    None => {
      @JniRuntime.abort_null()
      Bitmap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Bitmap::from_jobject(obj)
  }
}

///|
let m_bitmap__create_bitmap_display_metrics_int_int_config_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"createBitmap", b"(Landroid/util/DisplayMetrics;IILandroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Returns a mutable bitmap with the specified width and height.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#createBitmap(android.util.DisplayMetrics,%20int,%20int,%20android.graphics.Bitmap.Config,%20boolean)>
pub fn[T0 : @AndroidUtil.IsDisplayMetrics, T3 : IsBitmap_Config] Bitmap::create_bitmap_display_metrics_int_int_config_bool(
  display : T0?,
  width : Int32,
  height : Int32,
  config : T3,
  has_alpha : Bool,
) -> Bitmap {
  let args = m_bitmap__create_bitmap_display_metrics_int_int_config_bool.borrow_args(
    5,
  )
  let held0 = match display {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_display_metrics().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_i32(1, width)
  args.set_i32(2, height)
  let held3 = config.as_bitmap_config().as_jobject()
  args.set_obj(3, held3)
  args.set_bool(4, has_alpha)
  let value = m_bitmap__create_bitmap_display_metrics_int_int_config_bool.invoke_static_obj(
    args,
  )
  m_bitmap__create_bitmap_display_metrics_int_int_config_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  match value {
    None => {
      @JniRuntime.abort_null()
      Bitmap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Bitmap::from_jobject(obj)
  }
}

///|
let m_bitmap__create_bitmap_display_metrics_int_int_config_bool_color_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"createBitmap", b"(Landroid/util/DisplayMetrics;IILandroid/graphics/Bitmap$Config;ZLandroid/graphics/ColorSpace;)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Returns a mutable bitmap with the specified width and height.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#createBitmap(android.util.DisplayMetrics,%20int,%20int,%20android.graphics.Bitmap.Config,%20boolean,%20android.graphics.ColorSpace)>
pub fn[
  T0 : @AndroidUtil.IsDisplayMetrics,
  T3 : IsBitmap_Config,
  T5 : IsColorSpace,
] Bitmap::create_bitmap_display_metrics_int_int_config_bool_color_space(
  display : T0?,
  width : Int32,
  height : Int32,
  config : T3,
  has_alpha : Bool,
  color_space : T5,
) -> Bitmap {
  let args = m_bitmap__create_bitmap_display_metrics_int_int_config_bool_color_space.borrow_args(
    6,
  )
  let held0 = match display {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_display_metrics().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_i32(1, width)
  args.set_i32(2, height)
  let held3 = config.as_bitmap_config().as_jobject()
  args.set_obj(3, held3)
  args.set_bool(4, has_alpha)
  let held5 = color_space.as_color_space().as_jobject()
  args.set_obj(5, held5)
  let value = m_bitmap__create_bitmap_display_metrics_int_int_config_bool_color_space.invoke_static_obj(
    args,
  )
  m_bitmap__create_bitmap_display_metrics_int_int_config_bool_color_space.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held5)
  match value {
    None => {
      @JniRuntime.abort_null()
      Bitmap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Bitmap::from_jobject(obj)
  }
}

///|
let m_bitmap__create_bitmap_int_int_config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"createBitmap", b"(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Returns a mutable bitmap with the specified width and height.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#createBitmap(int,%20int,%20android.graphics.Bitmap.Config)>
pub fn[T : IsBitmap_Config] Bitmap::create_bitmap_int_int_config(
  width : Int32,
  height : Int32,
  config : T,
) -> Bitmap {
  let args = m_bitmap__create_bitmap_int_int_config.borrow_args(3)
  args.set_i32(0, width)
  args.set_i32(1, height)
  let held2 = config.as_bitmap_config().as_jobject()
  args.set_obj(2, held2)
  let value = m_bitmap__create_bitmap_int_int_config.invoke_static_obj(args)
  m_bitmap__create_bitmap_int_int_config.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      Bitmap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Bitmap::from_jobject(obj)
  }
}

///|
let m_bitmap__create_bitmap_int_int_config_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"createBitmap", b"(IILandroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Returns a mutable bitmap with the specified width and height.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#createBitmap(int,%20int,%20android.graphics.Bitmap.Config,%20boolean)>
pub fn[T : IsBitmap_Config] Bitmap::create_bitmap_int_int_config_bool(
  width : Int32,
  height : Int32,
  config : T,
  has_alpha : Bool,
) -> Bitmap {
  let args = m_bitmap__create_bitmap_int_int_config_bool.borrow_args(4)
  args.set_i32(0, width)
  args.set_i32(1, height)
  let held2 = config.as_bitmap_config().as_jobject()
  args.set_obj(2, held2)
  args.set_bool(3, has_alpha)
  let value = m_bitmap__create_bitmap_int_int_config_bool.invoke_static_obj(
    args,
  )
  m_bitmap__create_bitmap_int_int_config_bool.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      Bitmap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Bitmap::from_jobject(obj)
  }
}

///|
let m_bitmap__create_bitmap_int_int_config_bool_color_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"createBitmap", b"(IILandroid/graphics/Bitmap$Config;ZLandroid/graphics/ColorSpace;)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Returns a mutable bitmap with the specified width and height.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#createBitmap(int,%20int,%20android.graphics.Bitmap.Config,%20boolean,%20android.graphics.ColorSpace)>
pub fn[T2 : IsBitmap_Config, T4 : IsColorSpace] Bitmap::create_bitmap_int_int_config_bool_color_space(
  width : Int32,
  height : Int32,
  config : T2,
  has_alpha : Bool,
  color_space : T4,
) -> Bitmap {
  let args = m_bitmap__create_bitmap_int_int_config_bool_color_space.borrow_args(
    5,
  )
  args.set_i32(0, width)
  args.set_i32(1, height)
  let held2 = config.as_bitmap_config().as_jobject()
  args.set_obj(2, held2)
  args.set_bool(3, has_alpha)
  let held4 = color_space.as_color_space().as_jobject()
  args.set_obj(4, held4)
  let value = m_bitmap__create_bitmap_int_int_config_bool_color_space.invoke_static_obj(
    args,
  )
  m_bitmap__create_bitmap_int_int_config_bool_color_space.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held4)
  match value {
    None => {
      @JniRuntime.abort_null()
      Bitmap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Bitmap::from_jobject(obj)
  }
}

///|
let m_bitmap__create_bitmap_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"createBitmap", b"(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Returns a bitmap from the specified subset of the source bitmap.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#createBitmap(android.graphics.Bitmap,%20int,%20int,%20int,%20int)>
pub fn[T : IsBitmap] Bitmap::create_bitmap_int_int_int_int(
  source : T,
  x : Int32,
  y : Int32,
  width : Int32,
  height : Int32,
) -> Bitmap {
  let args = m_bitmap__create_bitmap_int_int_int_int.borrow_args(5)
  let held0 = source.as_bitmap().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, x)
  args.set_i32(2, y)
  args.set_i32(3, width)
  args.set_i32(4, height)
  let value = m_bitmap__create_bitmap_int_int_int_int.invoke_static_obj(args)
  m_bitmap__create_bitmap_int_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Bitmap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Bitmap::from_jobject(obj)
  }
}

///|
let m_bitmap__create_bitmap_int_int_int_int_matrix_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"createBitmap", b"(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Returns a bitmap from subset of the source bitmap, transformed by the optional matrix.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#createBitmap(android.graphics.Bitmap,%20int,%20int,%20int,%20int,%20android.graphics.Matrix,%20boolean)>
pub fn[T0 : IsBitmap, T5 : IsMatrix] Bitmap::create_bitmap_int_int_int_int_matrix_bool(
  source : T0,
  x : Int32,
  y : Int32,
  width : Int32,
  height : Int32,
  m : T5?,
  filter : Bool,
) -> Bitmap {
  let args = m_bitmap__create_bitmap_int_int_int_int_matrix_bool.borrow_args(7)
  let held0 = source.as_bitmap().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, x)
  args.set_i32(2, y)
  args.set_i32(3, width)
  args.set_i32(4, height)
  let held5 = match m {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_matrix().as_jobject()
  }
  args.set_obj(5, held5)
  args.set_bool(6, filter)
  let value = m_bitmap__create_bitmap_int_int_int_int_matrix_bool.invoke_static_obj(
    args,
  )
  m_bitmap__create_bitmap_int_int_int_int_matrix_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held5)
  match value {
    None => {
      @JniRuntime.abort_null()
      Bitmap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Bitmap::from_jobject(obj)
  }
}

///|
let m_bitmap__create_bitmap_picture : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"createBitmap", b"(Landroid/graphics/Picture;)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Creates a Bitmap from the given `Picture` source of recorded drawing commands.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#createBitmap(android.graphics.Picture)>
pub fn[T : IsPicture] Bitmap::create_bitmap_picture(
  source : T,
) -> Bitmap raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_bitmap__create_bitmap_picture.invoke_static_obj_obj(
    source.as_picture().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Bitmap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Bitmap::from_jobject(obj)
  }
}

///|
pub fn Bitmap::create_bitmap_picture_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_bitmap__create_bitmap_picture_int_int_config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"createBitmap", b"(Landroid/graphics/Picture;IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Creates a Bitmap from the given `Picture` source of recorded drawing commands.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#createBitmap(android.graphics.Picture,%20int,%20int,%20android.graphics.Bitmap.Config)>
pub fn[T0 : IsPicture, T3 : IsBitmap_Config] Bitmap::create_bitmap_picture_int_int_config(
  source : T0,
  width : Int32,
  height : Int32,
  config : T3,
) -> Bitmap raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_bitmap__create_bitmap_picture_int_int_config.borrow_args(4)
  let held0 = source.as_picture().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, width)
  args.set_i32(2, height)
  let held3 = config.as_bitmap_config().as_jobject()
  args.set_obj(3, held3)
  let value = m_bitmap__create_bitmap_picture_int_int_config.invoke_static_obj(
    args,
  )
  m_bitmap__create_bitmap_picture_int_int_config.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  match value {
    None => {
      @JniRuntime.abort_null()
      Bitmap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Bitmap::from_jobject(obj)
  }
}

///|
pub fn Bitmap::create_bitmap_picture_int_int_config_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_bitmap__create_scaled_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"createScaledBitmap", b"(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Creates a new bitmap, scaled from an existing bitmap, when possible.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#createScaledBitmap(android.graphics.Bitmap,%20int,%20int,%20boolean)>
pub fn[T : IsBitmap] Bitmap::create_scaled_bitmap(
  src : T,
  dst_width : Int32,
  dst_height : Int32,
  filter : Bool,
) -> Bitmap {
  let args = m_bitmap__create_scaled_bitmap.borrow_args(4)
  let held0 = src.as_bitmap().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, dst_width)
  args.set_i32(2, dst_height)
  args.set_bool(3, filter)
  let value = m_bitmap__create_scaled_bitmap.invoke_static_obj(args)
  m_bitmap__create_scaled_bitmap.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Bitmap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Bitmap::from_jobject(obj)
  }
}

///|
let m_bitmap__density : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"getDensity", b"()I", false,
)

///|
/// Returns the density for this bitmap.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#getDensity()>
pub fn Bitmap::density(self : Bitmap) -> Int32 {
  let value = m_bitmap__density.invoke_i32_0(self.0)
  value
}

///|
let m_bitmap__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"describeContents", b"()I", false,
)

///|
/// No special parcel contents.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#describeContents()>
pub fn Bitmap::describe_contents(self : Bitmap) -> Int32 {
  let value = m_bitmap__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_bitmap__erase_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"eraseColor", b"(I)V", false,
)

///|
/// Fills the bitmap's pixels with the specified `Color`.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#eraseColor(int)>
pub fn Bitmap::erase_color(self : Bitmap, c : Int32) -> Unit {
  m_bitmap__erase_color.invoke_void_i32(self.0, c)
}

///|
let m_bitmap__erase_color_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"eraseColor", b"(J)V", false,
)

///|
/// Fills the bitmap's pixels with the specified `ColorLong`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#eraseColor(long)>
pub fn Bitmap::erase_color_long(
  self : Bitmap,
  color : Int64,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_bitmap__erase_color_long.invoke_void_i64(self.0, color)
}

///|
pub fn Bitmap::erase_color_long_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bitmap__extract_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"extractAlpha", b"()Landroid/graphics/Bitmap;", false,
)

///|
/// Returns a new bitmap that captures the alpha values of the original.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#extractAlpha()>
pub fn Bitmap::extract_alpha(self : Bitmap) -> Bitmap {
  let value = m_bitmap__extract_alpha.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Bitmap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Bitmap::from_jobject(obj)
  }
}

///|
let m_bitmap__extract_alpha_paint_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"extractAlpha", b"(Landroid/graphics/Paint;[I)Landroid/graphics/Bitmap;",
  false,
)

///|
/// Returns a new bitmap that captures the alpha values of the original.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#extractAlpha(android.graphics.Paint,%20int[])>
pub fn[T : IsPaint] Bitmap::extract_alpha_paint_array_int(
  self : Bitmap,
  paint : T?,
  offset_xy : @JniRuntime.JIntArray,
) -> Bitmap {
  let held0 = match paint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_paint().as_jobject()
  }
  let value = m_bitmap__extract_alpha_paint_array_int.invoke_obj_obj_obj(
    self.0,
    held0,
    offset_xy.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Bitmap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Bitmap::from_jobject(obj)
  }
}

///|
let m_bitmap__gainmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"getGainmap", b"()Landroid/graphics/Gainmap;", false,
)

///|
/// Returns the gainmap or null if the bitmap doesn't contain a gainmap
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#getGainmap()>
pub fn Bitmap::gainmap(self : Bitmap) -> Gainmap? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_bitmap__gainmap.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Gainmap::from_jobject(obj))
  }
}

///|
pub fn Bitmap::gainmap_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_bitmap__generation_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"getGenerationId", b"()I", false,
)

///|
/// Returns the generation ID of this bitmap.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#getGenerationId()>
pub fn Bitmap::generation_id(self : Bitmap) -> Int32 {
  let value = m_bitmap__generation_id.invoke_i32_0(self.0)
  value
}

///|
let m_bitmap__get_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"getColor", b"(II)Landroid/graphics/Color;", false,
)

///|
/// Returns the `Color` at the specified location.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#getColor(int,%20int)>
pub fn Bitmap::get_color(
  self : Bitmap,
  x : Int32,
  y : Int32,
) -> Color raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bitmap__get_color.invoke_obj_i32_i32(self.0, x, y)
  match value {
    None => {
      @JniRuntime.abort_null()
      Color::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Color::from_jobject(obj)
  }
}

///|
pub fn Bitmap::get_color_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bitmap__get_pixel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"getPixel", b"(II)I", false,
)

///|
/// Returns the `Color` at the specified location.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#getPixel(int,%20int)>
pub fn Bitmap::get_pixel(self : Bitmap, x : Int32, y : Int32) -> Int32 {
  let value = m_bitmap__get_pixel.invoke_i32_i32_i32(self.0, x, y)
  value
}

///|
let m_bitmap__get_pixels : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"getPixels", b"([IIIIIII)V", false,
)

///|
/// Returns in pixels[] a copy of the data in the bitmap.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#getPixels(int[],%20int,%20int,%20int,%20int,%20int,%20int)>
pub fn Bitmap::get_pixels(
  self : Bitmap,
  pixels : @JniRuntime.JIntArray,
  offset : Int32,
  stride : Int32,
  x : Int32,
  y : Int32,
  width : Int32,
  height : Int32,
) -> Unit {
  let args = m_bitmap__get_pixels.borrow_args(7)
  let held0 = pixels.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, stride)
  args.set_i32(3, x)
  args.set_i32(4, y)
  args.set_i32(5, width)
  args.set_i32(6, height)
  m_bitmap__get_pixels.invoke_void(self.0, args)
  m_bitmap__get_pixels.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_bitmap__get_scaled_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"getScaledHeight", b"(Landroid/graphics/Canvas;)I",
  false,
)

///|
/// Convenience for calling `#getScaledHeight(int)` with the target density of the given `Canvas`.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#getScaledHeight(android.graphics.Canvas)>
pub fn[T : IsCanvas] Bitmap::get_scaled_height(
  self : Bitmap,
  canvas : T,
) -> Int32 {
  let value = m_bitmap__get_scaled_height.invoke_i32_obj(
    self.0,
    canvas.as_canvas().as_jobject(),
  )
  value
}

///|
let m_bitmap__get_scaled_height_display_metrics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"getScaledHeight", b"(Landroid/util/DisplayMetrics;)I",
  false,
)

///|
/// Convenience for calling `#getScaledHeight(int)` with the target density of the given `DisplayMetrics`.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#getScaledHeight(android.util.DisplayMetrics)>
pub fn[T : @AndroidUtil.IsDisplayMetrics] Bitmap::get_scaled_height_display_metrics(
  self : Bitmap,
  metrics : T,
) -> Int32 {
  let value = m_bitmap__get_scaled_height_display_metrics.invoke_i32_obj(
    self.0,
    metrics.as_display_metrics().as_jobject(),
  )
  value
}

///|
let m_bitmap__get_scaled_height_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"getScaledHeight", b"(I)I", false,
)

///|
/// Convenience method that returns the height of this bitmap divided by the density scale factor.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#getScaledHeight(int)>
pub fn Bitmap::get_scaled_height_int(
  self : Bitmap,
  target_density : Int32,
) -> Int32 {
  let value = m_bitmap__get_scaled_height_int.invoke_i32_i32(
    self.0,
    target_density,
  )
  value
}

///|
let m_bitmap__get_scaled_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"getScaledWidth", b"(Landroid/graphics/Canvas;)I",
  false,
)

///|
/// Convenience for calling `#getScaledWidth(int)` with the target density of the given `Canvas`.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#getScaledWidth(android.graphics.Canvas)>
pub fn[T : IsCanvas] Bitmap::get_scaled_width(
  self : Bitmap,
  canvas : T,
) -> Int32 {
  let value = m_bitmap__get_scaled_width.invoke_i32_obj(
    self.0,
    canvas.as_canvas().as_jobject(),
  )
  value
}

///|
let m_bitmap__get_scaled_width_display_metrics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"getScaledWidth", b"(Landroid/util/DisplayMetrics;)I",
  false,
)

///|
/// Convenience for calling `#getScaledWidth(int)` with the target density of the given `DisplayMetrics`.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#getScaledWidth(android.util.DisplayMetrics)>
pub fn[T : @AndroidUtil.IsDisplayMetrics] Bitmap::get_scaled_width_display_metrics(
  self : Bitmap,
  metrics : T,
) -> Int32 {
  let value = m_bitmap__get_scaled_width_display_metrics.invoke_i32_obj(
    self.0,
    metrics.as_display_metrics().as_jobject(),
  )
  value
}

///|
let m_bitmap__get_scaled_width_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"getScaledWidth", b"(I)I", false,
)

///|
/// Convenience method that returns the width of this bitmap divided by the density scale factor.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#getScaledWidth(int)>
pub fn Bitmap::get_scaled_width_int(
  self : Bitmap,
  target_density : Int32,
) -> Int32 {
  let value = m_bitmap__get_scaled_width_int.invoke_i32_i32(
    self.0,
    target_density,
  )
  value
}

///|
let m_bitmap__hardware_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"getHardwareBuffer", b"()Landroid/hardware/HardwareBuffer;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#getHardwareBuffer()>
pub fn Bitmap::hardware_buffer(
  self : Bitmap,
) -> @AndroidHardware.HardwareBuffer raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_bitmap__hardware_buffer.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidHardware.HardwareBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidHardware.HardwareBuffer::from_jobject(obj)
  }
}

///|
pub fn Bitmap::hardware_buffer_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_bitmap__has_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"hasAlpha", b"()Z", false,
)

///|
/// Returns true if the bitmap's config supports per-pixel alpha, and if the pixels may contain non-opaque alpha values.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#hasAlpha()>
pub fn Bitmap::has_alpha(self : Bitmap) -> Bool {
  let value = m_bitmap__has_alpha.invoke_bool_0(self.0)
  value
}

///|
let m_bitmap__has_gainmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"hasGainmap", b"()Z", false,
)

///|
/// Returns whether or not this Bitmap contains a Gainmap.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#hasGainmap()>
pub fn Bitmap::has_gainmap(self : Bitmap) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_bitmap__has_gainmap.invoke_bool_0(self.0)
  value
}

///|
pub fn Bitmap::has_gainmap_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_bitmap__has_mip_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"hasMipMap", b"()Z", false,
)

///|
/// Indicates whether the renderer responsible for drawing this bitmap should attempt to use mipmaps when this bitmap is drawn scaled down.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#hasMipMap()>
pub fn Bitmap::has_mip_map(self : Bitmap) -> Bool {
  let value = m_bitmap__has_mip_map.invoke_bool_0(self.0)
  value
}

///|
let m_bitmap__height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"getHeight", b"()I", false,
)

///|
/// Returns the bitmap's height
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#getHeight()>
pub fn Bitmap::height(self : Bitmap) -> Int32 {
  let value = m_bitmap__height.invoke_i32_0(self.0)
  value
}

///|
let m_bitmap__is_mutable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"isMutable", b"()Z", false,
)

///|
/// Returns true if the bitmap is marked as mutable (i.e.&nbsp;can be drawn into)
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#isMutable()>
pub fn Bitmap::is_mutable(self : Bitmap) -> Bool {
  let value = m_bitmap__is_mutable.invoke_bool_0(self.0)
  value
}

///|
let m_bitmap__is_premultiplied : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"isPremultiplied", b"()Z", false,
)

///|
/// Indicates whether pixels stored in this bitmaps are stored pre-multiplied.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#isPremultiplied()>
pub fn Bitmap::is_premultiplied(self : Bitmap) -> Bool {
  let value = m_bitmap__is_premultiplied.invoke_bool_0(self.0)
  value
}

///|
let m_bitmap__is_recycled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"isRecycled", b"()Z", false,
)

///|
/// Returns true if this bitmap has been recycled.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#isRecycled()>
pub fn Bitmap::is_recycled(self : Bitmap) -> Bool {
  let value = m_bitmap__is_recycled.invoke_bool_0(self.0)
  value
}

///|
let m_bitmap__nine_patch_chunk : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"getNinePatchChunk", b"()[B", false,
)

///|
/// Returns an optional array of private data, used by the UI system for some bitmaps.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#getNinePatchChunk()>
pub fn Bitmap::nine_patch_chunk(self : Bitmap) -> @JniRuntime.JByteArray? {
  let value = m_bitmap__nine_patch_chunk.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_bitmap__prepare_to_draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"prepareToDraw", b"()V", false,
)

///|
/// Builds caches associated with the bitmap that are used for drawing it.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#prepareToDraw()>
pub fn Bitmap::prepare_to_draw(self : Bitmap) -> Unit {
  m_bitmap__prepare_to_draw.invoke_void_0(self.0)
}

///|
let m_bitmap__reconfigure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"reconfigure", b"(IILandroid/graphics/Bitmap$Config;)V",
  false,
)

///|
/// Modifies the bitmap to have a specified width, height, and Config}, without affecting the underlying allocation backing the bitmap.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#reconfigure(int,%20int,%20android.graphics.Bitmap.Config)>
pub fn[T : IsBitmap_Config] Bitmap::reconfigure(
  self : Bitmap,
  width : Int32,
  height : Int32,
  config : T,
) -> Unit {
  let args = m_bitmap__reconfigure.borrow_args(3)
  args.set_i32(0, width)
  args.set_i32(1, height)
  let held2 = config.as_bitmap_config().as_jobject()
  args.set_obj(2, held2)
  m_bitmap__reconfigure.invoke_void(self.0, args)
  m_bitmap__reconfigure.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_bitmap__recycle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"recycle", b"()V", false,
)

///|
/// Free the native object associated with this bitmap, and clear the reference to the pixel data.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#recycle()>
pub fn Bitmap::recycle(self : Bitmap) -> Unit {
  m_bitmap__recycle.invoke_void_0(self.0)
}

///|
let m_bitmap__row_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"getRowBytes", b"()I", false,
)

///|
/// Return the number of bytes between rows in the bitmap's pixels.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#getRowBytes()>
pub fn Bitmap::row_bytes(self : Bitmap) -> Int32 {
  let value = m_bitmap__row_bytes.invoke_i32_0(self.0)
  value
}

///|
let m_bitmap__same_as : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"sameAs", b"(Landroid/graphics/Bitmap;)Z", false,
)

///|
/// Given another bitmap, return true if it has the same dimensions, config, and pixel data as this bitmap.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#sameAs(android.graphics.Bitmap)>
pub fn[T : IsBitmap] Bitmap::same_as(self : Bitmap, other : T?) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bitmap().as_jobject()
  }
  let value = m_bitmap__same_as.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_bitmap__set_color_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"setColorSpace", b"(Landroid/graphics/ColorSpace;)V",
  false,
)

///|
/// Modifies the bitmap to have the specified `ColorSpace`, without affecting the underlying allocation backing the bitmap.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#setColorSpace(android.graphics.ColorSpace)>
pub fn[T : IsColorSpace] Bitmap::set_color_space(
  self : Bitmap,
  color_space : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_bitmap__set_color_space.invoke_void_obj(
    self.0,
    color_space.as_color_space().as_jobject(),
  )
}

///|
pub fn Bitmap::set_color_space_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bitmap__set_config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"setConfig", b"(Landroid/graphics/Bitmap$Config;)V",
  false,
)

///|
/// Convenience method for calling `#reconfigure(int, int, Config)` with the current height and width.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#setConfig(android.graphics.Bitmap.Config)>
pub fn[T : IsBitmap_Config] Bitmap::set_config(
  self : Bitmap,
  config : T,
) -> Unit {
  m_bitmap__set_config.invoke_void_obj(
    self.0,
    config.as_bitmap_config().as_jobject(),
  )
}

///|
let m_bitmap__set_density : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"setDensity", b"(I)V", false,
)

///|
/// Specifies the density for this bitmap.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#setDensity(int)>
pub fn Bitmap::set_density(self : Bitmap, density : Int32) -> Unit {
  m_bitmap__set_density.invoke_void_i32(self.0, density)
}

///|
let m_bitmap__set_gainmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"setGainmap", b"(Landroid/graphics/Gainmap;)V", false,
)

///|
/// Sets a gainmap on this bitmap, or removes the gainmap if null
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#setGainmap(android.graphics.Gainmap)>
pub fn[T : IsGainmap] Bitmap::set_gainmap(
  self : Bitmap,
  gainmap : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let held0 = match gainmap {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_gainmap().as_jobject()
  }
  m_bitmap__set_gainmap.invoke_void_obj(self.0, held0)
}

///|
pub fn Bitmap::set_gainmap_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_bitmap__set_has_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"setHasAlpha", b"(Z)V", false,
)

///|
/// Tell the bitmap if all of the pixels are known to be opaque (false) or if some of the pixels may contain non-opaque alpha values (true).
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#setHasAlpha(boolean)>
pub fn Bitmap::set_has_alpha(self : Bitmap, has_alpha : Bool) -> Unit {
  m_bitmap__set_has_alpha.invoke_void_bool(self.0, has_alpha)
}

///|
let m_bitmap__set_has_mip_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"setHasMipMap", b"(Z)V", false,
)

///|
/// Set a hint for the renderer responsible for drawing this bitmap indicating that it should attempt to use mipmaps when this bitmap is drawn scaled down.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#setHasMipMap(boolean)>
pub fn Bitmap::set_has_mip_map(self : Bitmap, has_mip_map : Bool) -> Unit {
  m_bitmap__set_has_mip_map.invoke_void_bool(self.0, has_mip_map)
}

///|
let m_bitmap__set_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"setHeight", b"(I)V", false,
)

///|
/// Convenience method for calling `#reconfigure(int, int, Config)` with the current width and config.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#setHeight(int)>
pub fn Bitmap::set_height(self : Bitmap, height : Int32) -> Unit {
  m_bitmap__set_height.invoke_void_i32(self.0, height)
}

///|
let m_bitmap__set_pixel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"setPixel", b"(III)V", false,
)

///|
/// Write the specified `Color` into the bitmap (assuming it is mutable) at the x,y coordinate.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#setPixel(int,%20int,%20int)>
pub fn Bitmap::set_pixel(
  self : Bitmap,
  x : Int32,
  y : Int32,
  color : Int32,
) -> Unit {
  let args = m_bitmap__set_pixel.borrow_args(3)
  args.set_i32(0, x)
  args.set_i32(1, y)
  args.set_i32(2, color)
  m_bitmap__set_pixel.invoke_void(self.0, args)
  m_bitmap__set_pixel.release_args()
}

///|
let m_bitmap__set_pixels : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"setPixels", b"([IIIIIII)V", false,
)

///|
/// Replace pixels in the bitmap with the colors in the array.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#setPixels(int[],%20int,%20int,%20int,%20int,%20int,%20int)>
pub fn Bitmap::set_pixels(
  self : Bitmap,
  pixels : @JniRuntime.JIntArray,
  offset : Int32,
  stride : Int32,
  x : Int32,
  y : Int32,
  width : Int32,
  height : Int32,
) -> Unit {
  let args = m_bitmap__set_pixels.borrow_args(7)
  let held0 = pixels.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, stride)
  args.set_i32(3, x)
  args.set_i32(4, y)
  args.set_i32(5, width)
  args.set_i32(6, height)
  m_bitmap__set_pixels.invoke_void(self.0, args)
  m_bitmap__set_pixels.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_bitmap__set_premultiplied : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"setPremultiplied", b"(Z)V", false,
)

///|
/// Sets whether the bitmap should treat its data as pre-multiplied.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#setPremultiplied(boolean)>
pub fn Bitmap::set_premultiplied(self : Bitmap, premultiplied : Bool) -> Unit {
  m_bitmap__set_premultiplied.invoke_void_bool(self.0, premultiplied)
}

///|
let m_bitmap__set_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"setWidth", b"(I)V", false,
)

///|
/// Convenience method for calling `#reconfigure(int, int, Config)` with the current height and config.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#setWidth(int)>
pub fn Bitmap::set_width(self : Bitmap, width : Int32) -> Unit {
  m_bitmap__set_width.invoke_void_i32(self.0, width)
}

///|
let m_bitmap__width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"getWidth", b"()I", false,
)

///|
/// Returns the bitmap's width
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#getWidth()>
pub fn Bitmap::width(self : Bitmap) -> Int32 {
  let value = m_bitmap__width.invoke_i32_0(self.0)
  value
}

///|
let m_bitmap__wrap_hardware_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"wrapHardwareBuffer", b"(Landroid/hardware/HardwareBuffer;Landroid/graphics/ColorSpace;)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Create a hardware bitmap backed by a `HardwareBuffer`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#wrapHardwareBuffer(android.hardware.HardwareBuffer,%20android.graphics.ColorSpace)>
pub fn[T0 : @AndroidHardware.IsHardwareBuffer, T1 : IsColorSpace] Bitmap::wrap_hardware_buffer(
  hardware_buffer : T0,
  color_space : T1?,
) -> Bitmap? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_bitmap__wrap_hardware_buffer.borrow_args(2)
  let held0 = hardware_buffer.as_hardware_buffer().as_jobject()
  args.set_obj(0, held0)
  let held1 = match color_space {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_space().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_bitmap__wrap_hardware_buffer.invoke_static_obj(args)
  m_bitmap__wrap_hardware_buffer.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(Bitmap::from_jobject(obj))
  }
}

///|
pub fn Bitmap::wrap_hardware_buffer_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bitmap__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Bitmap", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Write the bitmap and its pixels to the parcel.
/// Docs: <https://developer.android.com/reference/android/graphics/Bitmap#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] Bitmap::write_to_parcel(
  self : Bitmap,
  p : T,
  flags : Int32,
) -> Unit {
  m_bitmap__write_to_parcel.invoke_void_obj_i32(
    self.0,
    p.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] Bitmap::cast(obj : T) -> Bitmap? {
  @JniRuntime.cast(obj.as_jobject())
}
