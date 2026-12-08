///|
/// Per buffer metadata includes an offset and size specifying the range of valid data in the associated codec (output) buffer.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.BufferInfo>
/// java: android.media.MediaCodec$BufferInfo
pub struct MediaCodec_BufferInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaCodec_BufferInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaCodec_BufferInfo with fn from_jobject(
  obj,
) {
  MediaCodec_BufferInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaCodec_BufferInfo with fn static_class_name() {
  Some(b"android/media/MediaCodec$BufferInfo")
}

///|
pub impl Eq for MediaCodec_BufferInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaCodec_BufferInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaCodec_BufferInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaCodec_BufferInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaCodec_BufferInfo with Eq::{equal, not_equal}

///|
pub extend MediaCodec_BufferInfo with Hash::{hash_combine, hash}

///|
pub extend MediaCodec_BufferInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaCodec_BufferInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaCodec_BufferInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaCodec_BufferInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaCodec_BufferInfo {
  fn as_media_codec_buffer_info(Self) -> MediaCodec_BufferInfo
}

///|
pub impl IsMediaCodec_BufferInfo for MediaCodec_BufferInfo with fn as_media_codec_buffer_info(
  self,
) {
  self
}

///|
pub extend MediaCodec_BufferInfo with IsMediaCodec_BufferInfo::{
  as_media_codec_buffer_info,
}

///|
pub impl @JavaLang.IsObject for MediaCodec_BufferInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaCodec_BufferInfo with @JavaLang.IsObject::{as_object}

///|
let f_media_codec_buffer_info__flags : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodec$BufferInfo", b"flags", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.BufferInfo#flags>
pub fn MediaCodec_BufferInfo::get_flags(self : MediaCodec_BufferInfo) -> Int32 {
  f_media_codec_buffer_info__flags.get_i32(self.0)
}

///|
pub fn MediaCodec_BufferInfo::set_flags(
  self : MediaCodec_BufferInfo,
  value : Int32,
) -> Unit {
  f_media_codec_buffer_info__flags.set_i32(self.0, value)
}

///|
let f_media_codec_buffer_info__offset : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodec$BufferInfo", b"offset", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.BufferInfo#offset>
pub fn MediaCodec_BufferInfo::get_offset(self : MediaCodec_BufferInfo) -> Int32 {
  f_media_codec_buffer_info__offset.get_i32(self.0)
}

///|
pub fn MediaCodec_BufferInfo::set_offset(
  self : MediaCodec_BufferInfo,
  value : Int32,
) -> Unit {
  f_media_codec_buffer_info__offset.set_i32(self.0, value)
}

///|
let f_media_codec_buffer_info__presentation_time_us : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodec$BufferInfo", b"presentationTimeUs", b"J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.BufferInfo#presentationTimeUs>
pub fn MediaCodec_BufferInfo::get_presentation_time_us(
  self : MediaCodec_BufferInfo,
) -> Int64 {
  f_media_codec_buffer_info__presentation_time_us.get_i64(self.0)
}

///|
pub fn MediaCodec_BufferInfo::set_presentation_time_us(
  self : MediaCodec_BufferInfo,
  value : Int64,
) -> Unit {
  f_media_codec_buffer_info__presentation_time_us.set_i64(self.0, value)
}

///|
let f_media_codec_buffer_info__size : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaCodec$BufferInfo", b"size", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.BufferInfo#size>
pub fn MediaCodec_BufferInfo::get_size(self : MediaCodec_BufferInfo) -> Int32 {
  f_media_codec_buffer_info__size.get_i32(self.0)
}

///|
pub fn MediaCodec_BufferInfo::set_size(
  self : MediaCodec_BufferInfo,
  value : Int32,
) -> Unit {
  f_media_codec_buffer_info__size.set_i32(self.0, value)
}

///|
let m_media_codec_buffer_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$BufferInfo", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.BufferInfo#BufferInfo()>
pub fn MediaCodec_BufferInfo::new() -> MediaCodec_BufferInfo {
  let made = m_media_codec_buffer_info__new.invoke_new_0()
  match made {
    Some(obj) => MediaCodec_BufferInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaCodec_BufferInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_media_codec_buffer_info__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$BufferInfo", b"set", b"(IIJI)V", false,
)

///|
/// Update the buffer metadata information.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.BufferInfo#set(int,%20int,%20long,%20int)>
pub fn MediaCodec_BufferInfo::set(
  self : MediaCodec_BufferInfo,
  new_offset : Int32,
  new_size : Int32,
  new_time_us : Int64,
  new_flags : Int32,
) -> Unit {
  let args = m_media_codec_buffer_info__set.borrow_args(4)
  args.set_i32(0, new_offset)
  args.set_i32(1, new_size)
  args.set_i64(2, new_time_us)
  args.set_i32(3, new_flags)
  m_media_codec_buffer_info__set.invoke_void(self.0, args)
  m_media_codec_buffer_info__set.release_args()
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaCodec_BufferInfo::cast(
  obj : T,
) -> MediaCodec_BufferInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
