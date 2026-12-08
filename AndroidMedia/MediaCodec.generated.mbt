///|
/// MediaCodec class can be used to access low-level media codecs, i.e.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec>
/// java: android.media.MediaCodec
pub struct MediaCodec(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaCodec with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaCodec with fn from_jobject(obj) {
  MediaCodec(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaCodec with fn static_class_name() {
  Some(b"android/media/MediaCodec")
}

///|
pub impl Eq for MediaCodec with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaCodec with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaCodec with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaCodec with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaCodec with Eq::{equal, not_equal}

///|
pub extend MediaCodec with Hash::{hash_combine, hash}

///|
pub extend MediaCodec with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaCodec with fn to_repr(self) {
  @debug.Repr::opaque_("MediaCodec", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MediaCodec with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaCodec {
  fn as_media_codec(Self) -> MediaCodec
}

///|
pub impl IsMediaCodec for MediaCodec with fn as_media_codec(self) {
  self
}

///|
pub extend MediaCodec with IsMediaCodec::{as_media_codec}

///|
pub impl @JavaLang.IsObject for MediaCodec with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaCodec with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#BUFFER_FLAG_CODEC_CONFIG>
pub const MediaCodec_BUFFER_FLAG_CODEC_CONFIG : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#BUFFER_FLAG_DECODE_ONLY>
pub const MediaCodec_BUFFER_FLAG_DECODE_ONLY : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#BUFFER_FLAG_END_OF_STREAM>
pub const MediaCodec_BUFFER_FLAG_END_OF_STREAM : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#BUFFER_FLAG_KEY_FRAME>
pub const MediaCodec_BUFFER_FLAG_KEY_FRAME : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#BUFFER_FLAG_PARTIAL_FRAME>
pub const MediaCodec_BUFFER_FLAG_PARTIAL_FRAME : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#BUFFER_FLAG_SYNC_FRAME>
pub const MediaCodec_BUFFER_FLAG_SYNC_FRAME : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#CONFIGURE_FLAG_DETACHED_SURFACE>
pub const MediaCodec_CONFIGURE_FLAG_DETACHED_SURFACE : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#CONFIGURE_FLAG_ENCODE>
pub const MediaCodec_CONFIGURE_FLAG_ENCODE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#CONFIGURE_FLAG_USE_BLOCK_MODEL>
pub const MediaCodec_CONFIGURE_FLAG_USE_BLOCK_MODEL : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#CONFIGURE_FLAG_USE_CRYPTO_ASYNC>
pub const MediaCodec_CONFIGURE_FLAG_USE_CRYPTO_ASYNC : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#CRYPTO_MODE_AES_CBC>
pub const MediaCodec_CRYPTO_MODE_AES_CBC : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#CRYPTO_MODE_AES_CTR>
pub const MediaCodec_CRYPTO_MODE_AES_CTR : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#CRYPTO_MODE_UNENCRYPTED>
pub const MediaCodec_CRYPTO_MODE_UNENCRYPTED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#INFO_OUTPUT_BUFFERS_CHANGED>
pub const MediaCodec_INFO_OUTPUT_BUFFERS_CHANGED : Int32 = -3

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#INFO_OUTPUT_FORMAT_CHANGED>
pub const MediaCodec_INFO_OUTPUT_FORMAT_CHANGED : Int32 = -2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#INFO_TRY_AGAIN_LATER>
pub const MediaCodec_INFO_TRY_AGAIN_LATER : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#PARAMETER_KEY_HDR10_PLUS_INFO>
pub const MediaCodec_PARAMETER_KEY_HDR10_PLUS_INFO : String = "hdr10-plus-info"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#PARAMETER_KEY_LOW_LATENCY>
pub const MediaCodec_PARAMETER_KEY_LOW_LATENCY : String = "low-latency"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#PARAMETER_KEY_OFFSET_TIME>
pub const MediaCodec_PARAMETER_KEY_OFFSET_TIME : String = "time-offset-us"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#PARAMETER_KEY_QP_OFFSET_MAP>
pub const MediaCodec_PARAMETER_KEY_QP_OFFSET_MAP : String = "qp-offset-map"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#PARAMETER_KEY_QP_OFFSET_RECTS>
pub const MediaCodec_PARAMETER_KEY_QP_OFFSET_RECTS : String = "qp-offset-rects"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#PARAMETER_KEY_REQUEST_SYNC_FRAME>
pub const MediaCodec_PARAMETER_KEY_REQUEST_SYNC_FRAME : String = "request-sync"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#PARAMETER_KEY_SUSPEND>
pub const MediaCodec_PARAMETER_KEY_SUSPEND : String = "drop-input-frames"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#PARAMETER_KEY_SUSPEND_TIME>
pub const MediaCodec_PARAMETER_KEY_SUSPEND_TIME : String = "drop-start-time-us"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#PARAMETER_KEY_TUNNEL_PEEK>
pub const MediaCodec_PARAMETER_KEY_TUNNEL_PEEK : String = "tunnel-peek"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#PARAMETER_KEY_VIDEO_BITRATE>
pub const MediaCodec_PARAMETER_KEY_VIDEO_BITRATE : String = "video-bitrate"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#VIDEO_SCALING_MODE_SCALE_TO_FIT>
pub const MediaCodec_VIDEO_SCALING_MODE_SCALE_TO_FIT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#VIDEO_SCALING_MODE_SCALE_TO_FIT_WITH_CROPPING>
pub const MediaCodec_VIDEO_SCALING_MODE_SCALE_TO_FIT_WITH_CROPPING : Int32 = 2

///|
let m_media_codec__canonical_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"getCanonicalName", b"()Ljava/lang/String;", false,
)

///|
/// Retrieve the underlying codec name.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#getCanonicalName()>
pub fn MediaCodec::canonical_name(
  self : MediaCodec,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_codec__canonical_name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn MediaCodec::canonical_name_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_codec__codec_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"getCodecInfo", b"()Landroid/media/MediaCodecInfo;",
  false,
)

///|
/// Get the codec info. If the codec was created by createDecoderByType or createEncoderByType, what component is chosen is not known beforehand, and thus the caller does not have the MediaCodecInfo.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#getCodecInfo()>
pub fn MediaCodec::codec_info(self : MediaCodec) -> MediaCodecInfo {
  let value = m_media_codec__codec_info.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaCodecInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaCodecInfo::from_jobject(obj)
  }
}

///|
let m_media_codec__configure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"configure", b"(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V",
  false,
)

///|
/// Configures a component.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#configure(android.media.MediaFormat,%20android.view.Surface,%20android.media.MediaCrypto,%20int)>
pub fn[T0 : IsMediaFormat, T1 : @AndroidView.IsSurface, T2 : IsMediaCrypto] MediaCodec::configure(
  self : MediaCodec,
  format : T0?,
  surface : T1?,
  crypto : T2?,
  flags : Int32,
) -> Unit {
  let args = m_media_codec__configure.borrow_args(4)
  let held0 = match format {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_media_format().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match surface {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_surface().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match crypto {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_media_crypto().as_jobject()
  }
  args.set_obj(2, held2)
  args.set_i32(3, flags)
  m_media_codec__configure.invoke_void(self.0, args)
  m_media_codec__configure.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_media_codec__configure_int_media_descrambler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"configure", b"(Landroid/media/MediaFormat;Landroid/view/Surface;ILandroid/media/MediaDescrambler;)V",
  false,
)

///|
/// Configure a component to be used with a descrambler.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#configure(android.media.MediaFormat,%20android.view.Surface,%20int,%20android.media.MediaDescrambler)>
pub fn[T0 : IsMediaFormat, T1 : @AndroidView.IsSurface, T3 : IsMediaDescrambler] MediaCodec::configure_int_media_descrambler(
  self : MediaCodec,
  format : T0?,
  surface : T1?,
  flags : Int32,
  descrambler : T3?,
) -> Unit {
  let args = m_media_codec__configure_int_media_descrambler.borrow_args(4)
  let held0 = match format {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_media_format().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match surface {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_surface().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, flags)
  let held3 = match descrambler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_media_descrambler().as_jobject()
  }
  args.set_obj(3, held3)
  m_media_codec__configure_int_media_descrambler.invoke_void(self.0, args)
  m_media_codec__configure_int_media_descrambler.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
}

///|
let m_media_codec__create_by_codec_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"createByCodecName", b"(Ljava/lang/String;)Landroid/media/MediaCodec;",
  true,
)

///|
/// If you know the exact name of the component you want to instantiate use this method to instantiate it.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#createByCodecName(java.lang.String)>
pub fn MediaCodec::create_by_codec_name(
  name : String,
) -> MediaCodec raise @JniRuntime.JniError {
  let args = m_media_codec__create_by_codec_name.borrow_args(1)
  args.set_string(0, name)
  let value = m_media_codec__create_by_codec_name.invoke_static_obj(args)
  args.drop_locals()
  m_media_codec__create_by_codec_name.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaCodec::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaCodec::from_jobject(obj)
  }
}

///|
let m_media_codec__create_decoder_by_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"createDecoderByType", b"(Ljava/lang/String;)Landroid/media/MediaCodec;",
  true,
)

///|
/// Instantiate the preferred decoder supporting input data of the given mime type.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#createDecoderByType(java.lang.String)>
pub fn MediaCodec::create_decoder_by_type(
  type_ : String,
) -> MediaCodec raise @JniRuntime.JniError {
  let args = m_media_codec__create_decoder_by_type.borrow_args(1)
  args.set_string(0, type_)
  let value = m_media_codec__create_decoder_by_type.invoke_static_obj(args)
  args.drop_locals()
  m_media_codec__create_decoder_by_type.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaCodec::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaCodec::from_jobject(obj)
  }
}

