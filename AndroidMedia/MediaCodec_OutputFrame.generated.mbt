///|
/// A single output frame and its associated metadata.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.OutputFrame>
/// java: android.media.MediaCodec$OutputFrame
pub struct MediaCodec_OutputFrame(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaCodec_OutputFrame with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaCodec_OutputFrame with fn from_jobject(
  obj,
) {
  MediaCodec_OutputFrame(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaCodec_OutputFrame with fn static_class_name() {
  Some(b"android/media/MediaCodec$OutputFrame")
}

///|
pub impl Eq for MediaCodec_OutputFrame with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaCodec_OutputFrame with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaCodec_OutputFrame with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaCodec_OutputFrame with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaCodec_OutputFrame with Eq::{equal, not_equal}

///|
pub extend MediaCodec_OutputFrame with Hash::{hash_combine, hash}

///|
pub extend MediaCodec_OutputFrame with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaCodec_OutputFrame with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaCodec_OutputFrame",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaCodec_OutputFrame with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaCodec_OutputFrame {
  fn as_media_codec_output_frame(Self) -> MediaCodec_OutputFrame
}

///|
pub impl IsMediaCodec_OutputFrame for MediaCodec_OutputFrame with fn as_media_codec_output_frame(
  self,
) {
  self
}

///|
pub extend MediaCodec_OutputFrame with IsMediaCodec_OutputFrame::{
  as_media_codec_output_frame,
}

///|
pub impl @JavaLang.IsObject for MediaCodec_OutputFrame with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaCodec_OutputFrame with @JavaLang.IsObject::{as_object}

///|
let m_media_codec_output_frame__buffer_infos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$OutputFrame", b"getBufferInfos", b"()Ljava/util/ArrayDeque;",
  false,
)

///|
/// signature: ()Ljava/util/ArrayDeque<Landroid/media/MediaCodec$BufferInfo;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.OutputFrame#getBufferInfos()>
pub fn MediaCodec_OutputFrame::buffer_infos(
  self : MediaCodec_OutputFrame,
) -> @JavaUtil.ArrayDeque[MediaCodec_BufferInfo] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_media_codec_output_frame__buffer_infos.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.ArrayDeque::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.ArrayDeque::from_jobject(obj)
  }
}

///|
pub fn MediaCodec_OutputFrame::buffer_infos_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_media_codec_output_frame__changed_keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$OutputFrame", b"getChangedKeys", b"()Ljava/util/Set;",
  false,
)

///|
/// Returns an unmodifiable set of the names of entries that has changed from the previous frame.
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.OutputFrame#getChangedKeys()>
pub fn MediaCodec_OutputFrame::changed_keys(
  self : MediaCodec_OutputFrame,
) -> @JavaUtil.Set[@JavaLang.JString] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_codec_output_frame__changed_keys.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
pub fn MediaCodec_OutputFrame::changed_keys_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_codec_output_frame__flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$OutputFrame", b"getFlags", b"()I", false,
)

///|
/// Returns the buffer flags.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.OutputFrame#getFlags()>
pub fn MediaCodec_OutputFrame::flags(
  self : MediaCodec_OutputFrame,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_codec_output_frame__flags.invoke_i32_0(self.0)
  value
}

///|
pub fn MediaCodec_OutputFrame::flags_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_codec_output_frame__format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$OutputFrame", b"getFormat", b"()Landroid/media/MediaFormat;",
  false,
)

///|
/// Returns a read-only `MediaFormat` for this frame.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.OutputFrame#getFormat()>
pub fn MediaCodec_OutputFrame::format(
  self : MediaCodec_OutputFrame,
) -> MediaFormat raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_codec_output_frame__format.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaFormat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaFormat::from_jobject(obj)
  }
}

///|
pub fn MediaCodec_OutputFrame::format_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_codec_output_frame__hardware_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$OutputFrame", b"getHardwareBuffer", b"()Landroid/hardware/HardwareBuffer;",
  false,
)

///|
/// Returns the output hardware graphic buffer, or null if this frame is empty.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.OutputFrame#getHardwareBuffer()>
pub fn MediaCodec_OutputFrame::hardware_buffer(
  self : MediaCodec_OutputFrame,
) -> @AndroidHardware.HardwareBuffer? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_codec_output_frame__hardware_buffer.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidHardware.HardwareBuffer::from_jobject(obj))
  }
}

///|
pub fn MediaCodec_OutputFrame::hardware_buffer_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_codec_output_frame__linear_block : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$OutputFrame", b"getLinearBlock", b"()Landroid/media/MediaCodec$LinearBlock;",
  false,
)

///|
/// Returns the output linear block, or null if this frame is empty.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.OutputFrame#getLinearBlock()>
pub fn MediaCodec_OutputFrame::linear_block(
  self : MediaCodec_OutputFrame,
) -> MediaCodec_LinearBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_codec_output_frame__linear_block.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(MediaCodec_LinearBlock::from_jobject(obj))
  }
}

///|
pub fn MediaCodec_OutputFrame::linear_block_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_codec_output_frame__presentation_time_us : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$OutputFrame", b"getPresentationTimeUs", b"()J", false,
)

///|
/// Returns the presentation timestamp in microseconds.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.OutputFrame#getPresentationTimeUs()>
pub fn MediaCodec_OutputFrame::presentation_time_us(
  self : MediaCodec_OutputFrame,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_codec_output_frame__presentation_time_us.invoke_i64_0(
    self.0,
  )
  value
}

///|
pub fn MediaCodec_OutputFrame::presentation_time_us_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaCodec_OutputFrame::cast(
  obj : T,
) -> MediaCodec_OutputFrame? {
  @JniRuntime.cast(obj.as_jobject())
}
