///|
/// BitmapRegionDecoder can be used to decode a rectangle region from an image.
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapRegionDecoder>
/// java: android.graphics.BitmapRegionDecoder
pub struct BitmapRegionDecoder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BitmapRegionDecoder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BitmapRegionDecoder with fn from_jobject(
  obj,
) {
  BitmapRegionDecoder(obj)
}

///|
pub impl @JniRuntime.JavaObject for BitmapRegionDecoder with fn static_class_name() {
  Some(b"android/graphics/BitmapRegionDecoder")
}

///|
pub impl Eq for BitmapRegionDecoder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BitmapRegionDecoder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BitmapRegionDecoder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BitmapRegionDecoder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BitmapRegionDecoder with Eq::{equal, not_equal}

///|
pub extend BitmapRegionDecoder with Hash::{hash_combine, hash}

///|
pub extend BitmapRegionDecoder with Show::{output, to_string}

///|
pub impl @debug.Debug for BitmapRegionDecoder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BitmapRegionDecoder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BitmapRegionDecoder with @debug.Debug::{to_repr}

///|
pub(open) trait IsBitmapRegionDecoder {
  fn as_bitmap_region_decoder(Self) -> BitmapRegionDecoder
}

///|
pub impl IsBitmapRegionDecoder for BitmapRegionDecoder with fn as_bitmap_region_decoder(
  self,
) {
  self
}

///|
pub extend BitmapRegionDecoder with IsBitmapRegionDecoder::{
  as_bitmap_region_decoder,
}

///|
pub impl @JavaLang.IsObject for BitmapRegionDecoder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BitmapRegionDecoder with @JavaLang.IsObject::{as_object}

///|
let m_bitmap_region_decoder__decode_region : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/BitmapRegionDecoder", b"decodeRegion", b"(Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;",
  false,
)

///|
/// Decodes a rectangle region in the image specified by rect.
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapRegionDecoder#decodeRegion(android.graphics.Rect,%20android.graphics.BitmapFactory.Options)>
pub fn[T0 : IsRect, T1 : IsBitmapFactory_Options] BitmapRegionDecoder::decode_region(
  self : BitmapRegionDecoder,
  rect : T0,
  options : T1,
) -> Bitmap? {
  let value = m_bitmap_region_decoder__decode_region.invoke_obj_obj_obj(
    self.0,
    rect.as_rect().as_jobject(),
    options.as_bitmap_factory_options().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Bitmap::from_jobject(obj))
  }
}

///|
let m_bitmap_region_decoder__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/BitmapRegionDecoder", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapRegionDecoder#finalize()>
pub fn BitmapRegionDecoder::finalize(
  self : BitmapRegionDecoder,
) -> Unit raise @JniRuntime.JniError {
  m_bitmap_region_decoder__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_bitmap_region_decoder__height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/BitmapRegionDecoder", b"getHeight", b"()I", false,
)

///|
/// Returns the original image's height
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapRegionDecoder#getHeight()>
pub fn BitmapRegionDecoder::height(self : BitmapRegionDecoder) -> Int32 {
  let value = m_bitmap_region_decoder__height.invoke_i32_0(self.0)
  value
}

///|
let m_bitmap_region_decoder__is_recycled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/BitmapRegionDecoder", b"isRecycled", b"()Z", false,
)

///|
/// Returns true if this region decoder has been recycled.
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapRegionDecoder#isRecycled()>
pub fn BitmapRegionDecoder::is_recycled(self : BitmapRegionDecoder) -> Bool {
  let value = m_bitmap_region_decoder__is_recycled.invoke_bool_0(self.0)
  value
}

///|
let m_bitmap_region_decoder__new_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/BitmapRegionDecoder", b"newInstance", b"(Ljava/io/FileDescriptor;Z)Landroid/graphics/BitmapRegionDecoder;",
  true,
)