///|
let m_media_codec__create_encoder_by_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"createEncoderByType", b"(Ljava/lang/String;)Landroid/media/MediaCodec;",
  true,
)

///|
/// Instantiate the preferred encoder supporting output data of the given mime type.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#createEncoderByType(java.lang.String)>
pub fn MediaCodec::create_encoder_by_type(
  type_ : String,
) -> MediaCodec raise @JniRuntime.JniError {
  let args = m_media_codec__create_encoder_by_type.borrow_args(1)
  args.set_string(0, type_)
  let value = m_media_codec__create_encoder_by_type.invoke_static_obj(args)
  args.drop_locals()
  m_media_codec__create_encoder_by_type.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaCodec::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaCodec::from_jobject(obj)
  }
}

///|
let m_media_codec__create_input_surface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"createInputSurface", b"()Landroid/view/Surface;",
  false,
)

///|
/// Requests a Surface to use as the input to an encoder, in place of input buffers.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#createInputSurface()>
pub fn MediaCodec::create_input_surface(
  self : MediaCodec,
) -> @AndroidView.Surface {
  let value = m_media_codec__create_input_surface.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidView.Surface::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidView.Surface::from_jobject(obj)
  }
}

///|
let m_media_codec__create_persistent_input_surface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"createPersistentInputSurface", b"()Landroid/view/Surface;",
  true,
)

