///|
/// Section of memory that represents a linear block.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.LinearBlock>
/// java: android.media.MediaCodec$LinearBlock
pub struct MediaCodec_LinearBlock(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaCodec_LinearBlock with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaCodec_LinearBlock with fn from_jobject(
  obj,
) {
  MediaCodec_LinearBlock(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaCodec_LinearBlock with fn static_class_name() {
  Some(b"android/media/MediaCodec$LinearBlock")
}

///|
pub impl Eq for MediaCodec_LinearBlock with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaCodec_LinearBlock with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaCodec_LinearBlock with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaCodec_LinearBlock with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaCodec_LinearBlock with Eq::{equal, not_equal}

///|
pub extend MediaCodec_LinearBlock with Hash::{hash_combine, hash}

///|
pub extend MediaCodec_LinearBlock with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaCodec_LinearBlock with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaCodec_LinearBlock",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaCodec_LinearBlock with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaCodec_LinearBlock {
  fn as_media_codec_linear_block(Self) -> MediaCodec_LinearBlock
}

///|
pub impl IsMediaCodec_LinearBlock for MediaCodec_LinearBlock with fn as_media_codec_linear_block(
  self,
) {
  self
}

///|
pub extend MediaCodec_LinearBlock with IsMediaCodec_LinearBlock::{
  as_media_codec_linear_block,
}

///|
pub impl @JavaLang.IsObject for MediaCodec_LinearBlock with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaCodec_LinearBlock with @JavaLang.IsObject::{as_object}

///|
let m_media_codec_linear_block__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$LinearBlock", b"finalize", b"()V", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.LinearBlock#finalize()>
pub fn MediaCodec_LinearBlock::finalize(
  self : MediaCodec_LinearBlock,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_media_codec_linear_block__finalize.invoke_void_0(self.0)
}

///|
pub fn MediaCodec_LinearBlock::finalize_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_codec_linear_block__is_codec_copy_free_compatible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$LinearBlock", b"isCodecCopyFreeCompatible", b"([Ljava/lang/String;)Z",
  true,
)

///|
/// Returns true if it is possible to allocate a linear block that can be passed to all listed codecs as input buffers without copying the content.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.LinearBlock#isCodecCopyFreeCompatible(java.lang.String[])>
pub fn MediaCodec_LinearBlock::is_codec_copy_free_compatible(
  codec_names : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_codec_linear_block__is_codec_copy_free_compatible.invoke_static_bool_obj(
    codec_names.as_jobject(),
  )
  value
}

///|
pub fn MediaCodec_LinearBlock::is_codec_copy_free_compatible_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_codec_linear_block__is_mappable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$LinearBlock", b"isMappable", b"()Z", false,
)

///|
/// Returns true if the buffer is mappable.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.LinearBlock#isMappable()>
pub fn MediaCodec_LinearBlock::is_mappable(
  self : MediaCodec_LinearBlock,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_codec_linear_block__is_mappable.invoke_bool_0(self.0)
  value
}

///|
pub fn MediaCodec_LinearBlock::is_mappable_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_codec_linear_block__map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$LinearBlock", b"map", b"()Ljava/nio/ByteBuffer;", false,
)

///|
/// Map the memory and return the mapped region.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.LinearBlock#map()>
pub fn MediaCodec_LinearBlock::map(
  self : MediaCodec_LinearBlock,
) -> @JavaNio.ByteBuffer raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_codec_linear_block__map.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaNio.ByteBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaNio.ByteBuffer::from_jobject(obj)
  }
}

///|
pub fn MediaCodec_LinearBlock::map_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_codec_linear_block__obtain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$LinearBlock", b"obtain", b"(I[Ljava/lang/String;)Landroid/media/MediaCodec$LinearBlock;",
  true,
)

///|
/// Obtain a linear block object no smaller than `capacity`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.LinearBlock#obtain(int,%20java.lang.String[])>
pub fn MediaCodec_LinearBlock::obtain(
  capacity : Int32,
  codec_names : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> MediaCodec_LinearBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_media_codec_linear_block__obtain.borrow_args(2)
  args.set_i32(0, capacity)
  let held1 = codec_names.as_jobject()
  args.set_obj(1, held1)
  let value = m_media_codec_linear_block__obtain.invoke_static_obj(args)
  m_media_codec_linear_block__obtain.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(MediaCodec_LinearBlock::from_jobject(obj))
  }
}

///|
pub fn MediaCodec_LinearBlock::obtain_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_codec_linear_block__recycle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$LinearBlock", b"recycle", b"()V", false,
)

///|
/// Mark this block as ready to be recycled by the framework once it is no longer in use.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.LinearBlock#recycle()>
pub fn MediaCodec_LinearBlock::recycle(
  self : MediaCodec_LinearBlock,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_media_codec_linear_block__recycle.invoke_void_0(self.0)
}

///|
pub fn MediaCodec_LinearBlock::recycle_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaCodec_LinearBlock::cast(
  obj : T,
) -> MediaCodec_LinearBlock? {
  @JniRuntime.cast(obj.as_jobject())
}