///|
/// Create a BitmapRegionDecoder from the file descriptor.
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapRegionDecoder#newInstance(java.io.FileDescriptor,%20boolean)>
pub fn[T : @JavaIo.IsFileDescriptor] BitmapRegionDecoder::new_instance(
  fd : T,
  is_shareable : Bool,
) -> BitmapRegionDecoder raise @JniRuntime.JniError {
  let args = m_bitmap_region_decoder__new_instance.borrow_args(2)
  let held0 = fd.as_file_descriptor().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, is_shareable)
  let value = m_bitmap_region_decoder__new_instance.invoke_static_obj(args)
  m_bitmap_region_decoder__new_instance.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      BitmapRegionDecoder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BitmapRegionDecoder::from_jobject(obj)
  }
}

///|
let m_bitmap_region_decoder__new_instance_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/BitmapRegionDecoder", b"newInstance", b"([BII)Landroid/graphics/BitmapRegionDecoder;",
  true,
)

///|
/// Create a BitmapRegionDecoder from the specified byte array.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapRegionDecoder#newInstance(byte[],%20int,%20int)>
pub fn BitmapRegionDecoder::new_instance_array_byte_int_int(
  data : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
) -> BitmapRegionDecoder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_bitmap_region_decoder__new_instance_array_byte_int_int.borrow_args(
    3,
  )
  let held0 = data.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let value = m_bitmap_region_decoder__new_instance_array_byte_int_int.invoke_static_obj(
    args,
  )
  m_bitmap_region_decoder__new_instance_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      BitmapRegionDecoder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BitmapRegionDecoder::from_jobject(obj)
  }
}

///|
pub fn BitmapRegionDecoder::new_instance_array_byte_int_int_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_bitmap_region_decoder__new_instance_array_byte_int_int_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/BitmapRegionDecoder", b"newInstance", b"([BIIZ)Landroid/graphics/BitmapRegionDecoder;",
  true,
)

///|
/// Create a BitmapRegionDecoder from the specified byte array.
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapRegionDecoder#newInstance(byte[],%20int,%20int,%20boolean)>
pub fn BitmapRegionDecoder::new_instance_array_byte_int_int_bool(
  data : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
  is_shareable : Bool,
) -> BitmapRegionDecoder raise @JniRuntime.JniError {
  let args = m_bitmap_region_decoder__new_instance_array_byte_int_int_bool.borrow_args(
    4,
  )
  let held0 = data.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  args.set_bool(3, is_shareable)
  let value = m_bitmap_region_decoder__new_instance_array_byte_int_int_bool.invoke_static_obj(
    args,
  )
  m_bitmap_region_decoder__new_instance_array_byte_int_int_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      BitmapRegionDecoder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BitmapRegionDecoder::from_jobject(obj)
  }
}

///|
let m_bitmap_region_decoder__new_instance_input_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/BitmapRegionDecoder", b"newInstance", b"(Ljava/io/InputStream;)Landroid/graphics/BitmapRegionDecoder;",
  true,
)

///|
/// Create a BitmapRegionDecoder from an input stream.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapRegionDecoder#newInstance(java.io.InputStream)>
pub fn[T : @JavaIo.IsInputStream] BitmapRegionDecoder::new_instance_input_stream(
  is_ : T,
) -> BitmapRegionDecoder? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_bitmap_region_decoder__new_instance_input_stream.invoke_static_obj_obj(
    is_.as_input_stream().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(BitmapRegionDecoder::from_jobject(obj))
  }
}

///|
pub fn BitmapRegionDecoder::new_instance_input_stream_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_bitmap_region_decoder__new_instance_input_stream_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/BitmapRegionDecoder", b"newInstance", b"(Ljava/io/InputStream;Z)Landroid/graphics/BitmapRegionDecoder;",
  true,
)

///|
/// Create a BitmapRegionDecoder from an input stream.
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapRegionDecoder#newInstance(java.io.InputStream,%20boolean)>
pub fn[T : @JavaIo.IsInputStream] BitmapRegionDecoder::new_instance_input_stream_bool(
  is_ : T,
  is_shareable : Bool,
) -> BitmapRegionDecoder? raise @JniRuntime.JniError {
  let args = m_bitmap_region_decoder__new_instance_input_stream_bool.borrow_args(
    2,
  )
  let held0 = is_.as_input_stream().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, is_shareable)
  let value = m_bitmap_region_decoder__new_instance_input_stream_bool.invoke_static_obj(
    args,
  )
  m_bitmap_region_decoder__new_instance_input_stream_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(BitmapRegionDecoder::from_jobject(obj))
  }
}