///|
/// Create a persistent input surface that can be used with codecs that normally have an input surface, such as video encoders.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#createPersistentInputSurface()>
pub fn MediaCodec::create_persistent_input_surface() -> @AndroidView.Surface {
  let value = m_media_codec__create_persistent_input_surface.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidView.Surface::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidView.Surface::from_jobject(obj)
  }
}

///|
let m_media_codec__dequeue_input_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"dequeueInputBuffer", b"(J)I", false,
)

///|
/// Returns the index of an input buffer to be filled with valid data or -1 if no such buffer is currently available.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#dequeueInputBuffer(long)>
pub fn MediaCodec::dequeue_input_buffer(
  self : MediaCodec,
  timeout_us : Int64,
) -> Int32 {
  let args = m_media_codec__dequeue_input_buffer.borrow_args(1)
  args.set_i64(0, timeout_us)
  let value = m_media_codec__dequeue_input_buffer.invoke_i32(self.0, args)
  m_media_codec__dequeue_input_buffer.release_args()
  value
}

///|
let m_media_codec__dequeue_output_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"dequeueOutputBuffer", b"(Landroid/media/MediaCodec$BufferInfo;J)I",
  false,
)

///|
/// Dequeue an output buffer, block at most "timeoutUs" microseconds.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#dequeueOutputBuffer(android.media.MediaCodec.BufferInfo,%20long)>
pub fn[T : IsMediaCodec_BufferInfo] MediaCodec::dequeue_output_buffer(
  self : MediaCodec,
  info : T,
  timeout_us : Int64,
) -> Int32 {
  let args = m_media_codec__dequeue_output_buffer.borrow_args(2)
  let held0 = info.as_media_codec_buffer_info().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, timeout_us)
  let value = m_media_codec__dequeue_output_buffer.invoke_i32(self.0, args)
  m_media_codec__dequeue_output_buffer.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_media_codec__detach_output_surface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"detachOutputSurface", b"()V", false,
)

///|
/// Detach the current output surface of a codec.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#detachOutputSurface()>
pub fn MediaCodec::detach_output_surface(
  self : MediaCodec,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_media_codec__detach_output_surface.invoke_void_0(self.0)
}

///|
pub fn MediaCodec::detach_output_surface_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_media_codec__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#finalize()>
pub fn MediaCodec::finalize(self : MediaCodec) -> Unit {
  m_media_codec__finalize.invoke_void_0(self.0)
}

///|
let m_media_codec__flush : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"flush", b"()V", false,
)

///|
/// Flush both input and output ports of the component.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#flush()>
pub fn MediaCodec::flush(self : MediaCodec) -> Unit {
  m_media_codec__flush.invoke_void_0(self.0)
}

