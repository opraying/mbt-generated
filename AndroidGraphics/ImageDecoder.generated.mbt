///|
/// A class for converting encoded images (like `PNG`, `JPEG`, `WEBP`, `GIF`, or `HEIF`) into `Drawable` or `Bitmap` objects.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder>
/// java: android.graphics.ImageDecoder
pub struct ImageDecoder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ImageDecoder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ImageDecoder with fn from_jobject(obj) {
  ImageDecoder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ImageDecoder with fn static_class_name() {
  Some(b"android/graphics/ImageDecoder")
}

///|
pub impl Eq for ImageDecoder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ImageDecoder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ImageDecoder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ImageDecoder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ImageDecoder with Eq::{equal, not_equal}

///|
pub extend ImageDecoder with Hash::{hash_combine, hash}

///|
pub extend ImageDecoder with Show::{output, to_string}

///|
pub impl @debug.Debug for ImageDecoder with fn to_repr(self) {
  @debug.Repr::opaque_("ImageDecoder", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ImageDecoder with @debug.Debug::{to_repr}

///|
pub(open) trait IsImageDecoder {
  fn as_image_decoder(Self) -> ImageDecoder
}

///|
pub impl IsImageDecoder for ImageDecoder with fn as_image_decoder(self) {
  self
}

///|
pub extend ImageDecoder with IsImageDecoder::{as_image_decoder}

///|
pub impl @JavaLang.IsAutoCloseable for ImageDecoder with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend ImageDecoder with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for ImageDecoder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ImageDecoder with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder#ALLOCATOR_DEFAULT>
pub const ImageDecoder_ALLOCATOR_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder#ALLOCATOR_HARDWARE>
pub const ImageDecoder_ALLOCATOR_HARDWARE : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder#ALLOCATOR_SHARED_MEMORY>
pub const ImageDecoder_ALLOCATOR_SHARED_MEMORY : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder#ALLOCATOR_SOFTWARE>
pub const ImageDecoder_ALLOCATOR_SOFTWARE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder#MEMORY_POLICY_DEFAULT>
pub const ImageDecoder_MEMORY_POLICY_DEFAULT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder#MEMORY_POLICY_LOW_RAM>
pub const ImageDecoder_MEMORY_POLICY_LOW_RAM : Int32 = 0

///|
let m_image_decoder__allocator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ImageDecoder", b"getAllocator", b"()I", false,
)

///|
/// Return the allocator for the pixel memory.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder#getAllocator()>
pub fn ImageDecoder::allocator(
  self : ImageDecoder,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_image_decoder__allocator.invoke_i32_0(self.0)
  value
}

///|
pub fn ImageDecoder::allocator_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_image_decoder__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ImageDecoder", b"close", b"()V", false,
)

///|
/// Closes this resource, relinquishing any underlying resources.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder#close()>
pub fn ImageDecoder::close(
  self : ImageDecoder,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_image_decoder__close.invoke_void_0(self.0)
}

///|
pub fn ImageDecoder::close_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_image_decoder__create_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ImageDecoder", b"createSource", b"(Ljava/io/File;)Landroid/graphics/ImageDecoder$Source;",
  true,
)

///|
/// Create a new `Source Source` from a `java.io.File`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder#createSource(java.io.File)>
pub fn[T : @JavaIo.IsFile] ImageDecoder::create_source(
  file : T,
) -> ImageDecoder_Source raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_image_decoder__create_source.invoke_static_obj_obj(
    file.as_file().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ImageDecoder_Source::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ImageDecoder_Source::from_jobject(obj)
  }
}

///|
pub fn ImageDecoder::create_source_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_image_decoder__create_source_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ImageDecoder", b"createSource", b"([B)Landroid/graphics/ImageDecoder$Source;",
  true,
)

///|
/// Create a new `Source Source` from a byte array.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder#createSource(byte[])>
pub fn ImageDecoder::create_source_array_byte(
  data : @JniRuntime.JByteArray,
) -> ImageDecoder_Source raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_image_decoder__create_source_array_byte.invoke_static_obj_obj(
    data.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ImageDecoder_Source::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ImageDecoder_Source::from_jobject(obj)
  }
}