///|
let m_bitmap_region_decoder__new_instance_parcel_file_descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/BitmapRegionDecoder", b"newInstance", b"(Landroid/os/ParcelFileDescriptor;)Landroid/graphics/BitmapRegionDecoder;",
  true,
)

///|
/// Create a BitmapRegionDecoder from the file descriptor.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapRegionDecoder#newInstance(android.os.ParcelFileDescriptor)>
pub fn[T : @AndroidOs.IsParcelFileDescriptor] BitmapRegionDecoder::new_instance_parcel_file_descriptor(
  pfd : T,
) -> BitmapRegionDecoder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_bitmap_region_decoder__new_instance_parcel_file_descriptor.invoke_static_obj_obj(
    pfd.as_parcel_file_descriptor().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      BitmapRegionDecoder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BitmapRegionDecoder::from_jobject(obj)
  }
}

///|
pub fn BitmapRegionDecoder::new_instance_parcel_file_descriptor_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_bitmap_region_decoder__new_instance_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/BitmapRegionDecoder", b"newInstance", b"(Ljava/lang/String;)Landroid/graphics/BitmapRegionDecoder;",
  true,
)

///|
/// Create a BitmapRegionDecoder from a file path.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapRegionDecoder#newInstance(java.lang.String)>
pub fn BitmapRegionDecoder::new_instance_string(
  path_name : String,
) -> BitmapRegionDecoder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_bitmap_region_decoder__new_instance_string.borrow_args(1)
  args.set_string(0, path_name)
  let value = m_bitmap_region_decoder__new_instance_string.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_bitmap_region_decoder__new_instance_string.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      BitmapRegionDecoder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BitmapRegionDecoder::from_jobject(obj)
  }
}

///|
pub fn BitmapRegionDecoder::new_instance_string_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_bitmap_region_decoder__new_instance_string_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/BitmapRegionDecoder", b"newInstance", b"(Ljava/lang/String;Z)Landroid/graphics/BitmapRegionDecoder;",
  true,
)

///|
/// Create a BitmapRegionDecoder from a file path.
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapRegionDecoder#newInstance(java.lang.String,%20boolean)>
pub fn BitmapRegionDecoder::new_instance_string_bool(
  path_name : String,
  is_shareable : Bool,
) -> BitmapRegionDecoder raise @JniRuntime.JniError {
  let args = m_bitmap_region_decoder__new_instance_string_bool.borrow_args(2)
  args.set_string(0, path_name)
  args.set_bool(1, is_shareable)
  let value = m_bitmap_region_decoder__new_instance_string_bool.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_bitmap_region_decoder__new_instance_string_bool.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      BitmapRegionDecoder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BitmapRegionDecoder::from_jobject(obj)
  }
}

///|
let m_bitmap_region_decoder__recycle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/BitmapRegionDecoder", b"recycle", b"()V", false,
)

///|
/// Frees up the memory associated with this region decoder, and mark the region decoder as "dead", meaning it will throw an exception if decodeRegion(), getWidth() or getHeight() is called.
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapRegionDecoder#recycle()>
pub fn BitmapRegionDecoder::recycle(self : BitmapRegionDecoder) -> Unit {
  m_bitmap_region_decoder__recycle.invoke_void_0(self.0)
}

///|
let m_bitmap_region_decoder__width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/BitmapRegionDecoder", b"getWidth", b"()I", false,
)

///|
/// Returns the original image's width
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapRegionDecoder#getWidth()>
pub fn BitmapRegionDecoder::width(self : BitmapRegionDecoder) -> Int32 {
  let value = m_bitmap_region_decoder__width.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] BitmapRegionDecoder::cast(
  obj : T,
) -> BitmapRegionDecoder? {
  @JniRuntime.cast(obj.as_jobject())
}