///|
let m_media_codec__get_input_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"getInputBuffer", b"(I)Ljava/nio/ByteBuffer;", false,
)

///|
/// Returns a `java.nio.Buffer#clear cleared`, writable ByteBuffer object for a dequeued input buffer index to contain the input data.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#getInputBuffer(int)>
pub fn MediaCodec::get_input_buffer(
  self : MediaCodec,
  index : Int32,
) -> @JavaNio.ByteBuffer? {
  let value = m_media_codec__get_input_buffer.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(@JavaNio.ByteBuffer::from_jobject(obj))
  }
}

///|
let m_media_codec__get_input_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"getInputImage", b"(I)Landroid/media/Image;", false,
)

///|
/// Returns a writable Image object for a dequeued input buffer index to contain the raw input video frame.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#getInputImage(int)>
pub fn MediaCodec::get_input_image(self : MediaCodec, index : Int32) -> Image? {
  let value = m_media_codec__get_input_image.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(Image::from_jobject(obj))
  }
}

///|
let m_media_codec__get_output_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"getOutputBuffer", b"(I)Ljava/nio/ByteBuffer;", false,
)

///|
/// Returns a read-only ByteBuffer for a dequeued output buffer index.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#getOutputBuffer(int)>
pub fn MediaCodec::get_output_buffer(
  self : MediaCodec,
  index : Int32,
) -> @JavaNio.ByteBuffer? {
  let value = m_media_codec__get_output_buffer.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(@JavaNio.ByteBuffer::from_jobject(obj))
  }
}

///|
let m_media_codec__get_output_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"getOutputFormat", b"(I)Landroid/media/MediaFormat;",
  false,
)

///|
/// Returns the output format for a specific output buffer.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#getOutputFormat(int)>
pub fn MediaCodec::get_output_format(
  self : MediaCodec,
  index : Int32,
) -> MediaFormat {
  let value = m_media_codec__get_output_format.invoke_obj_i32(self.0, index)
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaFormat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaFormat::from_jobject(obj)
  }
}

///|
let m_media_codec__get_output_frame : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"getOutputFrame", b"(I)Landroid/media/MediaCodec$OutputFrame;",
  false,
)

///|
/// Returns an `OutputFrame` object.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#getOutputFrame(int)>
pub fn MediaCodec::get_output_frame(
  self : MediaCodec,
  index : Int32,
) -> MediaCodec_OutputFrame raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_codec__get_output_frame.invoke_obj_i32(self.0, index)
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaCodec_OutputFrame::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaCodec_OutputFrame::from_jobject(obj)
  }
}

///|
pub fn MediaCodec::get_output_frame_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_codec__get_output_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"getOutputImage", b"(I)Landroid/media/Image;", false,
)

///|
/// Returns a read-only Image object for a dequeued output buffer index that contains the raw video frame.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#getOutputImage(int)>
pub fn MediaCodec::get_output_image(self : MediaCodec, index : Int32) -> Image? {
  let value = m_media_codec__get_output_image.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(Image::from_jobject(obj))
  }
}

///|
let m_media_codec__get_parameter_descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"getParameterDescriptor", b"(Ljava/lang/String;)Landroid/media/MediaCodec$ParameterDescriptor;",
  false,
)

///|
/// Describe a parameter with the name.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#getParameterDescriptor(java.lang.String)>
pub fn MediaCodec::get_parameter_descriptor(
  self : MediaCodec,
  name : String,
) -> MediaCodec_ParameterDescriptor? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_media_codec__get_parameter_descriptor.borrow_args(1)
  args.set_string(0, name)
  let value = m_media_codec__get_parameter_descriptor.invoke_obj(self.0, args)
  args.drop_locals()
  m_media_codec__get_parameter_descriptor.release_args()
  match value {
    None => None
    Some(obj) => Some(MediaCodec_ParameterDescriptor::from_jobject(obj))
  }
}

///|
pub fn MediaCodec::get_parameter_descriptor_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_media_codec__get_queue_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"getQueueRequest", b"(I)Landroid/media/MediaCodec$QueueRequest;",
  false,
)

///|
/// Return a `QueueRequest` object for an input slot index.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#getQueueRequest(int)>
pub fn MediaCodec::get_queue_request(
  self : MediaCodec,
  index : Int32,
) -> MediaCodec_QueueRequest raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_codec__get_queue_request.invoke_obj_i32(self.0, index)
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaCodec_QueueRequest::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaCodec_QueueRequest::from_jobject(obj)
  }
}