///|
pub fn ImageDecoder::create_source_array_byte_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_image_decoder__create_source_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ImageDecoder", b"createSource", b"([BII)Landroid/graphics/ImageDecoder$Source;",
  true,
)

///|
/// Create a new `Source Source` from a byte array.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder#createSource(byte[],%20int,%20int)>
pub fn ImageDecoder::create_source_array_byte_int_int(
  data : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
) -> ImageDecoder_Source raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_image_decoder__create_source_array_byte_int_int.borrow_args(3)
  let held0 = data.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let value = m_image_decoder__create_source_array_byte_int_int.invoke_static_obj(
    args,
  )
  m_image_decoder__create_source_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ImageDecoder_Source::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ImageDecoder_Source::from_jobject(obj)
  }
}

///|
pub fn ImageDecoder::create_source_array_byte_int_int_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_image_decoder__create_source_asset_manager_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ImageDecoder", b"createSource", b"(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/ImageDecoder$Source;",
  true,
)

///|
/// Create a new `Source Source` from a file in the "assets" directory.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder#createSource(android.content.res.AssetManager,%20java.lang.String)>
pub fn[T : @AndroidContentRes.IsAssetManager] ImageDecoder::create_source_asset_manager_string(
  assets : T,
  file_name : String,
) -> ImageDecoder_Source raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_image_decoder__create_source_asset_manager_string.borrow_args(2)
  let held0 = assets.as_asset_manager().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, file_name)
  let value = m_image_decoder__create_source_asset_manager_string.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_image_decoder__create_source_asset_manager_string.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ImageDecoder_Source::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ImageDecoder_Source::from_jobject(obj)
  }
}

///|
pub fn ImageDecoder::create_source_asset_manager_string_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_image_decoder__create_source_byte_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ImageDecoder", b"createSource", b"(Ljava/nio/ByteBuffer;)Landroid/graphics/ImageDecoder$Source;",
  true,
)

///|
/// Create a new `Source Source` from a `java.nio.ByteBuffer`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder#createSource(java.nio.ByteBuffer)>
pub fn[T : @JavaNio.IsByteBuffer] ImageDecoder::create_source_byte_buffer(
  buffer : T,
) -> ImageDecoder_Source raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_image_decoder__create_source_byte_buffer.invoke_static_obj_obj(
    buffer.as_byte_buffer().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ImageDecoder_Source::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ImageDecoder_Source::from_jobject(obj)
  }
}

///|
pub fn ImageDecoder::create_source_byte_buffer_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_image_decoder__create_source_callable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ImageDecoder", b"createSource", b"(Ljava/util/concurrent/Callable;)Landroid/graphics/ImageDecoder$Source;",
  true,
)

///|
/// Create a new `Source Source` from a `Callable` that returns a new `AssetFileDescriptor` for each request.
/// signature: (Ljava/util/concurrent/Callable<Landroid/content/res/AssetFileDescriptor;>;)Landroid/graphics/ImageDecoder$Source;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder#createSource(java.util.concurrent.Callable)>
pub fn[T : @JavaUtilConcurrent.IsCallable] ImageDecoder::create_source_callable(
  callable : T,
) -> ImageDecoder_Source raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_image_decoder__create_source_callable.invoke_static_obj_obj(
    callable.as_callable().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ImageDecoder_Source::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ImageDecoder_Source::from_jobject(obj)
  }
}

///|
pub fn ImageDecoder::create_source_callable_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_image_decoder__create_source_content_resolver_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ImageDecoder", b"createSource", b"(Landroid/content/ContentResolver;Landroid/net/Uri;)Landroid/graphics/ImageDecoder$Source;",
  true,
)

