///|
/// Utility methods for TypefaceCompat.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatUtil>
/// java: androidx.core.graphics.TypefaceCompatUtil
pub struct TypefaceCompatUtil(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TypefaceCompatUtil with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TypefaceCompatUtil with fn from_jobject(obj) {
  TypefaceCompatUtil(obj)
}

///|
pub impl @JniRuntime.JavaObject for TypefaceCompatUtil with fn static_class_name() {
  Some(b"androidx/core/graphics/TypefaceCompatUtil")
}

///|
pub impl Eq for TypefaceCompatUtil with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TypefaceCompatUtil with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TypefaceCompatUtil with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TypefaceCompatUtil with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TypefaceCompatUtil with Eq::{equal, not_equal}

///|
pub extend TypefaceCompatUtil with Hash::{hash_combine, hash}

///|
pub extend TypefaceCompatUtil with Show::{output, to_string}

///|
pub impl @debug.Debug for TypefaceCompatUtil with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TypefaceCompatUtil",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TypefaceCompatUtil with @debug.Debug::{to_repr}

///|
pub(open) trait IsTypefaceCompatUtil {
  fn as_typeface_compat_util(Self) -> TypefaceCompatUtil
}

///|
pub impl IsTypefaceCompatUtil for TypefaceCompatUtil with fn as_typeface_compat_util(
  self,
) {
  self
}

///|
pub extend TypefaceCompatUtil with IsTypefaceCompatUtil::{
  as_typeface_compat_util,
}

///|
pub impl @JavaLang.IsObject for TypefaceCompatUtil with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TypefaceCompatUtil with @JavaLang.IsObject::{as_object}

///|
let m_typeface_compat_util__close_quietly : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompatUtil", b"closeQuietly", b"(Ljava/io/Closeable;)V",
  true,
)

///|
/// Attempts to close a Closeable, swallowing any resulting IOException.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatUtil#closeQuietly(java.io.Closeable)>
pub fn[T : @JavaIo.IsCloseable] TypefaceCompatUtil::close_quietly(
  c : T?,
) -> Unit {
  let held0 = match c {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_closeable().as_jobject()
  }
  m_typeface_compat_util__close_quietly.invoke_static_void_obj(held0)
}

///|
let m_typeface_compat_util__copy_to_direct_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompatUtil", b"copyToDirectBuffer", b"(Landroid/content/Context;Landroid/content/res/Resources;I)Ljava/nio/ByteBuffer;",
  true,
)

///|
/// Copy the resource contents to the direct byte buffer.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatUtil#copyToDirectBuffer(android.content.Context,%20android.content.res.Resources,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidContentRes.IsResources] TypefaceCompatUtil::copy_to_direct_buffer(
  context : T0,
  res : T1,
  id : Int32,
) -> @JavaNio.ByteBuffer? {
  let args = m_typeface_compat_util__copy_to_direct_buffer.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = res.as_resources().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, id)
  let value = m_typeface_compat_util__copy_to_direct_buffer.invoke_static_obj(
    args,
  )
  m_typeface_compat_util__copy_to_direct_buffer.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaNio.ByteBuffer::from_jobject(obj))
  }
}

///|
let m_typeface_compat_util__copy_to_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompatUtil", b"copyToFile", b"(Ljava/io/File;Ljava/io/InputStream;)Z",
  true,
)

///|
/// Copy the input stream contents to file.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatUtil#copyToFile(java.io.File,%20java.io.InputStream)>
pub fn[T0 : @JavaIo.IsFile, T1 : @JavaIo.IsInputStream] TypefaceCompatUtil::copy_to_file(
  file : T0,
  is_ : T1,
) -> Bool {
  let args = m_typeface_compat_util__copy_to_file.borrow_args(2)
  let held0 = file.as_file().as_jobject()
  args.set_obj(0, held0)
  let held1 = is_.as_input_stream().as_jobject()
  args.set_obj(1, held1)
  let value = m_typeface_compat_util__copy_to_file.invoke_static_bool(args)
  m_typeface_compat_util__copy_to_file.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_typeface_compat_util__copy_to_file_resources_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompatUtil", b"copyToFile", b"(Ljava/io/File;Landroid/content/res/Resources;I)Z",
  true,
)

