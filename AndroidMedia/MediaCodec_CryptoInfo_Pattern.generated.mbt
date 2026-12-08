///|
/// Metadata describing an encryption pattern for the protected bytes in a subsample.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.CryptoInfo.Pattern>
/// java: android.media.MediaCodec$CryptoInfo$Pattern
pub struct MediaCodec_CryptoInfo_Pattern(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaCodec_CryptoInfo_Pattern with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaCodec_CryptoInfo_Pattern with fn from_jobject(
  obj,
) {
  MediaCodec_CryptoInfo_Pattern(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaCodec_CryptoInfo_Pattern with fn static_class_name() {
  Some(b"android/media/MediaCodec$CryptoInfo$Pattern")
}

///|
pub impl Eq for MediaCodec_CryptoInfo_Pattern with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaCodec_CryptoInfo_Pattern with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaCodec_CryptoInfo_Pattern with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaCodec_CryptoInfo_Pattern with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaCodec_CryptoInfo_Pattern with Eq::{equal, not_equal}

///|
pub extend MediaCodec_CryptoInfo_Pattern with Hash::{hash_combine, hash}

///|
pub extend MediaCodec_CryptoInfo_Pattern with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaCodec_CryptoInfo_Pattern with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaCodec_CryptoInfo_Pattern",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaCodec_CryptoInfo_Pattern with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaCodec_CryptoInfo_Pattern {
  fn as_media_codec_crypto_info_pattern(Self) -> MediaCodec_CryptoInfo_Pattern
}

///|
pub impl IsMediaCodec_CryptoInfo_Pattern for MediaCodec_CryptoInfo_Pattern with fn as_media_codec_crypto_info_pattern(
  self,
) {
  self
}

///|
pub extend MediaCodec_CryptoInfo_Pattern with IsMediaCodec_CryptoInfo_Pattern::{
  as_media_codec_crypto_info_pattern,
}

///|
pub impl @JavaLang.IsObject for MediaCodec_CryptoInfo_Pattern with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaCodec_CryptoInfo_Pattern with @JavaLang.IsObject::{as_object}

///|
let m_media_codec_crypto_info_pattern__encrypt_blocks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$CryptoInfo$Pattern", b"getEncryptBlocks", b"()I", false,
)

///|
/// Return the number of blocks to encrypt in a sample encryption pattern.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.CryptoInfo.Pattern#getEncryptBlocks()>
pub fn MediaCodec_CryptoInfo_Pattern::encrypt_blocks(
  self : MediaCodec_CryptoInfo_Pattern,
) -> Int32 {
  let value = m_media_codec_crypto_info_pattern__encrypt_blocks.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_media_codec_crypto_info_pattern__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$CryptoInfo$Pattern", b"<init>", b"(II)V", false,
)

///|
/// Construct a sample encryption pattern given the number of blocks to encrypt and skip in the pattern.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.CryptoInfo.Pattern#Pattern(int,%20int)>
pub fn MediaCodec_CryptoInfo_Pattern::new(
  blocks_to_encrypt : Int32,
  blocks_to_skip : Int32,
) -> MediaCodec_CryptoInfo_Pattern {
  let args = m_media_codec_crypto_info_pattern__new.borrow_args(2)
  args.set_i32(0, blocks_to_encrypt)
  args.set_i32(1, blocks_to_skip)
  let made = m_media_codec_crypto_info_pattern__new.invoke_new(args)
  m_media_codec_crypto_info_pattern__new.release_args()
  match made {
    Some(obj) => MediaCodec_CryptoInfo_Pattern::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaCodec_CryptoInfo_Pattern::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_media_codec_crypto_info_pattern__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$CryptoInfo$Pattern", b"set", b"(II)V", false,
)

///|
/// Set the number of blocks to encrypt and skip in a sample encryption pattern.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.CryptoInfo.Pattern#set(int,%20int)>
pub fn MediaCodec_CryptoInfo_Pattern::set(
  self : MediaCodec_CryptoInfo_Pattern,
  blocks_to_encrypt : Int32,
  blocks_to_skip : Int32,
) -> Unit {
  m_media_codec_crypto_info_pattern__set.invoke_void_i32_i32(
    self.0,
    blocks_to_encrypt,
    blocks_to_skip,
  )
}

///|
let m_media_codec_crypto_info_pattern__skip_blocks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$CryptoInfo$Pattern", b"getSkipBlocks", b"()I", false,
)

///|
/// Return the number of blocks to skip in a sample encryption pattern.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.CryptoInfo.Pattern#getSkipBlocks()>
pub fn MediaCodec_CryptoInfo_Pattern::skip_blocks(
  self : MediaCodec_CryptoInfo_Pattern,
) -> Int32 {
  let value = m_media_codec_crypto_info_pattern__skip_blocks.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaCodec_CryptoInfo_Pattern::cast(
  obj : T,
) -> MediaCodec_CryptoInfo_Pattern? {
  @JniRuntime.cast(obj.as_jobject())
}