///|
/// Create a new `Source Source` from a `android.net.Uri`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder#createSource(android.content.ContentResolver,%20android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] ImageDecoder::create_source_content_resolver_uri(
  cr : @JniRuntime.JObject,
  uri : T,
) -> ImageDecoder_Source raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_image_decoder__create_source_content_resolver_uri.borrow_args(2)
  let held0 = cr.as_jobject()
  args.set_obj(0, held0)
  let held1 = uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  let value = m_image_decoder__create_source_content_resolver_uri.invoke_static_obj(
    args,
  )
  m_image_decoder__create_source_content_resolver_uri.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ImageDecoder_Source::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ImageDecoder_Source::from_jobject(obj)
  }
}

///|
pub fn ImageDecoder::create_source_content_resolver_uri_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_image_decoder__create_source_resources_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ImageDecoder", b"createSource", b"(Landroid/content/res/Resources;I)Landroid/graphics/ImageDecoder$Source;",
  true,
)

///|
/// Create a new `Source Source` from a resource.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder#createSource(android.content.res.Resources,%20int)>
pub fn[T : @AndroidContentRes.IsResources] ImageDecoder::create_source_resources_int(
  res : T,
  res_id : Int32,
) -> ImageDecoder_Source raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_image_decoder__create_source_resources_int.borrow_args(2)
  let held0 = res.as_resources().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, res_id)
  let value = m_image_decoder__create_source_resources_int.invoke_static_obj(
    args,
  )
  m_image_decoder__create_source_resources_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ImageDecoder_Source::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ImageDecoder_Source::from_jobject(obj)
  }
}

///|
pub fn ImageDecoder::create_source_resources_int_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_image_decoder__crop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ImageDecoder", b"getCrop", b"()Landroid/graphics/Rect;", false,
)

///|
/// Return the cropping rectangle, if set.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder#getCrop()>
pub fn ImageDecoder::crop(
  self : ImageDecoder,
) -> Rect? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_image_decoder__crop.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Rect::from_jobject(obj))
  }
}

///|
pub fn ImageDecoder::crop_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_image_decoder__decode_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ImageDecoder", b"decodeBitmap", b"(Landroid/graphics/ImageDecoder$Source;)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Create a `Bitmap` from a `Source`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder#decodeBitmap(android.graphics.ImageDecoder.Source)>
pub fn[T : IsImageDecoder_Source] ImageDecoder::decode_bitmap(
  src : T,
) -> Bitmap raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_image_decoder__decode_bitmap.invoke_static_obj_obj(
    src.as_image_decoder_source().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      Bitmap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Bitmap::from_jobject(obj)
  }
}

///|
pub fn ImageDecoder::decode_bitmap_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_image_decoder__decode_bitmap_on_header_decoded_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ImageDecoder", b"decodeBitmap", b"(Landroid/graphics/ImageDecoder$Source;Landroid/graphics/ImageDecoder$OnHeaderDecodedListener;)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Create a `Bitmap` from a `Source`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder#decodeBitmap(android.graphics.ImageDecoder.Source,%20android.graphics.ImageDecoder.OnHeaderDecodedListener)>
pub fn[T0 : IsImageDecoder_Source, T1 : IsImageDecoder_OnHeaderDecodedListener] ImageDecoder::decode_bitmap_on_header_decoded_listener(
  src : T0,
  listener : T1,
) -> Bitmap raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_image_decoder__decode_bitmap_on_header_decoded_listener.borrow_args(
    2,
  )
  let held0 = src.as_image_decoder_source().as_jobject()
  args.set_obj(0, held0)
  let held1 = listener
    .as_image_decoder_on_header_decoded_listener()
    .as_jobject()
  args.set_obj(1, held1)
  let value = m_image_decoder__decode_bitmap_on_header_decoded_listener.invoke_static_obj(
    args,
  )
  m_image_decoder__decode_bitmap_on_header_decoded_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      Bitmap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Bitmap::from_jobject(obj)
  }
}

///|
pub fn ImageDecoder::decode_bitmap_on_header_decoded_listener_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_image_decoder__decode_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ImageDecoder", b"decodeDrawable", b"(Landroid/graphics/ImageDecoder$Source;)Landroid/graphics/drawable/Drawable;",
  true,
)