///|
pub fn MediaCodec::get_queue_request_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_codec__input_buffers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"getInputBuffers", b"()[Ljava/nio/ByteBuffer;", false,
)

///|
/// Retrieve the set of input buffers.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#getInputBuffers()>
pub fn MediaCodec::input_buffers(
  self : MediaCodec,
) -> @JniRuntime.JObjectArray[@JavaNio.ByteBuffer] {
  let value = m_media_codec__input_buffers.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_media_codec__input_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"getInputFormat", b"()Landroid/media/MediaFormat;",
  false,
)

///|
/// Call this after `#configure` returns successfully to get the input format accepted by the codec.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#getInputFormat()>
pub fn MediaCodec::input_format(self : MediaCodec) -> MediaFormat {
  let value = m_media_codec__input_format.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaFormat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaFormat::from_jobject(obj)
  }
}

///|
let m_media_codec__map_hardware_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"mapHardwareBuffer", b"(Landroid/hardware/HardwareBuffer;)Landroid/media/Image;",
  true,
)

///|
/// Map a `HardwareBuffer` object into `Image`, so that the content of the buffer is accessible.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#mapHardwareBuffer(android.hardware.HardwareBuffer)>
pub fn[T : @AndroidHardware.IsHardwareBuffer] MediaCodec::map_hardware_buffer(
  hardware_buffer : T,
) -> Image? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_codec__map_hardware_buffer.invoke_static_obj_obj(
    hardware_buffer.as_hardware_buffer().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Image::from_jobject(obj))
  }
}

///|
pub fn MediaCodec::map_hardware_buffer_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_codec__metrics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"getMetrics", b"()Landroid/os/PersistableBundle;",
  false,
)

///|
/// Return Metrics data about the current codec instance.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#getMetrics()>
pub fn MediaCodec::metrics(self : MediaCodec) -> @AndroidOs.PersistableBundle? {
  let value = m_media_codec__metrics.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.PersistableBundle::from_jobject(obj))
  }
}

///|
let m_media_codec__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"getName", b"()Ljava/lang/String;", false,
)

///|
/// Retrieve the codec name.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#getName()>
pub fn MediaCodec::name(self : MediaCodec) -> String {
  let value = m_media_codec__name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_media_codec__output_buffers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"getOutputBuffers", b"()[Ljava/nio/ByteBuffer;",
  false,
)

///|
/// Retrieve the set of output buffers.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#getOutputBuffers()>
pub fn MediaCodec::output_buffers(
  self : MediaCodec,
) -> @JniRuntime.JObjectArray[@JavaNio.ByteBuffer] {
  let value = m_media_codec__output_buffers.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_media_codec__output_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"getOutputFormat", b"()Landroid/media/MediaFormat;",
  false,
)

///|
/// Call this after dequeueOutputBuffer signals a format change by returning `#INFO_OUTPUT_FORMAT_CHANGED`.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#getOutputFormat()>
pub fn MediaCodec::output_format(self : MediaCodec) -> MediaFormat {
  let value = m_media_codec__output_format.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaFormat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaFormat::from_jobject(obj)
  }
}

///|
let m_media_codec__queue_input_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"queueInputBuffer", b"(IIIJI)V", false,
)

///|
/// After filling a range of the input buffer at the specified index submit it to the component.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#queueInputBuffer(int,%20int,%20int,%20long,%20int)>
pub fn MediaCodec::queue_input_buffer(
  self : MediaCodec,
  index : Int32,
  offset : Int32,
  size : Int32,
  presentation_time_us : Int64,
  flags : Int32,
) -> Unit {
  let args = m_media_codec__queue_input_buffer.borrow_args(5)
  args.set_i32(0, index)
  args.set_i32(1, offset)
  args.set_i32(2, size)
  args.set_i64(3, presentation_time_us)
  args.set_i32(4, flags)
  m_media_codec__queue_input_buffer.invoke_void(self.0, args)
  m_media_codec__queue_input_buffer.release_args()
}

///|
let m_media_codec__queue_input_buffers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"queueInputBuffers", b"(ILjava/util/ArrayDeque;)V",
  false,
)

///|
/// Submit multiple access units to the codec along with multiple `MediaCodec.BufferInfo` describing the contents of the buffer.
/// signature: (ILjava/util/ArrayDeque<Landroid/media/MediaCodec$BufferInfo;>;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#queueInputBuffers(int,%20java.util.ArrayDeque)>
pub fn[T : @JavaUtil.IsArrayDeque] MediaCodec::queue_input_buffers(
  self : MediaCodec,
  index : Int32,
  buffer_infos : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_media_codec__queue_input_buffers.invoke_void_i32_obj(
    self.0,
    index,
    buffer_infos.as_array_deque().as_jobject(),
  )
}