///|
/// Copy the resource contents to file.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatUtil#copyToFile(java.io.File,%20android.content.res.Resources,%20int)>
pub fn[T0 : @JavaIo.IsFile, T1 : @AndroidContentRes.IsResources] TypefaceCompatUtil::copy_to_file_resources_int(
  file : T0,
  res : T1,
  id : Int32,
) -> Bool {
  let args = m_typeface_compat_util__copy_to_file_resources_int.borrow_args(3)
  let held0 = file.as_file().as_jobject()
  args.set_obj(0, held0)
  let held1 = res.as_resources().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, id)
  let value = m_typeface_compat_util__copy_to_file_resources_int.invoke_static_bool(
    args,
  )
  m_typeface_compat_util__copy_to_file_resources_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_typeface_compat_util__get_temp_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompatUtil", b"getTempFile", b"(Landroid/content/Context;)Ljava/io/File;",
  true,
)

///|
/// Creates a temp file.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatUtil#getTempFile(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] TypefaceCompatUtil::get_temp_file(
  context : T,
) -> @JavaIo.File? {
  let value = m_typeface_compat_util__get_temp_file.invoke_static_obj_obj(
    context.as_context().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaIo.File::from_jobject(obj))
  }
}

///|
let m_typeface_compat_util__mmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompatUtil", b"mmap", b"(Landroid/content/Context;Landroid/os/CancellationSignal;Landroid/net/Uri;)Ljava/nio/ByteBuffer;",
  true,
)

///|
/// Copy the file contents to the direct byte buffer.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatUtil#mmap(android.content.Context,%20android.os.CancellationSignal,%20android.net.Uri)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidOs.IsCancellationSignal,
  T2 : @AndroidNet.IsUri,
] TypefaceCompatUtil::mmap(
  context : T0,
  cancellation_signal : T1?,
  uri : T2,
) -> @JavaNio.ByteBuffer? {
  let args = m_typeface_compat_util__mmap.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match cancellation_signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = uri.as_uri().as_jobject()
  args.set_obj(2, held2)
  let value = m_typeface_compat_util__mmap.invoke_static_obj(args)
  m_typeface_compat_util__mmap.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaNio.ByteBuffer::from_jobject(obj))
  }
}

///|
let m_typeface_compat_util__read_font_info_into_byte_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/TypefaceCompatUtil", b"readFontInfoIntoByteBuffer", b"(Landroid/content/Context;[Landroidx/core/provider/FontsContractCompat$FontInfo;Landroid/os/CancellationSignal;)Ljava/util/Map;",
  true,
)

///|
/// A helper function to create a mapping from `Uri` to `ByteBuffer`.
/// signature: (Landroid/content/Context;[Landroidx/core/provider/FontsContractCompat$FontInfo;Landroid/os/CancellationSignal;)Ljava/util/Map<Landroid/net/Uri;Ljava/nio/ByteBuffer;>;
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/TypefaceCompatUtil#readFontInfoIntoByteBuffer(android.content.Context,%20androidx.core.provider.FontsContractCompat.FontInfo[],%20android.os.CancellationSignal)>
pub fn[T0 : @AndroidContent.IsContext, T2 : @AndroidOs.IsCancellationSignal] TypefaceCompatUtil::read_font_info_into_byte_buffer(
  context : T0,
  fonts : @JniRuntime.JObjectArray[
    @AndroidxCoreProvider.FontsContractCompat_FontInfo,
  ],
  cancellation_signal : T2?,
) -> @JavaUtil.Map[@AndroidNet.Uri, @JavaNio.ByteBuffer] {
  let args = m_typeface_compat_util__read_font_info_into_byte_buffer.borrow_args(
    3,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = fonts.as_jobject()
  args.set_obj(1, held1)
  let held2 = match cancellation_signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_typeface_compat_util__read_font_info_into_byte_buffer.invoke_static_obj(
    args,
  )
  m_typeface_compat_util__read_font_info_into_byte_buffer.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Map::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Map::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TypefaceCompatUtil::cast(
  obj : T,
) -> TypefaceCompatUtil? {
  @JniRuntime.cast(obj.as_jobject())
}