///|
/// Create a `Drawable` from a `Source`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder#decodeDrawable(android.graphics.ImageDecoder.Source)>
pub fn[T : IsImageDecoder_Source] ImageDecoder::decode_drawable(
  src : T,
) -> @JniRuntime.JObject raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_image_decoder__decode_drawable.invoke_static_obj_obj(
    src.as_image_decoder_source().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObject::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObject::from_jobject(obj)
  }
}

///|
pub fn ImageDecoder::decode_drawable_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_image_decoder__decode_drawable_on_header_decoded_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ImageDecoder", b"decodeDrawable", b"(Landroid/graphics/ImageDecoder$Source;Landroid/graphics/ImageDecoder$OnHeaderDecodedListener;)Landroid/graphics/drawable/Drawable;",
  true,
)

///|
/// Create a `Drawable` from a `Source`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder#decodeDrawable(android.graphics.ImageDecoder.Source,%20android.graphics.ImageDecoder.OnHeaderDecodedListener)>
pub fn[T0 : IsImageDecoder_Source, T1 : IsImageDecoder_OnHeaderDecodedListener] ImageDecoder::decode_drawable_on_header_decoded_listener(
  src : T0,
  listener : T1,
) -> @JniRuntime.JObject raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_image_decoder__decode_drawable_on_header_decoded_listener.borrow_args(
    2,
  )
  let held0 = src.as_image_decoder_source().as_jobject()
  args.set_obj(0, held0)
  let held1 = listener
    .as_image_decoder_on_header_decoded_listener()
    .as_jobject()
  args.set_obj(1, held1)
  let value = m_image_decoder__decode_drawable_on_header_decoded_listener.invoke_static_obj(
    args,
  )
  m_image_decoder__decode_drawable_on_header_decoded_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObject::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObject::from_jobject(obj)
  }
}

///|
pub fn ImageDecoder::decode_drawable_on_header_decoded_listener_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_image_decoder__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ImageDecoder", b"finalize", b"()V", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder#finalize()>
pub fn ImageDecoder::finalize(
  self : ImageDecoder,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_image_decoder__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
pub fn ImageDecoder::finalize_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_image_decoder__is_decode_as_alpha_mask_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ImageDecoder", b"isDecodeAsAlphaMaskEnabled", b"()Z", false,
)

///|
/// Return whether to treat single channel input as alpha.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder#isDecodeAsAlphaMaskEnabled()>
pub fn ImageDecoder::is_decode_as_alpha_mask_enabled(
  self : ImageDecoder,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_image_decoder__is_decode_as_alpha_mask_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn ImageDecoder::is_decode_as_alpha_mask_enabled_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_image_decoder__is_mime_type_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ImageDecoder", b"isMimeTypeSupported", b"(Ljava/lang/String;)Z",
  true,
)

///|
/// Return if the given MIME type is a supported file format that can be decoded by this class.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder#isMimeTypeSupported(java.lang.String)>
pub fn ImageDecoder::is_mime_type_supported(
  mime_type : String,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_image_decoder__is_mime_type_supported.borrow_args(1)
  args.set_string(0, mime_type)
  let value = m_image_decoder__is_mime_type_supported.invoke_static_bool(args)
  args.drop_locals()
  m_image_decoder__is_mime_type_supported.release_args()
  value
}

///|
pub fn ImageDecoder::is_mime_type_supported_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_image_decoder__is_mutable_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ImageDecoder", b"isMutableRequired", b"()Z", false,
)

///|
/// Return whether the decoded `Bitmap` will be mutable.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder#isMutableRequired()>
pub fn ImageDecoder::is_mutable_required(
  self : ImageDecoder,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_image_decoder__is_mutable_required.invoke_bool_0(self.0)
  value
}

///|
pub fn ImageDecoder::is_mutable_required_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_image_decoder__is_unpremultiplied_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ImageDecoder", b"isUnpremultipliedRequired", b"()Z", false,
)