///|
pub fn MediaCodec::queue_input_buffers_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_media_codec__queue_secure_input_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"queueSecureInputBuffer", b"(IILandroid/media/MediaCodec$CryptoInfo;JI)V",
  false,
)

///|
/// Similar to `#queueInputBuffer queueInputBuffer` but submits a buffer that is potentially encrypted.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#queueSecureInputBuffer(int,%20int,%20android.media.MediaCodec.CryptoInfo,%20long,%20int)>
pub fn[T : IsMediaCodec_CryptoInfo] MediaCodec::queue_secure_input_buffer(
  self : MediaCodec,
  index : Int32,
  offset : Int32,
  info : T,
  presentation_time_us : Int64,
  flags : Int32,
) -> Unit {
  let args = m_media_codec__queue_secure_input_buffer.borrow_args(5)
  args.set_i32(0, index)
  args.set_i32(1, offset)
  let held2 = info.as_media_codec_crypto_info().as_jobject()
  args.set_obj(2, held2)
  args.set_i64(3, presentation_time_us)
  args.set_i32(4, flags)
  m_media_codec__queue_secure_input_buffer.invoke_void(self.0, args)
  m_media_codec__queue_secure_input_buffer.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_media_codec__queue_secure_input_buffers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"queueSecureInputBuffers", b"(ILjava/util/ArrayDeque;Ljava/util/ArrayDeque;)V",
  false,
)

///|
/// Similar to `#queueInputBuffers queueInputBuffers` but submits multiple access units in a buffer that is potentially encrypted.
/// signature: (ILjava/util/ArrayDeque<Landroid/media/MediaCodec$BufferInfo;>;Ljava/util/ArrayDeque<Landroid/media/MediaCodec$CryptoInfo;>;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#queueSecureInputBuffers(int,%20java.util.ArrayDeque,%20java.util.ArrayDeque)>
pub fn[T1 : @JavaUtil.IsArrayDeque, T2 : @JavaUtil.IsArrayDeque] MediaCodec::queue_secure_input_buffers(
  self : MediaCodec,
  index : Int32,
  buffer_infos : T1,
  crypto_infos : T2,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_media_codec__queue_secure_input_buffers.borrow_args(3)
  args.set_i32(0, index)
  let held1 = buffer_infos.as_array_deque().as_jobject()
  args.set_obj(1, held1)
  let held2 = crypto_infos.as_array_deque().as_jobject()
  args.set_obj(2, held2)
  m_media_codec__queue_secure_input_buffers.invoke_void(self.0, args)
  m_media_codec__queue_secure_input_buffers.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn MediaCodec::queue_secure_input_buffers_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_media_codec__release : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"release", b"()V", false,
)

///|
/// Free up resources used by the codec instance.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#release()>
pub fn MediaCodec::release(self : MediaCodec) -> Unit {
  m_media_codec__release.invoke_void_0(self.0)
}

///|
let m_media_codec__release_output_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"releaseOutputBuffer", b"(IZ)V", false,
)

///|
/// If you are done with a buffer, use this call to return the buffer to the codec or to render it on the output surface.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#releaseOutputBuffer(int,%20boolean)>
pub fn MediaCodec::release_output_buffer(
  self : MediaCodec,
  index : Int32,
  render : Bool,
) -> Unit {
  let args = m_media_codec__release_output_buffer.borrow_args(2)
  args.set_i32(0, index)
  args.set_bool(1, render)
  m_media_codec__release_output_buffer.invoke_void(self.0, args)
  m_media_codec__release_output_buffer.release_args()
}

///|
let m_media_codec__release_output_buffer_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"releaseOutputBuffer", b"(IJ)V", false,
)

///|
/// If you are done with a buffer, use this call to update its surface timestamp and return it to the codec to render it on the output surface.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#releaseOutputBuffer(int,%20long)>
pub fn MediaCodec::release_output_buffer_long(
  self : MediaCodec,
  index : Int32,
  render_timestamp_ns : Int64,
) -> Unit {
  let args = m_media_codec__release_output_buffer_long.borrow_args(2)
  args.set_i32(0, index)
  args.set_i64(1, render_timestamp_ns)
  m_media_codec__release_output_buffer_long.invoke_void(self.0, args)
  m_media_codec__release_output_buffer_long.release_args()
}

///|
let m_media_codec__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"reset", b"()V", false,
)

///|
/// Returns the codec to its initial (Uninitialized) state.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#reset()>
pub fn MediaCodec::reset(self : MediaCodec) -> Unit {
  m_media_codec__reset.invoke_void_0(self.0)
}

