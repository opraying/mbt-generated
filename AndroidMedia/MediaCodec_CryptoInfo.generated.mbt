///|
/// Metadata describing the structure of an encrypted input sample.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.CryptoInfo>
/// java: android.media.MediaCodec$CryptoInfo
pub struct MediaCodec_CryptoInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaCodec_CryptoInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaCodec_CryptoInfo with fn from_jobject(
  obj,
) {
  MediaCodec_CryptoInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaCodec_CryptoInfo with fn static_class_name() {
  Some(b"android/media/MediaCodec$CryptoInfo")
}

///|
pub impl Eq for MediaCodec_CryptoInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaCodec_CryptoInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaCodec_CryptoInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaCodec_CryptoInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaCodec_CryptoInfo with Eq::{equal, not_equal}

///|
pub extend MediaCodec_CryptoInfo with Hash::{hash_combine, hash}

///|
pub extend MediaCodec_CryptoInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaCodec_CryptoInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaCodec_CryptoInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaCodec_CryptoInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaCodec_CryptoInfo {
  fn as_media_codec_crypto_info(Self) -> MediaCodec_CryptoInfo
}

///|
pub impl IsMediaCodec_CryptoInfo for MediaCodec_CryptoInfo with fn as_media_codec_crypto_info(
  self,
) {
  self
}

///|
pub extend MediaCodec_CryptoInfo with IsMediaCodec_CryptoInfo::{
  as_media_codec_crypto_info,
}

///|
pub impl @JavaLang.IsObject for MediaCodec_CryptoInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaCodec_CryptoInfo with @JavaLang.IsObject::{as_object}

///|
let f_media_codec_crypto_info__iv : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodec$CryptoInfo", b"iv", b"[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.CryptoInfo#iv>
pub fn MediaCodec_CryptoInfo::get_iv(
  self : MediaCodec_CryptoInfo,
) -> @JniRuntime.JByteArray? {
  match f_media_codec_crypto_info__iv.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
pub fn MediaCodec_CryptoInfo::set_iv(
  self : MediaCodec_CryptoInfo,
  value : @JniRuntime.JByteArray,
) -> Unit {
  f_media_codec_crypto_info__iv.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_media_codec_crypto_info__key : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodec$CryptoInfo", b"key", b"[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.CryptoInfo#key>
pub fn MediaCodec_CryptoInfo::get_key(
  self : MediaCodec_CryptoInfo,
) -> @JniRuntime.JByteArray? {
  match f_media_codec_crypto_info__key.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
pub fn MediaCodec_CryptoInfo::set_key(
  self : MediaCodec_CryptoInfo,
  value : @JniRuntime.JByteArray,
) -> Unit {
  f_media_codec_crypto_info__key.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_media_codec_crypto_info__mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodec$CryptoInfo", b"mode", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.CryptoInfo#mode>
pub fn MediaCodec_CryptoInfo::get_mode(self : MediaCodec_CryptoInfo) -> Int32 {
  f_media_codec_crypto_info__mode.get_i32(self.0)
}

///|
pub fn MediaCodec_CryptoInfo::set_mode(
  self : MediaCodec_CryptoInfo,
  value : Int32,
) -> Unit {
  f_media_codec_crypto_info__mode.set_i32(self.0, value)
}

///|
let f_media_codec_crypto_info__num_bytes_of_clear_data : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodec$CryptoInfo", b"numBytesOfClearData", b"[I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.CryptoInfo#numBytesOfClearData>
pub fn MediaCodec_CryptoInfo::get_num_bytes_of_clear_data(
  self : MediaCodec_CryptoInfo,
) -> @JniRuntime.JIntArray? {
  match f_media_codec_crypto_info__num_bytes_of_clear_data.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
pub fn MediaCodec_CryptoInfo::set_num_bytes_of_clear_data(
  self : MediaCodec_CryptoInfo,
  value : @JniRuntime.JIntArray,
) -> Unit {
  f_media_codec_crypto_info__num_bytes_of_clear_data.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_media_codec_crypto_info__num_bytes_of_encrypted_data : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodec$CryptoInfo", b"numBytesOfEncryptedData", b"[I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.CryptoInfo#numBytesOfEncryptedData>
pub fn MediaCodec_CryptoInfo::get_num_bytes_of_encrypted_data(
  self : MediaCodec_CryptoInfo,
) -> @JniRuntime.JIntArray? {
  match f_media_codec_crypto_info__num_bytes_of_encrypted_data.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
pub fn MediaCodec_CryptoInfo::set_num_bytes_of_encrypted_data(
  self : MediaCodec_CryptoInfo,
  value : @JniRuntime.JIntArray,
) -> Unit {
  f_media_codec_crypto_info__num_bytes_of_encrypted_data.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_media_codec_crypto_info__num_sub_samples : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodec$CryptoInfo", b"numSubSamples", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.CryptoInfo#numSubSamples>
pub fn MediaCodec_CryptoInfo::get_num_sub_samples(
  self : MediaCodec_CryptoInfo,
) -> Int32 {
  f_media_codec_crypto_info__num_sub_samples.get_i32(self.0)
}

///|
pub fn MediaCodec_CryptoInfo::set_num_sub_samples(
  self : MediaCodec_CryptoInfo,
  value : Int32,
) -> Unit {
  f_media_codec_crypto_info__num_sub_samples.set_i32(self.0, value)
}

///|
let m_media_codec_crypto_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$CryptoInfo", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.CryptoInfo#CryptoInfo()>
pub fn MediaCodec_CryptoInfo::new() -> MediaCodec_CryptoInfo {
  let made = m_media_codec_crypto_info__new.invoke_new_0()
  match made {
    Some(obj) => MediaCodec_CryptoInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaCodec_CryptoInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_media_codec_crypto_info__pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$CryptoInfo", b"getPattern", b"()Landroid/media/MediaCodec$CryptoInfo$Pattern;",
  false,
)

///|
/// Returns the `Pattern encryption pattern`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.CryptoInfo#getPattern()>
pub fn MediaCodec_CryptoInfo::pattern(
  self : MediaCodec_CryptoInfo,
) -> MediaCodec_CryptoInfo_Pattern raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_media_codec_crypto_info__pattern.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaCodec_CryptoInfo_Pattern::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaCodec_CryptoInfo_Pattern::from_jobject(obj)
  }
}

///|
pub fn MediaCodec_CryptoInfo::pattern_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_media_codec_crypto_info__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$CryptoInfo", b"set", b"(I[I[I[B[BI)V", false,
)

///|
/// Set the subsample count, clear/encrypted sizes, key, IV and mode fields of a `MediaCodec.CryptoInfo` instance.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.CryptoInfo#set(int,%20int[],%20int[],%20byte[],%20byte[],%20int)>
pub fn MediaCodec_CryptoInfo::set(
  self : MediaCodec_CryptoInfo,
  new_num_sub_samples : Int32,
  new_num_bytes_of_clear_data : @JniRuntime.JIntArray,
  new_num_bytes_of_encrypted_data : @JniRuntime.JIntArray,
  new_key : @JniRuntime.JByteArray,
  new_iv : @JniRuntime.JByteArray,
  new_mode : Int32,
) -> Unit {
  let args = m_media_codec_crypto_info__set.borrow_args(6)
  args.set_i32(0, new_num_sub_samples)
  let held1 = new_num_bytes_of_clear_data.as_jobject()
  args.set_obj(1, held1)
  let held2 = new_num_bytes_of_encrypted_data.as_jobject()
  args.set_obj(2, held2)
  let held3 = new_key.as_jobject()
  args.set_obj(3, held3)
  let held4 = new_iv.as_jobject()
  args.set_obj(4, held4)
  args.set_i32(5, new_mode)
  m_media_codec_crypto_info__set.invoke_void(self.0, args)
  m_media_codec_crypto_info__set.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
}

///|
let m_media_codec_crypto_info__set_pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$CryptoInfo", b"setPattern", b"(Landroid/media/MediaCodec$CryptoInfo$Pattern;)V",
  false,
)

///|
/// Set the encryption pattern on a `MediaCodec.CryptoInfo` instance.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.CryptoInfo#setPattern(android.media.MediaCodec.CryptoInfo.Pattern)>
pub fn[T : IsMediaCodec_CryptoInfo_Pattern] MediaCodec_CryptoInfo::set_pattern(
  self : MediaCodec_CryptoInfo,
  new_pattern : T,
) -> Unit {
  m_media_codec_crypto_info__set_pattern.invoke_void_obj(
    self.0,
    new_pattern.as_media_codec_crypto_info_pattern().as_jobject(),
  )
}

///|
let m_media_codec_crypto_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$CryptoInfo", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.CryptoInfo#toString()>
pub fn MediaCodec_CryptoInfo::to_string_(
  self : MediaCodec_CryptoInfo,
) -> String? {
  let value = m_media_codec_crypto_info__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaCodec_CryptoInfo::cast(
  obj : T,
) -> MediaCodec_CryptoInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