///|
/// Return whether the `Bitmap` will have unpremultiplied pixels.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder#isUnpremultipliedRequired()>
pub fn ImageDecoder::is_unpremultiplied_required(
  self : ImageDecoder,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_image_decoder__is_unpremultiplied_required.invoke_bool_0(self.0)
  value
}

///|
pub fn ImageDecoder::is_unpremultiplied_required_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_image_decoder__memory_size_policy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ImageDecoder", b"getMemorySizePolicy", b"()I", false,
)

///|
/// Retrieve the memory policy for the decoded `Bitmap`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder#getMemorySizePolicy()>
pub fn ImageDecoder::memory_size_policy(
  self : ImageDecoder,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_image_decoder__memory_size_policy.invoke_i32_0(self.0)
  value
}

///|
pub fn ImageDecoder::memory_size_policy_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_image_decoder__on_partial_image_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ImageDecoder", b"getOnPartialImageListener", b"()Landroid/graphics/ImageDecoder$OnPartialImageListener;",
  false,
)

///|
/// Return the `OnPartialImageListener OnPartialImageListener` currently set.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder#getOnPartialImageListener()>
pub fn ImageDecoder::on_partial_image_listener(
  self : ImageDecoder,
) -> ImageDecoder_OnPartialImageListener? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_image_decoder__on_partial_image_listener.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ImageDecoder_OnPartialImageListener::from_jobject(obj))
  }
}

///|
pub fn ImageDecoder::on_partial_image_listener_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_image_decoder__post_processor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ImageDecoder", b"getPostProcessor", b"()Landroid/graphics/PostProcessor;",
  false,
)

///|
/// Return the `PostProcessor` currently set.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder#getPostProcessor()>
pub fn ImageDecoder::post_processor(
  self : ImageDecoder,
) -> PostProcessor? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_image_decoder__post_processor.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(PostProcessor::from_jobject(obj))
  }
}

///|
pub fn ImageDecoder::post_processor_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_image_decoder__set_allocator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ImageDecoder", b"setAllocator", b"(I)V", false,
)

///|
/// Choose the backing for the pixel memory.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder#setAllocator(int)>
pub fn ImageDecoder::set_allocator(
  self : ImageDecoder,
  allocator : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_image_decoder__set_allocator.invoke_void_i32(self.0, allocator)
}

///|
pub fn ImageDecoder::set_allocator_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_image_decoder__set_crop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ImageDecoder", b"setCrop", b"(Landroid/graphics/Rect;)V", false,
)

///|
/// Crop the output to `subset` of the (possibly) scaled image.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder#setCrop(android.graphics.Rect)>
pub fn[T : IsRect] ImageDecoder::set_crop(
  self : ImageDecoder,
  subset : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let held0 = match subset {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect().as_jobject()
  }
  m_image_decoder__set_crop.invoke_void_obj(self.0, held0)
}

///|
pub fn ImageDecoder::set_crop_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_image_decoder__set_decode_as_alpha_mask_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ImageDecoder", b"setDecodeAsAlphaMaskEnabled", b"(Z)V", false,
)

///|
/// Specify whether to potentially treat the output as an alpha mask.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder#setDecodeAsAlphaMaskEnabled(boolean)>
pub fn ImageDecoder::set_decode_as_alpha_mask_enabled(
  self : ImageDecoder,
  enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_image_decoder__set_decode_as_alpha_mask_enabled.invoke_void_bool(
    self.0,
    enabled,
  )
}

///|
pub fn ImageDecoder::set_decode_as_alpha_mask_enabled_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_image_decoder__set_memory_size_policy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ImageDecoder", b"setMemorySizePolicy", b"(I)V", false,
)

///|
/// Specify the memory policy for the decoded `Bitmap`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder#setMemorySizePolicy(int)>
pub fn ImageDecoder::set_memory_size_policy(
  self : ImageDecoder,
  policy : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_image_decoder__set_memory_size_policy.invoke_void_i32(self.0, policy)
}

///|
pub fn ImageDecoder::set_memory_size_policy_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_image_decoder__set_mutable_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ImageDecoder", b"setMutableRequired", b"(Z)V", false,
)