///|
let m_media_codec__set_audio_presentation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"setAudioPresentation", b"(Landroid/media/AudioPresentation;)V",
  false,
)

///|
/// Sets the audio presentation.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#setAudioPresentation(android.media.AudioPresentation)>
pub fn[T : IsAudioPresentation] MediaCodec::set_audio_presentation(
  self : MediaCodec,
  presentation : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_media_codec__set_audio_presentation.invoke_void_obj(
    self.0,
    presentation.as_audio_presentation().as_jobject(),
  )
}

///|
pub fn MediaCodec::set_audio_presentation_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_codec__set_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"setCallback", b"(Landroid/media/MediaCodec$Callback;)V",
  false,
)

///|
/// Sets an asynchronous callback for actionable MediaCodec events on the default looper.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#setCallback(android.media.MediaCodec.Callback)>
pub fn[T : IsMediaCodec_Callback] MediaCodec::set_callback(
  self : MediaCodec,
  cb : T?,
) -> Unit {
  let held0 = match cb {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_media_codec_callback().as_jobject()
  }
  m_media_codec__set_callback.invoke_void_obj(self.0, held0)
}

///|
let m_media_codec__set_callback_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"setCallback", b"(Landroid/media/MediaCodec$Callback;Landroid/os/Handler;)V",
  false,
)

///|
/// Sets an asynchronous callback for actionable MediaCodec events.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#setCallback(android.media.MediaCodec.Callback,%20android.os.Handler)>
pub fn[T0 : IsMediaCodec_Callback, T1 : @AndroidOs.IsHandler] MediaCodec::set_callback_handler(
  self : MediaCodec,
  cb : T0?,
  handler : T1?,
) -> Unit {
  let held0 = match cb {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_media_codec_callback().as_jobject()
  }
  let held1 = match handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  m_media_codec__set_callback_handler.invoke_void_obj_obj(self.0, held0, held1)
}

///|
let m_media_codec__set_input_surface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"setInputSurface", b"(Landroid/view/Surface;)V",
  false,
)

///|
/// Configures the codec (e.g.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#setInputSurface(android.view.Surface)>
pub fn[T : @AndroidView.IsSurface] MediaCodec::set_input_surface(
  self : MediaCodec,
  surface : T,
) -> Unit {
  m_media_codec__set_input_surface.invoke_void_obj(
    self.0,
    surface.as_surface().as_jobject(),
  )
}

///|
let m_media_codec__set_on_first_tunnel_frame_ready_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"setOnFirstTunnelFrameReadyListener", b"(Landroid/os/Handler;Landroid/media/MediaCodec$OnFirstTunnelFrameReadyListener;)V",
  false,
)

///|
/// Registers a callback to be invoked when the first output frame has been decoded and is ready to be rendered on a codec configured for tunnel mode with KEY_AUDIO_SESSION_ID}.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#setOnFirstTunnelFrameReadyListener(android.os.Handler,%20android.media.MediaCodec.OnFirstTunnelFrameReadyListener)>
pub fn[
  T0 : @AndroidOs.IsHandler,
  T1 : IsMediaCodec_OnFirstTunnelFrameReadyListener,
] MediaCodec::set_on_first_tunnel_frame_ready_listener(
  self : MediaCodec,
  handler : T0?,
  listener : T1?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let held0 = match handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  let held1 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) =>
      obj.as_media_codec_on_first_tunnel_frame_ready_listener().as_jobject()
  }
  m_media_codec__set_on_first_tunnel_frame_ready_listener.invoke_void_obj_obj(
    self.0,
    held0,
    held1,
  )
}

///|
pub fn MediaCodec::set_on_first_tunnel_frame_ready_listener_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_media_codec__set_on_frame_rendered_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"setOnFrameRenderedListener", b"(Landroid/media/MediaCodec$OnFrameRenderedListener;Landroid/os/Handler;)V",
  false,
)

///|
/// Registers a callback to be invoked when an output frame is rendered on the output surface.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#setOnFrameRenderedListener(android.media.MediaCodec.OnFrameRenderedListener,%20android.os.Handler)>
pub fn[T0 : IsMediaCodec_OnFrameRenderedListener, T1 : @AndroidOs.IsHandler] MediaCodec::set_on_frame_rendered_listener(
  self : MediaCodec,
  listener : T0?,
  handler : T1?,
) -> Unit {
  let held0 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_media_codec_on_frame_rendered_listener().as_jobject()
  }
  let held1 = match handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  m_media_codec__set_on_frame_rendered_listener.invoke_void_obj_obj(
    self.0,
    held0,
    held1,
  )
}

///|
let m_media_codec__set_output_surface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"setOutputSurface", b"(Landroid/view/Surface;)V",
  false,
)

///|
/// Dynamically sets the output surface of a codec.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#setOutputSurface(android.view.Surface)>
pub fn[T : @AndroidView.IsSurface] MediaCodec::set_output_surface(
  self : MediaCodec,
  surface : T,
) -> Unit {
  m_media_codec__set_output_surface.invoke_void_obj(
    self.0,
    surface.as_surface().as_jobject(),
  )
}

///|
let m_media_codec__set_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"setParameters", b"(Landroid/os/Bundle;)V", false,
)

///|
/// Communicate additional parameter changes to the component instance.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#setParameters(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] MediaCodec::set_parameters(
  self : MediaCodec,
  params : T?,
) -> Unit {
  let held0 = match params {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_media_codec__set_parameters.invoke_void_obj(self.0, held0)
}

///|
let m_media_codec__set_video_scaling_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"setVideoScalingMode", b"(I)V", false,
)

///|
/// If a surface has been specified in a previous call to `#configure` specifies the scaling mode to use.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#setVideoScalingMode(int)>
pub fn MediaCodec::set_video_scaling_mode(
  self : MediaCodec,
  mode : Int32,
) -> Unit {
  m_media_codec__set_video_scaling_mode.invoke_void_i32(self.0, mode)
}

///|
let m_media_codec__signal_end_of_input_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"signalEndOfInputStream", b"()V", false,
)

///|
/// Signals end-of-stream on input.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#signalEndOfInputStream()>
pub fn MediaCodec::signal_end_of_input_stream(self : MediaCodec) -> Unit {
  m_media_codec__signal_end_of_input_stream.invoke_void_0(self.0)
}

///|
let m_media_codec__start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"start", b"()V", false,
)

///|
/// After successfully configuring the component, call `start`.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#start()>
pub fn MediaCodec::start(self : MediaCodec) -> Unit {
  m_media_codec__start.invoke_void_0(self.0)
}

///|
let m_media_codec__stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"stop", b"()V", false,
)

///|
/// Finish the decode/encode session, note that the codec instance remains active and ready to be `#start`ed again.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#stop()>
pub fn MediaCodec::stop(self : MediaCodec) -> Unit {
  m_media_codec__stop.invoke_void_0(self.0)
}

///|
let m_media_codec__subscribe_to_vendor_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"subscribeToVendorParameters", b"(Ljava/util/List;)V",
  false,
)

///|
/// Subscribe to vendor parameters, so that these parameters will be present in `#getOutputFormat` and changes to these parameters generate output format change event.
/// signature: (Ljava/util/List<Ljava/lang/String;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#subscribeToVendorParameters(java.util.List)>
pub fn[T : @JavaUtil.IsList] MediaCodec::subscribe_to_vendor_parameters(
  self : MediaCodec,
  names : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_media_codec__subscribe_to_vendor_parameters.invoke_void_obj(
    self.0,
    names.as_list().as_jobject(),
  )
}

///|
pub fn MediaCodec::subscribe_to_vendor_parameters_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_media_codec__supported_vendor_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"getSupportedVendorParameters", b"()Ljava/util/List;",
  false,
)

///|
/// Returns a list of vendor parameter names.
/// signature: ()Ljava/util/List<Ljava/lang/String;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#getSupportedVendorParameters()>
pub fn MediaCodec::supported_vendor_parameters(
  self : MediaCodec,
) -> @JavaUtil.List[@JavaLang.JString] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_media_codec__supported_vendor_parameters.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn MediaCodec::supported_vendor_parameters_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_media_codec__unsubscribe_from_vendor_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec", b"unsubscribeFromVendorParameters", b"(Ljava/util/List;)V",
  false,
)

///|
/// Unsubscribe from vendor parameters, so that these parameters will not be present in `#getOutputFormat` and changes to these parameters no longer generate output format change event.
/// signature: (Ljava/util/List<Ljava/lang/String;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec#unsubscribeFromVendorParameters(java.util.List)>
pub fn[T : @JavaUtil.IsList] MediaCodec::unsubscribe_from_vendor_parameters(
  self : MediaCodec,
  names : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_media_codec__unsubscribe_from_vendor_parameters.invoke_void_obj(
    self.0,
    names.as_list().as_jobject(),
  )
}

///|
pub fn MediaCodec::unsubscribe_from_vendor_parameters_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaCodec::cast(obj : T) -> MediaCodec? {
  @JniRuntime.cast(obj.as_jobject())
}