///|
/// Specify whether the `Bitmap` should be mutable.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder#setMutableRequired(boolean)>
pub fn ImageDecoder::set_mutable_required(
  self : ImageDecoder,
  mutable : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_image_decoder__set_mutable_required.invoke_void_bool(self.0, mutable)
}

///|
pub fn ImageDecoder::set_mutable_required_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_image_decoder__set_on_partial_image_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ImageDecoder", b"setOnPartialImageListener", b"(Landroid/graphics/ImageDecoder$OnPartialImageListener;)V",
  false,
)

///|
/// Set (replace) the `OnPartialImageListener` on this object.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder#setOnPartialImageListener(android.graphics.ImageDecoder.OnPartialImageListener)>
pub fn[T : IsImageDecoder_OnPartialImageListener] ImageDecoder::set_on_partial_image_listener(
  self : ImageDecoder,
  listener : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let held0 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_image_decoder_on_partial_image_listener().as_jobject()
  }
  m_image_decoder__set_on_partial_image_listener.invoke_void_obj(self.0, held0)
}

///|
pub fn ImageDecoder::set_on_partial_image_listener_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_image_decoder__set_post_processor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ImageDecoder", b"setPostProcessor", b"(Landroid/graphics/PostProcessor;)V",
  false,
)

///|
/// Modify the image after decoding and scaling.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder#setPostProcessor(android.graphics.PostProcessor)>
pub fn[T : IsPostProcessor] ImageDecoder::set_post_processor(
  self : ImageDecoder,
  post_processor : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let held0 = match post_processor {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_post_processor().as_jobject()
  }
  m_image_decoder__set_post_processor.invoke_void_obj(self.0, held0)
}

///|
pub fn ImageDecoder::set_post_processor_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_image_decoder__set_target_color_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ImageDecoder", b"setTargetColorSpace", b"(Landroid/graphics/ColorSpace;)V",
  false,
)

///|
/// Specify the desired `ColorSpace` for the output.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder#setTargetColorSpace(android.graphics.ColorSpace)>
pub fn[T : IsColorSpace] ImageDecoder::set_target_color_space(
  self : ImageDecoder,
  color_space : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_image_decoder__set_target_color_space.invoke_void_obj(
    self.0,
    color_space.as_color_space().as_jobject(),
  )
}

///|
pub fn ImageDecoder::set_target_color_space_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_image_decoder__set_target_sample_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ImageDecoder", b"setTargetSampleSize", b"(I)V", false,
)

///|
/// Set the target size with a sampleSize.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder#setTargetSampleSize(int)>
pub fn ImageDecoder::set_target_sample_size(
  self : ImageDecoder,
  sample_size : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_image_decoder__set_target_sample_size.invoke_void_i32(self.0, sample_size)
}

///|
pub fn ImageDecoder::set_target_sample_size_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_image_decoder__set_target_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ImageDecoder", b"setTargetSize", b"(II)V", false,
)

///|
/// Specify the size of the output `Drawable` or `Bitmap`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder#setTargetSize(int,%20int)>
pub fn ImageDecoder::set_target_size(
  self : ImageDecoder,
  width : Int32,
  height : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_image_decoder__set_target_size.invoke_void_i32_i32(self.0, width, height)
}

///|
pub fn ImageDecoder::set_target_size_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_image_decoder__set_unpremultiplied_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ImageDecoder", b"setUnpremultipliedRequired", b"(Z)V", false,
)

///|
/// Specify whether the `Bitmap` should have unpremultiplied pixels.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ImageDecoder#setUnpremultipliedRequired(boolean)>
pub fn ImageDecoder::set_unpremultiplied_required(
  self : ImageDecoder,
  unpremultiplied_required : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_image_decoder__set_unpremultiplied_required.invoke_void_bool(
    self.0,
    unpremultiplied_required,
  )
}

///|
pub fn ImageDecoder::set_unpremultiplied_required_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] ImageDecoder::cast(obj : T) -> ImageDecoder? {
  @JniRuntime.cast(obj.as_jobject())
}
